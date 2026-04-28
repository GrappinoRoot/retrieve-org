@isTest
private class TestAccountRatingTrigger {

    static testMethod void testBeforeAndAfterInsert() {
        // 1️⃣ Inserisco Account senza Rating → dovrebbe diventare 'Warm'
        Account acc1 = new Account(Name='Test Warm Account');
        insert acc1;

        // Ricarico il record dal database per verificare il valore modificato dal trigger
        Account acc1FromDb = [SELECT Rating FROM Account WHERE Id = :acc1.Id];
        System.assertEquals('Warm', acc1FromDb.Rating, 'Rating dovrebbe essere impostato a Warm');

        // 2️⃣ Inserisco Account con Rating 'Hot' → dovrebbe creare Task
        Account acc2 = new Account(Name='Test Hot Account', Rating='Hot');
        insert acc2;

        // Controllo che il Task sia stato creato
        List<Task> tasks = [SELECT Id, WhatId, Subject FROM Task WHERE WhatId = :acc2.Id];
        System.assert(tasks.size() == 1, 'Dovrebbe essere creato un Task per l\'Account Hot');
        System.assertEquals(acc2.Id, tasks[0].WhatId, 'Il Task dovrebbe essere collegato all\'Account Hot');
    }
}