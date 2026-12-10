@IsTest
private class RepoHelperTest {
    @IsTest static void greetsFromRepo() {
        System.assertEquals('Hi from REPO Ved', RepoHelper.greet('Ved'));
    }

    @IsTest static void testShout() {
        System.assertEquals('HI FROM REPO VED', RepoHelper.shout('Ved'));
        System.assertEquals(RepoHelper.greet('Ved').toUpperCase(), RepoHelper.shout('Ved'));
    }
}
