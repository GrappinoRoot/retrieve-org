trigger AccountTriggerCreateTask on Account (after update) {
    CreateTaskUpRatingAcc.createTasksWhenRatingHot(Trigger.new, Trigger.oldMap);
}