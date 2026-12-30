public class BikeStatefulBatch implements Database.Batchable<SObject>, Database.Stateful {
    public static Integer processedCount = 0;

    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator('SELECT Id, Name FROM Bike__c LIMIT 3');
    }

    public void execute(Database.BatchableContext bc, List<Bike__c> scope) {
        processedCount += scope.size();
        System.debug('EXECUTE - scope size: ' + scope.size() + ' | processedCount: ' + processedCount);
    }

    public void finish(Database.BatchableContext bc) {
        System.debug('FINISH - celkem zpracováno: ' + processedCount);
    }
}