using my.p2p from '../db/schema';

service CatalogService {
    
    @odata.draft.enabled
    entity PurchaseOrders as projection on p2p.PurchaseOrders actions {
        // UPGRADE: Only users with the 'Manager' role can execute this
        @requires: 'Manager'
        @Core.OperationAvailable: in.isPending
        action approve();
    };
    
    entity PurchaseOrderItems as projection on p2p.PurchaseOrderItems;
}