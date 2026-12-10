public with sharing class RepoHelper {
    public static String greet(String name) {
        return 'Hi from REPO ' + name;
    }

    public static String shout(String name) {
        return greet(name).toUpperCase();
    }
}
