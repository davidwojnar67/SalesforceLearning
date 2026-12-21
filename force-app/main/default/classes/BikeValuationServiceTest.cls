@IsTest
private class BikeValuationServiceTest {

    @TestSetup
    static void setupData() {
        Contact rider = new Contact(
            FirstName = 'Jakub',
            LastName = 'Malina',
            Email = 'malina@jakub.com'
        );
        insert rider;

        Bike__c testBike = new Bike__c(
            Name = 'Canyon Spectral CF 8',
            Brand__c = 'Canyon',
            Status__c = 'Used',
            Service_Status__c = 'Pending',
            Contact__c = rider.Id,
            Price__c = 10000
        );
        insert testBike;
    }

    @IsTest
    static void getDiscountedPrice_validBike_returnsDiscountedPrice() {
        Bike__c bike = [SELECT Id, Price__c FROM Bike__c];

        Test.startTest();
        Decimal discountedPrice = BikeValuationService.getDiscountedPrice(bike.Id);
        Test.stopTest();

        Assert.areEqual(7500, discountedPrice);
    }

    @IsTest
    static void getDiscountedPrice_deletedBike_throwsBikeException() {
        Bike__c bike = [SELECT Id FROM Bike__c];
        delete bike;

        Test.startTest();
        try {
            BikeValuationService.getDiscountedPrice(bike.Id);
            Assert.fail('Expected BikeException to be thrown.');
        } catch (BikeException e) {
            Assert.areEqual('Bike not found', e.getMessage());
        }
        Test.stopTest();
    }

    @IsTest
    static void getDiscountedPrice_missingPrice_throwsBikeException() {
        Bike__c bike = [SELECT Id, Price__c FROM Bike__c];
        bike.Price__c = null;
        update bike;

        Test.startTest();
        try {
            BikeValuationService.getDiscountedPrice(bike.Id);
            Assert.fail('Expected BikeException to be thrown.');
        } catch (BikeException e) {
            Assert.areEqual('Bike price is missing', e.getMessage());
        }
        Test.stopTest();
    }
}