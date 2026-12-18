--TRIGGER
CREATE OR REPLACE TRIGGER trg_inventory_updated_at
BEFORE UPDATE ON inventory 
FOR EACH ROW 
BEGIN 
:NEW.updated_at := SYSDATE;
END;
/

--SELECT product_id, quantity, updated_at FROM inventory WHERE product_id = 2;

--UPDATE inventory SET quantity = 10 where product_id = 2

--SELECT product_id, quantity, to_char(updated_at, 'YYYY-MM-DD HH24:MI:SS') AS updated_at FROM inventory WHERE product_id = 2;
    
    COMMIT;
    
--PROCEDURE
CREATE OR REPLACE PROCEDURE change_order_status (
p_order_id IN INTEGER,
p_status IN VARCHAR2
) AS 
BEGIN 
UPDATE orders
SET status = p_status
WHERE order_id = p_order_id;

IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Order ' || p_order_id || ' does not exist');
    END IF;
END;
/

--EXEC change_order_status(12, 'PAID');

    COMMIT;

