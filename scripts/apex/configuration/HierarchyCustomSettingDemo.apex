// Hierarchy Custom Setting demo: kaskáda User -> Profile -> Org Default (0 SOQL)
Bike_Settings__c effectiveSetting = Bike_Settings__c.getInstance();
System.debug('Effective (getInstance): ' + effectiveSetting.Discount_Percent__c);

// Čistě Org Default (ignoruje Profile i User override)
Bike_Settings__c orgDefault = Bike_Settings__c.getOrgDefaults();
System.debug('Org Default (getOrgDefaults): ' + orgDefault.Discount_Percent__c);

// Přesná hodnota pro konkrétního uživatele (bez fallbacku na kaskádu - jinak null)
Bike_Settings__c exactUser = Bike_Settings__c.getValues(UserInfo.getUserId());
System.debug('Exact User (getValues): ' + exactUser?.Discount_Percent__c);