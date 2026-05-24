sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"assettracker/assettracker/test/integration/pages/AssetsList",
	"assettracker/assettracker/test/integration/pages/AssetsObjectPage"
], function (JourneyRunner, AssetsList, AssetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('assettracker/assettracker') + '/test/flp.html#app-preview',
        pages: {
			onTheAssetsList: AssetsList,
			onTheAssetsObjectPage: AssetsObjectPage
        },
        async: true
    });

    return runner;
});

