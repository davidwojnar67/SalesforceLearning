public inherited sharing class BikeValuationService {

    public static final Decimal END_OF_SEASON_DISCOUNT = 0.25;
    
    public static Decimal getDiscountedPrice(Id bikeId) {
        List<Bike__c> bikes = [
            SELECT Id, Price__c
            FROM Bike__c
            WHERE Id = :bikeId
            WITH USER_MODE
            LIMIT 1
        ];

        if (bikes.isEmpty()) {
            throw new BikeException('Bike not found');
        }

        if (bikes[0].Price__c == null) {
            throw new BikeException('Bike price is missing');
        }

        return bikes[0].Price__c * (1 - END_OF_SEASON_DISCOUNT);
    }
}