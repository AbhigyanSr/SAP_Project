
using CatalogService as service from '../../srv/service';

annotate service.PurchaseOrders with @(
    UI.HeaderInfo : {
        TypeName : 'Purchase Order',
        TypeNamePlural : 'Purchase Orders',
        Title : { $Type : 'UI.DataField', Value : poNumber },
        Description : { $Type : 'UI.DataField', Value : vendorName }
    },

    UI.LineItem : [
        { $Type : 'UI.DataField', Value : poNumber, Label : 'PO Number' },
        { $Type : 'UI.DataField', Value : vendorName, Label : 'Vendor Name' },
        { $Type : 'UI.DataField', Value : totalAmount, Label : 'Total Amount' },
        { $Type : 'UI.DataField', Value : currency, Label : 'Currency' },
        { $Type : 'UI.DataField', Value : status, Label : 'Status', Criticality : criticality },
        { $Type : 'UI.DataFieldForAction', Action : 'CatalogService.approve', Label : 'Approve', Inline : true }
    ],
    
    UI.SelectionFields : [ poNumber, vendorName, status ],

    // --- ADDED: The Input Form fields ---
    UI.FieldGroup #GeneralInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            { $Type : 'UI.DataField', Value : poNumber, Label : 'PO Number' },
            { $Type : 'UI.DataField', Value : vendorName, Label : 'Vendor Name' },
            { $Type : 'UI.DataField', Value : totalAmount, Label : 'Total Amount' },
            { $Type : 'UI.DataField', Value : currency, Label : 'Currency' }
        ]
    },

    UI.Facets : [
        // --- ADDED: Tell the Object Page to display the form at the top ---
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#GeneralInfo'
        },
        // --- EXISTING: The Line Items table below the form ---
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Order Line Items',
            Target : 'items/@UI.LineItem' 
        }
    ]
);

// --- 3. Sub-Table: The Line Items inside the Detail Page ---
annotate service.PurchaseOrderItems with @(
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : material, Label : 'Material/Description' },
        { $Type : 'UI.DataField', Value : quantity, Label : 'Quantity' },
        { $Type : 'UI.DataField', Value : pricePerUnit, Label : 'Price Per Unit' }
    ]
);