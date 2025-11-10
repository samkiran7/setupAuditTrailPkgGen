public with sharing class AuditParser {
    public class ParsedItem {
        public String metadataType;
        public String memberName;

        public ParsedItem(String type, String name) {
            this.metadataType = type;
            this.memberName = name;
        }
    }

    public static ParsedItem parse(String userName, String section, String display) {
        if (String.isBlank(display)) {
            return null;
        }

        String dispLower = display.toLowerCase();

        // Check for Apex Class
        if (dispLower.contains('apex class')) {
            String namePart = display.replace('Created', '').replace('Updated', '').replace('Deleted', '');
            namePart = namePart.replace('Apex Class', '').trim();
            return new ParsedItem('ApexClass', namePart);
        }

        // Check for Custom Field
        if (dispLower.contains('custom field')) {
            String namePart = display.replace('Created', '').replace('Updated', '').replace('Deleted', '');
            namePart = namePart.replace('Custom Field', '').trim();
            return new ParsedItem('CustomField', namePart);
        }

        // Check for Flow
        if (dispLower.contains('flow')) {
            String namePart = display.replace('Created', '').replace('Updated', '').replace('Deleted', '');
            namePart = namePart.replace('Flow', '').trim();
            return new ParsedItem('Flow', namePart);
        }

        // Default fallback
        return new ParsedItem('Unknown', display);
    }
}