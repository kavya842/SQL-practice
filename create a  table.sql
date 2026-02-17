   """ To Create a Table """

The CREATE TABLE statement is used to create a new table in a database.
A table is a structured collection of data organized into rows and columns.

Each column in the table:
Represents a specific attribute of the data.
Must be assigned an appropriate data type.
May include constraints to enforce rules and maintain data integrity.

Syntax:-----

CREATE TABLE table_name (
    column1 datatype(size) [constraint],
    column2 datatype(size) [constraint],
    column3 datatype(size) [constraint],
    .
    .
    .
    column n datatype(size) [constraint];
);

Components of the Syntax:-------------------

1. Table Name

    table_name specifies the name of the table to be created.

2. Column Definitions

    Each column definition includes:

    Column Name = The name of the field.

    Data Type = Defines the type of data the column can store.

     Size (optional) = Specifies the maximum length or precision.

3. Constraints (Optional)

   Constraints are rules applied to columns to ensure valid and consistent data.
    Examples include:

    PRIMARY KEY

    FOREIGN KEY

    NOT NULL

    UNIQUE

    CHECK

Common Oracle Data Types
Data Type	Description
NUMBER(n)	Stores numeric values
VARCHAR2(n)	Stores variable-length character strings
DATE	Stores date and time values

Example:-----
CREATE TABLE orders (
    oid NUMBER(10),
    oname VARCHAR2(20),
    oloc VARCHAR2(20),
    oprice NUMBER(10),
    oquantity VARCHAR2(10)
);

Explanation of the Example

oid - Stores the order ID (numeric value)

oname - Stores the order name (text value)

oloc - Stores the location of the order (text value)

oprice - Stores the price of the order (numeric value)

oquantity - Stores the quantity of the order (text value)

  """TO create a  table with constraint:==="""
  CHECK Constraint in SQL

A CHECK constraint is used to enforce domain integrity by limiting the values that can be inserted into a column.
It ensures that the data stored in the database satisfies a specific condition. If a value violates the condition, the database rejects the operation.

Example:----
  CREATE TABLE orders (
    oid NUMBER(10),
    oname VARCHAR2(20),
    oloc VARCHAR2(20),
    oprice NUMBER(10),
    oquantity VARCHAR2(10)
        CHECK (oquantity IN ('1kg','2kg','3kg','5kg'))
);

This statement creates a table named orders with a CHECK constraint applied to the oquantity column.

The CHECK constraint ensures that:
Only predefined values are allowed in the column.
Any value outside the permitted list will be rejected by the database.
This helps maintain data accuracy and data integrity.

Valid Insert Example:--
INSERT INTO orders VALUES (1,'Biryani','Hyderabad',150,'1kg');
This insertion will succeed because 1kg is an allowed value.

Invalid Insert Example:--
INSERT INTO orders VALUES (2,'Pizza','Hyderabad',200,'10kg');
This insertion will fail because 10kg is not included in the allowed list.
