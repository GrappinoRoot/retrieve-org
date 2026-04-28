public class AccountCustomerOpportunityHandler{
    public static void createOpportunityWhenCustomer(List<Account> newAccounts, Map<Id, Account> oldMap) {
        // Set di Account da processare: Type cambiato a Customer - Direct
        Set<Id> accountIds = new Set<Id>();

        for (Account acc : newAccounts) {
            Account oldAcc = oldMap.get(acc.Id);

            if (oldAcc != null && acc.Type == 'Customer - Direct' && oldAcc.Type != 'Customer - Direct') {
                accountIds.add(acc.Id);
            }
        }

        if (accountIds.isEmpty()) return;
        
        // Query delle opportunity già esistenti con il nome richiesto
        List<Opportunity> existingOpps = [
            SELECT AccountId
            FROM Opportunity
            WHERE AccountId IN :accountIds AND Name = 'New Customer Opportunity'
        ];

        // Deduplica account già coperti
        Set<Id> accountIdsAlreadyHaveOpp = new Set<Id>();
        for (Opportunity o : existingOpps) {
            accountIdsAlreadyHaveOpp.add(o.AccountId);
        }

        // Prepariamo le Opportunity da inserire 
        List<Opportunity> toInsert = new List<Opportunity>();
        for (Id accId : accountIds) {
            if (accountIdsAlreadyHaveOpp.contains(accId)) continue;

            for (Integer i = 0; i < 2; i++) {
                toInsert.add(new Opportunity(
                    AccountId = accId,
                    Name = 'New Customer Opportunity',
                    StageName = 'Prospecting',
                    CloseDate = Date.today().addDays(30)
                ));
            }
        }
        // insert dml bulk
        if (!toInsert.isEmpty()) {
            insert toInsert;
            System.debug('Inserted opps: ' + toInsert.size());
        }
    }
}