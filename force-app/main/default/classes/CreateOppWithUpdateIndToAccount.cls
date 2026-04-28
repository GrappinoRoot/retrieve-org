public class CreateOppWithUpdateIndToAccount {

    public static void createOppWhenIndustryTech(List<Account> newAccounts, Map<Id, Account> oldMap) {

        Set<Id> accountIdsToProcess = new Set<Id>();

        for (Account acc : newAccounts) {
            Account oldAcc = oldMap.get(acc.Id);

            if (oldAcc != null && acc.Industry == 'Technology' && oldAcc.Industry != 'Technology') {
                accountIdsToProcess.add(acc.Id);
            }
        }

        if (accountIdsToProcess.isEmpty()) return;

        List<Opportunity> existingOpps = [
            SELECT AccountId
            FROM Opportunity
            WHERE AccountId IN :accountIdsToProcess
            AND Name = 'Tech Opportunity'
        ];

        Set<Id> accountIdsAlreadyHaveOpp = new Set<Id>();
        for (Opportunity o : existingOpps) {
            accountIdsAlreadyHaveOpp.add(o.AccountId);
        }

        List<Opportunity> toInsert = new List<Opportunity>();

        for (Id accId : accountIdsToProcess) {
            if (accountIdsAlreadyHaveOpp.contains(accId)) continue;

            for (Integer i = 0; i < 3; i++) {
                toInsert.add(new Opportunity(
                    AccountId = accId,
                    Name = 'Tech Opportunity',
                    StageName = 'Prospecting',
                    CloseDate = Date.today().addDays(30)
                ));
            }
        }

        if (!toInsert.isEmpty()) {
            insert toInsert;
            System.debug('Inserted opps: ' + toInsert.size());
        }
    }
}