sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"materialm/materialmanagement/test/integration/pages/ManufacturedMaterialsList",
	"materialm/materialmanagement/test/integration/pages/ManufacturedMaterialsObjectPage",
	"materialm/materialmanagement/test/integration/pages/RawMaterialsObjectPage"
], function (JourneyRunner, ManufacturedMaterialsList, ManufacturedMaterialsObjectPage, RawMaterialsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('materialm/materialmanagement') + '/test/flp.html#app-preview',
        pages: {
			onTheManufacturedMaterialsList: ManufacturedMaterialsList,
			onTheManufacturedMaterialsObjectPage: ManufacturedMaterialsObjectPage,
			onTheRawMaterialsObjectPage: RawMaterialsObjectPage
        },
        async: true
    });

    return runner;
});

