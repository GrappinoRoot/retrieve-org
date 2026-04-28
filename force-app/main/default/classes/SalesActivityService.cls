public with sharing class SalesActivityService {

    public static void createPostSaleActivities(Set<Id> opportunityIds) {
        
        if(opportunityIds == null || opportunityIds.isEmpty()){
            return;
        }

        List<Opportunity> opps = [
            SELECT Id, AccountId, StageName
            FROM Opportunity
            WHERE Id IN :opportunityIds
            AND StageName = 'Closed Won'
        ];

        List<Sales_Activity__c> activitiesToInsert = new List<Sales_Activity__c>();

        for(Opportunity opp : opps){

            if(opp.AccountId == null){
                continue;
            }

            activitiesToInsert.add(new Sales_Activity__c(
                Account__c = opp.AccountId,
                Opportunity__c = opp.Id,
                Type__c = 'Hardware Presentation',
                Outcome__c = 'Positive',
                Next_Step_Date__c = Date.today().addDays(3)
            ));
        }

        if(!activitiesToInsert.isEmpty()){
            insert activitiesToInsert;
        }
    }
}