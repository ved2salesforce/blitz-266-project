@IsTest
private class ProdOnlyHelperTest {
    @IsTest static void greetsByName() {
        System.assertEquals('Hello Ved', ProdOnlyHelper.greet('Ved'));
    }

    @IsTest static void farewellsByName() {
        System.assertEquals('Goodbye Ved', ProdOnlyHelper.farewell('Ved'));
    }

    @IsTest static void farewellsNullName() {
        System.assertEquals('Goodbye null', ProdOnlyHelper.farewell(null));
    }
}