Bike__c myBike = new Bike__c(Name = 'Specialized Enduro');

System.debug('Před: ' + myBike.Name);
mutateBike(myBike);
System.debug('Po: ' + myBike.Name);

static void mutateBike(Bike__c b) {
    // 1. Změna pole na stejném objektu v paměti
    b.Name = 'Canyon Spectral';

    // 2. Přesměrování lokální kopie reference na nový objekt
    b = new Bike__c(Name = 'Trek Slash');
    System.debug('Uvnitř po new: ' + b.Name);
}