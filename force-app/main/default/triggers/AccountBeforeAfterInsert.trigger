trigger AccountBeforeAfterInsert on Account (before insert, after insert) {

    // Before Insert → impostare Rating se vuoto
    if (Trigger.isBefore && Trigger.isInsert) {
        for (Account a : Trigger.new) {
            if (a.Rating == null) {
                a.Rating = 'Warm';
            }
        }
    }

    // After Insert → creare Task se Rating = 'Hot'
    if (Trigger.isAfter && Trigger.isInsert) {
        List<Task> tasksToInsert = new List<Task>();
        for (Account a : Trigger.new) {
            if (a.Rating == 'Hot') {
                Task t = new Task(
                    Subject = 'Follow up',
                    WhatId = a.Id,
                    Status = 'Not Started',
                    Priority = 'Normal'
                );
                tasksToInsert.add(t);
            }
        }
        if (!tasksToInsert.isEmpty()) {
            insert tasksToInsert;
        }
    }
}