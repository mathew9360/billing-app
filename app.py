from flask import Flask, render_template, request, redirect, url_for, jsonify
from database import get_db_connection, init_db
import logging

app = Flask(__name__)
logging.basicConfig(level=logging.INFO)

# Initialize database early so tables are present
init_db()

@app.route('/')
def dashboard():
    conn = get_db_connection()
    invoices = []
    if conn:
        try:
            cursor = conn.cursor(dictionary=True)
            cursor.execute("SELECT * FROM invoices ORDER BY created_at DESC")
            invoices = cursor.fetchall()
        except Exception as e:
            app.logger.error(f"Error fetching invoices: {e}")
        finally:
            if 'cursor' in locals():
                cursor.close()
            conn.close()
    return render_template('dashboard.html', invoices=invoices)

@app.route('/create', methods=['GET', 'POST'])
def create_bill():
    if request.method == 'POST':
        data = request.json
        if not data:
            return jsonify({'success': False, 'error': 'No data provided'}), 400
            
        customer_name = data.get('customerName', '')
        customer_email = data.get('customerEmail', '')
        customer_phone = data.get('customerPhone', '')
        items = data.get('items', [])
        tax = data.get('taxAmount', 0.0)
        total = data.get('totalAmount', 0.0)
        
        if not customer_name or not items:
            return jsonify({'success': False, 'error': 'Customer name and items are required'}), 400
            
        conn = get_db_connection()
        if not conn:
            return jsonify({'success': False, 'error': 'Database connection failed'}), 500
            
        try:
            cursor = conn.cursor()
            # Insert invoice
            cursor.execute("""
                INSERT INTO invoices (customer_name, customer_email, customer_phone, total_amount, tax_amount)
                VALUES (%s, %s, %s, %s, %s)
            """, (customer_name, customer_email, customer_phone, total, tax))
            
            invoice_id = cursor.lastrowid
            
            # Insert items
            for item in items:
                cursor.execute("""
                    INSERT INTO invoice_items (invoice_id, description, quantity, unit_price, total)
                    VALUES (%s, %s, %s, %s, %s)
                """, (invoice_id, item.get('description', ''), int(item.get('quantity', 1)), float(item.get('price', 0.0)), float(item.get('total', 0.0))))
            
            conn.commit()
            return jsonify({'success': True, 'invoice_id': invoice_id})
        except Exception as e:
            conn.rollback()
            app.logger.error(f"Error inserting invoice: {e}")
            return jsonify({'success': False, 'error': str(e)}), 500
        finally:
            if 'cursor' in locals():
                cursor.close()
            conn.close()
            
    return render_template('create_bill.html')

@app.route('/invoice/<int:invoice_id>')
def view_invoice(invoice_id):
    conn = get_db_connection()
    invoice = None
    items = []
    if conn:
        try:
            cursor = conn.cursor(dictionary=True)
            cursor.execute("SELECT * FROM invoices WHERE id = %s", (invoice_id,))
            invoice = cursor.fetchone()
            
            if invoice:
                cursor.execute("SELECT * FROM invoice_items WHERE invoice_id = %s", (invoice_id,))
                items = cursor.fetchall()
        except Exception as e:
            app.logger.error(f"Error fetching invoice {invoice_id}: {e}")
        finally:
            if 'cursor' in locals():
                cursor.close()
            conn.close()
            
    if not invoice:
        return "Invoice not found or database error", 404
        
    return render_template('invoice.html', invoice=invoice, items=items)

if __name__ == '__main__':
    app.run(debug=True, port=5000)
