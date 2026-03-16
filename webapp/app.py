from flask import Flask, render_template, request, redirect
import mysql.connector

app = Flask(__name__)

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345678",
    database="roseamor_test"
)

@app.route("/")
def index():
    return render_template("index.html")


@app.route("/add_order", methods=["POST"])
def add_order():

    order_id = request.form["order_id"]
    customer_id = request.form["customer_id"]
    sku = request.form["sku"]
    quantity = request.form["quantity"]
    unit_price = request.form["unit_price"]
    order_date = request.form["order_date"]
    channel = request.form["channel"]

    # validaciones básicas
    if int(quantity) <= 0:
        return "Quantity must be positive"

    if float(unit_price) < 0:
        return "Price cannot be negative"

    cursor = db.cursor()

    sql = """
    INSERT INTO orders
    (order_id, customer_id, product_sku, order_quantity, order_unitPrice, order_date, order_channel)
    VALUES (%s,%s,%s,%s,%s,%s,%s)
    """

    values = (
        order_id,
        customer_id,
        sku,
        quantity,
        unit_price,
        order_date,
        channel
    )

    cursor.execute(sql, values)
    db.commit()

    return redirect("/")


if __name__ == "__main__":
    app.run(debug=True)