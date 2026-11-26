# Ecommerce Database Testing – Test Cases

## Test Case 01: Verify Customer Records

**Test ID:** TC01  
**Objective:** Verify that all customer records are available.

**SQL Query:**
```sql
SELECT * FROM Customers;
```

**Expected Result:** All four customer records should be displayed.  
**Actual Result:** Four customer records were displayed.  
**Status:** PASS

---

## Test Case 02: Verify Product Prices

**Test ID:** TC02  
**Objective:** Verify product prices and their sorting order.

**SQL Query:**
```sql
SELECT product_id, product_name, price
FROM Products
ORDER BY price DESC;
```

**Expected Result:** Five products should be displayed in descending price order.  
**Actual Result:** Five products were displayed. Mouse price was ₹600.  
**Status:** PASS

---

## Test Case 03: Verify Customer-Order Relationships

**Test ID:** TC03  
**Objective:** Verify that orders are associated with existing customers.

**SQL Query:**
```sql
SELECT Orders.order_id, Orders.customer_id,
       Customers.name, Orders.amount
FROM Orders
INNER JOIN Customers
ON Orders.customer_id = Customers.customer_id;
```

**Expected Result:** All three orders should have matching customer records.  
**Actual Result:** Three orders were displayed with customer names.  
**Status:** PASS

---

## Test Case 04: Find Customers Without Orders

**Test ID:** TC04  
**Objective:** Identify customers who have not placed any orders.

**SQL Query:**
```sql
SELECT Customers.customer_id, Customers.name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;
```

**Expected Result:** Customers without orders should be identified.  
**Actual Result:** Amit and Neha were displayed.  
**Status:** PASS

---

## Test Case 05: Verify Total Order Amount

**Test ID:** TC05  
**Objective:** Verify the total amount of all orders.

**SQL Query:**
```sql
SELECT SUM(amount) AS total_order_amount
FROM Orders;
```

**Expected Result:** 7000  
**Actual Result:** 7000  
**Status:** PASS

---

## Test Case 06: Verify Total Number of Orders

**Test ID:** TC06  
**Objective:** Verify the total number of orders.

**SQL Query:**
```sql
SELECT COUNT(*) AS total_orders
FROM Orders;
```

**Expected Result:** 3  
**Actual Result:** 3  
**Status:** PASS

---

## Test Case 07: Find Invalid Customer References

**Test ID:** TC07  
**Objective:** Identify orders linked to non-existent customers.

**SQL Query:**
```sql
SELECT Orders.order_id, Orders.customer_id
FROM Orders
LEFT JOIN Customers
ON Orders.customer_id = Customers.customer_id
WHERE Customers.customer_id IS NULL;
```

**Expected Result:** 0 rows  
**Actual Result:** 0 rows  
**Status:** PASS

---

## Test Case 08: Find Missing Order Amounts

**Test ID:** TC08  
**Objective:** Identify orders with NULL amounts.

**SQL Query:**
```sql
SELECT *
FROM Orders
WHERE amount IS NULL;
```

**Expected Result:** 0 rows  
**Actual Result:** 0 rows  
**Status:** PASS

---

## Test Case 09: Find Duplicate Customer Emails

**Test ID:** TC09  
**Objective:** Identify duplicate email addresses.

**SQL Query:**
```sql
SELECT email, COUNT(*) AS email_count
FROM Customers
GROUP BY email
HAVING COUNT(*) > 1;
```

**Expected Result:** 0 rows  
**Actual Result:** 0 rows  
**Status:** PASS

---

## Final Test Summary

- Total Test Cases: 9
- Passed: 9
- Failed: 0

**Conclusion:** All nine SQL database validation test cases passed based on the observed database results.