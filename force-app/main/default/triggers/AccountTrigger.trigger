trigger AccountTrigger on Account (after update) {
    CreateOppWithUpdateIndToAccount.createOppWhenIndustryTech(
        Trigger.new,
        Trigger.oldMap
    );
}