-- Simulate transaction process for order when customer buy new ticket
-- Simulasi orderan masuk
INSERT INTO TransactionDetail (PurchaseID, FoodID, DrinkID, FoodQuantity, DrinkQuantity, TicketQuantity)
VALUES ('PU007', 'FO008', 'DR005', '3', '2', '2')
UPDATE TransactionDetail
SET FoodQuantity = 3
    DrinkQuantity = 2
    TicketQuantity = 2
WHERE PurchaseID = 'PU007'
SELECT * FROM TransactionDetail


-- Simulate transaction processs for purchase
-- Simulasi membeli barang dari supplyer
INSERT INTO PurchaseDetail (PurchaseID, FoodID, DrinkID, FoodQuantity, DrinkQuantity, TicketQuantity)
VALUES ('PU012', 'FO006', 'DR009', '5', '4', '3')
UPDATE PurchaseDetail
SET FoodQuantity = 5
    DrinkQuantity = 4
    TicketQuantity = 3
WHERE = PurchaseID = 'PU012'
SELECT * FROM PurchaseDetail