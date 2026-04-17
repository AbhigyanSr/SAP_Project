namespace my.p2p;

// The main header table
entity PurchaseOrders {
  key ID       : UUID;
  poNumber     : String(10);
  vendorName   : String(100);
  totalAmount  : Decimal(10,2);
  currency     : String(3);
  status       : String(20) default 'Pending';
  criticality  : Integer default 2; 
  isPending    : Boolean default true; // <-- ADD THIS LINE
  
  items        : Composition of many PurchaseOrderItems on items.parent = $self;
}

// The line items sub-table
entity PurchaseOrderItems {
  key ID       : UUID;
  parent       : Association to PurchaseOrders;
  material     : String(50);
  quantity     : Integer;
  pricePerUnit : Decimal(10,2);
}