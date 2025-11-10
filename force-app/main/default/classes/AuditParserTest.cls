@IsTest
private class AuditParserTest {
    @IsTest static void testApexParse(){
        AuditParser.ParsedItem p = AuditParser.parse('', '', 'Created LeadProcessor Apex Class');
        System.assertEquals('ApexClass', p.metadataType);
        System.assertEquals('LeadProcessor', p.memberName);
    }
    @IsTest static void testFlowParse(){
        AuditParser.ParsedItem p = AuditParser.parse('', '', 'Updated flow My_Flow');
        System.assertEquals('Flow', p.metadataType);
    }
    @IsTest static void testCustomFieldParse(){
        AuditParser.ParsedItem p = AuditParser.parse('', '', 'Created Contact.My_Field__c Custom Field');
        System.assertEquals('CustomField', p.metadataType);
    }
}
