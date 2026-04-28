trigger AccountTriggerOpp on Account (after update) {
    AccountCustomerOpportunityHandler.createOpportunityWhenCustomer(Trigger.new, Trigger.oldMap);
}