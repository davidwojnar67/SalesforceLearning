public class VfViewStateDemoController {
    // 1. Běžná property -> serializuje se do View State (po postbacku přežije)
    public List<Bike__c> bikesInState { get; set; }

    // 2. transient property -> NEmíří do View State (po postbacku bude null)
    public transient List<Bike__c> bikesTransient { get; set; }

    public String message { get; set; }

    public VfViewStateDemoController() {
        loadData();
    }

    public void loadData() {
        // Bez 'with sharing' a bez 'WITH USER_MODE' běží dotaz v System Mode
        bikesInState = [SELECT Id, Name, Brand__c, Model__c, Price__c FROM Bike__c LIMIT 50];
        bikesTransient = [SELECT Id, Name, Brand__c, Model__c, Price__c FROM Bike__c LIMIT 50];
        message = 'Načteno: ' + System.now() + ' | inState = ' + bikesInState.size() + ' | transient = ' + bikesTransient.size();
    }

    public void triggerPostback() {
        message = 'Po postbacku | inState = '
            + (bikesInState == null ? 'null' : String.valueOf(bikesInState.size()))
            + ' | transient = '
            + (bikesTransient == null ? 'null' : String.valueOf(bikesTransient.size()));
    }
}