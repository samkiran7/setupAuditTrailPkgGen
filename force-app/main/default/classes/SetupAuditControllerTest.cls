@IsTest
private class SetupAuditControllerTest {
    @IsTest static void testGeneratePackageXml(){
        List<String> displays = new List<String>{
            'Created LeadProcessor Apex Class',
            'Created Contact.My_Field__c Custom Field'
        };
        String xml = SetupAuditController.generatePackageXml(displays,'60.0');
        System.assert(xml.contains('ApexClass'));
        System.assert(xml.contains('CustomField'));
    }

    @IsTest
    static void testFetchRecent() {
        // Call with valid limit
        List<SetupAuditTrail> records = SetupAuditController.fetchRecent(5);
        System.assertNotEquals(null, records, 'fetchRecent should return a list');
        // Call with null and 0 to test branch
        List<SetupAuditTrail> defaultRecords1 = SetupAuditController.fetchRecent(null);
        List<SetupAuditTrail> defaultRecords2 = SetupAuditController.fetchRecent(0);
        System.assertNotEquals(null, defaultRecords1, 'fetchRecent should handle null safely');
        System.assertNotEquals(null, defaultRecords2, 'fetchRecent should handle 0 safely');
    }
}
