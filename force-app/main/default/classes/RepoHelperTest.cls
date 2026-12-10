@IsTest
private class RepoHelperTest {
    @IsTest static void greetsFromRepo() {
        System.assertEquals('Hi from REPO Ved', RepoHelper.greet('Ved'));
    }
}
