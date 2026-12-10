@IsTest
private class Car_ObjectTest {
    // Verifies CRUD access on the Car__c object before performing DML.
    @IsTest
    static void testCrudAccess() {
        Schema.DescribeSObjectResult carDescribe = Car__c.SObjectType.getDescribe();
        System.assert(carDescribe.isCreateable(), 'Current user should be able to create Car__c records');
        System.assert(carDescribe.isAccessible(), 'Current user should be able to access Car__c records');
        System.assert(carDescribe.isUpdateable(), 'Current user should be able to update Car__c records');
        System.assert(carDescribe.isDeletable(), 'Current user should be able to delete Car__c records');
    }

    // Verifies field-level security on the standard Name field.
    @IsTest
    static void testFieldLevelSecurity() {
        Schema.DescribeFieldResult nameField = Car__c.Name.getDescribe();
        System.assert(nameField.isAccessible(), 'Name field should be accessible');
        System.assert(nameField.isCreateable(), 'Name field should be createable');
    }

    // Verifies a Car__c record can be created, read, updated and deleted
    // with CRUD/FLS checks enforced.
    @IsTest
    static void testRecordLifecycle() {
        Test.startTest();

        // Create
        System.assert(Car__c.SObjectType.getDescribe().isCreateable(), 'Car__c must be createable');
        System.assert(Car__c.Name.getDescribe().isCreateable(), 'Name must be createable');
        Car__c car = new Car__c(Name = 'Test Car');
        insert car;
        System.assertNotEquals(null, car.Id, 'Car__c record should have an Id after insert');

        // Read
        System.assert(Car__c.SObjectType.getDescribe().isAccessible(), 'Car__c must be accessible');
        Car__c retrieved = [SELECT Id, Name, OwnerId FROM Car__c WHERE Id = :car.Id LIMIT 1];
        System.assertEquals('Test Car', retrieved.Name, 'Name should match the inserted value');
        System.assertEquals(UserInfo.getUserId(), retrieved.OwnerId, 'Owner should default to running user');

        // Update
        System.assert(Car__c.SObjectType.getDescribe().isUpdateable(), 'Car__c must be updateable');
        retrieved.Name = 'Updated Car';
        update retrieved;
        Car__c reRead = [SELECT Id, Name FROM Car__c WHERE Id = :car.Id LIMIT 1];
        System.assertEquals('Updated Car', reRead.Name, 'Name should reflect the update');

        // Delete
        System.assert(Car__c.SObjectType.getDescribe().isDeletable(), 'Car__c must be deletable');
        delete reRead;
        System.assertEquals(0, [SELECT COUNT() FROM Car__c WHERE Id = :car.Id], 'Car__c record should be deleted');

        Test.stopTest();
    }
}
