Contact rider = new Contact(FirstName = 'Jakub', LastName = 'Malina');
Bike__c original = new Bike__c(Name = 'Specialized Enduro');
original.Contact__r = rider;

// 1. Shallow clone: preserveId = false, isDeepClone = false
Bike__c shallowCopy = original.clone(false, false);
shallowCopy.Name = 'Canyon Spectral';
shallowCopy.Contact__r.FirstName = 'Petr';

System.debug('SHALLOW - ORIG NAME: ' + original.Name);
System.debug('SHALLOW - ORIG RIDER: ' + original.Contact__r.FirstName);

// 2. Deep clone: preserveId = false, isDeepClone = true
Bike__c deepCopy = original.clone(false, true);
deepCopy.Contact__r.FirstName = 'Marek';

System.debug('DEEP - ORIG RIDER: ' + original.Contact__r.FirstName);
System.debug('DEEP - COPY RIDER: ' + deepCopy.Contact__r.FirstName);