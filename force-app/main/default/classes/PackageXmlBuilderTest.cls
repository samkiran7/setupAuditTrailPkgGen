@IsTest
private class PackageXmlBuilderTest {
    @IsTest static void testBuildXml(){
        Map<String, Set<String>> mapByType = new Map<String, Set<String>>();
        mapByType.put('ApexClass', new Set<String>{'LeadProcessor','AccountTrigger'});
        String xml = PackageXmlBuilder.buildPackageXml(mapByType, '60.0');
        System.assert(xml.contains('LeadProcessor'));
        System.assert(xml.contains('ApexClass'));
    }
}
