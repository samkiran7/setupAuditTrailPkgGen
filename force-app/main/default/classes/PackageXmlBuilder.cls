public with sharing class PackageXmlBuilder {

    public static String buildPackageXml(Map<String, Set<String>> mapByType, String apiVersion) {
        if (mapByType == null || mapByType.isEmpty()) {
            return '';
        }

        String xml = '<?xml version="1.0" encoding="UTF-8"?>\n';
        xml += '<Package xmlns="http://soap.sforce.com/2006/04/metadata">\n';

        for (String typeName : mapByType.keySet()) {
            xml += '    <types>\n';
            for (String member : mapByType.get(typeName)) {
                xml += '        <members>' + member + '</members>\n';
            }
            xml += '        <name>' + typeName + '</name>\n';
            xml += '    </types>\n';
        }

        xml += '    <version>' + apiVersion + '</version>\n';
        xml += '</Package>';

        return xml;
    }
}
