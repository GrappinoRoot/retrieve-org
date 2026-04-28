public class CreateTaskUpRatingAcc {

    public static void createTasksWhenRatingHot(List<Account> newAccounts, Map<Id, Account> oldMap) {

        // 1) Set di Account da processare: Rating è cambiato in Hot
        Set<Id> accountIds = new Set<Id>();

        for (Account acc : newAccounts) {
            Account oldAcc = oldMap.get(acc.Id);

            // Consideriamo solo il cambio valore: da non-Hot a Hot
            if (oldAcc != null && acc.Rating == 'Hot' && oldAcc.Rating != 'Hot') {
                accountIds.add(acc.Id);
            }
        }

        // Se non ci sono account interessati, non facciamo nulla
        if (accountIds.isEmpty()) return;

        // 2) Deduplica: se esiste già almeno un Task "Hot Follow-up" sull'Account, non creiamo altri
        List<Task> existingTasks = [
            SELECT WhatId
            FROM Task
            WHERE WhatId IN :accountIds
            AND Subject = 'Hot Follow-up'
        ];

        Set<Id> accountIdsAlreadyHaveTask = new Set<Id>();
        for (Task t : existingTasks) {
            accountIdsAlreadyHaveTask.add(t.WhatId);
        }

        // 3) Prepariamo i Task da inserire (3 per Account)
        List<Task> toInsert = new List<Task>();

        for (Id accId : accountIds) {
            if (accountIdsAlreadyHaveTask.contains(accId)) continue;

            for (Integer i = 0; i < 3; i++) {
                toInsert.add(new Task(
                    WhatId = accId,
                    Subject = 'Hot Follow-up',
                    Status = 'Not Started',
                    Priority = 'High',
                    ActivityDate = Date.today().addDays(7)
                ));
            }
        }

        // Inserimento bulk (una sola DML)
        if (!toInsert.isEmpty()) {
            insert toInsert;
            System.debug('Inserted tasks: ' + toInsert.size());
        }
    }
}