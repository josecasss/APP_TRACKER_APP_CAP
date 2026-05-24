using {assets.tracker as db} from '../db/schema';

service AssetTrackingService {
    @odata.draft.enabled: true
    entity Assets      as projection on db.Assets;

    @odata.draft.enabled: true
    entity AssetStatus as projection on db.AssetStatus;

    annotate db.Assets {
        asset            @changelog;
        assetDescription @changelog;
        status           @changelog;
    }
}
