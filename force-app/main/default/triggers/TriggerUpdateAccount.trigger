trigger TriggerUpdateAccount on Account (before insert) {
    for (Account acc : trigger.new) {
        if (acc.Rating == null) {
            acc.Rating = 'Warm';
        }
    }
}