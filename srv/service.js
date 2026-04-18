const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    const { PurchaseOrders } = this.entities;

    // AUTOMATED CALCULATIONS
    this.before('SAVE', 'PurchaseOrders', (req) => {
        
        if (req.data.items && req.data.items.length > 0) {
            let calculatedTotal = 0;
            
            req.data.items.forEach(item => {
                calculatedTotal += (item.quantity * item.pricePerUnit);
            });
            req.data.totalAmount = calculatedTotal;
        }
    });

    this.before('approve', 'PurchaseOrders', async (req) => {
        const po = await SELECT.one.from(req.subject);
        if (!po) return req.error(404, 'Purchase Order not found');

        if (po.totalAmount > 10000) {
            req.error(400, `Approval Denied: PO Total (${po.totalAmount} USD) exceeds your 10,000 USD limit. Requires Director approval.`);
        }
    });

    this.on('approve', 'PurchaseOrders', async (req) => {
        await UPDATE(req.subject).with({ 
            status: 'Approved', 
            criticality: 3,
            isPending: false 
        });
        return req.info('Purchase Order successfully approved!');
    });
});