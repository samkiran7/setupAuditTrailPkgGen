import { LightningElement, wire, track } from 'lwc';
import fetchRecent from '@salesforce/apex/SetupAuditController.fetchRecent';
import generatePackageXml from '@salesforce/apex/SetupAuditController.generatePackageXml';

export default class AuditTrailList extends LightningElement {
    @track records = [];
    @track selected = [];
    @track xml;

    columns = [
        { label: 'Date', fieldName: 'CreatedDate', type: 'date' },
        { label: 'Action', fieldName: 'Action' },
        { label: 'Section', fieldName: 'Section' },
        { label: 'Display', fieldName: 'Display' }
    ];

    @wire(fetchRecent, { limitSize: 50 })
    wired({ data, error }) {
        if (data) this.records = data;
        else if (error) console.error(error);
    }

    handleRowSelection(event) {
        this.selected = event.detail.selectedRows.map(r => r.Display);
    }

    async generateXml() {
        if (this.selected.length === 0) {
            alert('Select at least one record');
            return;
        }
        try {
            const result = await generatePackageXml({ displays: this.selected, apiVersion: '60.0' });
            this.xml = result;
        } catch (e) {
            console.error(e);
        }
    }

    downloadXml() {
        const blob = new Blob([this.xml], { type: 'application/xml' });
        const link = document.createElement('a');
        link.href = URL.createObjectURL(blob);
        link.download = 'package.xml';
        link.click();
    }
}
