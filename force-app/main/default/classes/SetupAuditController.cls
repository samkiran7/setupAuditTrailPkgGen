public with sharing class SetupAuditController {

    @AuraEnabled(cacheable=true)
    public static List<SetupAuditTrail> fetchRecent(Integer limitSize) {
        if(limitSize == null || limitSize <= 0) limitSize = 100;
        return [SELECT Id, Action, Section, Display, CreatedDate
                FROM SetupAuditTrail
                ORDER BY CreatedDate DESC
                LIMIT :limitSize];
    }


    @AuraEnabled
    public static String generatePackageXml(List<String> displays, String apiVersion) {
        if(String.isBlank(apiVersion)) apiVersion = '60.0';
        Map<String, Set<String>> mapByType = new Map<String, Set<String>>();
        for(String disp : displays){
            AuditParser.ParsedItem p = AuditParser.parse('', '', disp);
            if(p == null || p.metadataType == 'Unknown') continue;
            if(!mapByType.containsKey(p.metadataType)) mapByType.put(p.metadataType, new Set<String>());
            mapByType.get(p.metadataType).add(p.memberName);
        }
        return PackageXmlBuilder.buildPackageXml(mapByType, apiVersion);
    }
}
