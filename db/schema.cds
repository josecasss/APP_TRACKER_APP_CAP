using {
    cuid,
    managed,
} from '@sap/cds/common';

using {Attachments} from '@cap-js/attachments';

namespace assets.tracker;

entity Assets : cuid, managed {
    asset            : String(10);
    assetSubnumber   : String(4); // Ajustado a 4 para estándar ANLN2
    assetTagNumber   : String(30) = ( asset  || '-' || assetSubnumber ); // Ejemplo: 21000004-00
    assetDescription : String(40);
    inventoryNumber  : String(20);
    serialNumber     : String(20);
    companyCode      : String(4); // Ejemplo: TH00
    costCenter       : String(10);
    mainAssetNumber  : String(8); 
    attachments: Composition of many Attachments; //Attachments
    status           : Association to AssetStatus  ; // Asociación limpia
    // date : date default $now; // Fecha de creación del registro

}

entity AssetStatus : managed {
    key statusId          : String(2)  enum {
            ASSET_OK = '00'; // ASSET OK
            ASSET_DAMAGED = '01'; // ASSET DAMAGED
            NOT_MATCH_COST_CENTER = '02'; // NOT MATCH COSTCENTER
            WRITE_OFF = '03'; // ASSET DECOMMISSIONED
            SOLD = '04' // ASSET SOLD
        }; // Ejemplo: 00, 01
        @readonly
        statusDescription : String(20); // Ejemplo: ASSET OK
        criticality       : Integer
}





