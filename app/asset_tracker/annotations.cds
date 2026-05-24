using AssetTrackingService as service from '../../srv/assets-service';
annotate service.Assets with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : assetTagNumber,
                Label : 'Asset Tag Number TEST',
            },
            {
                $Type : 'UI.DataField',
                Value : asset,
                Label : 'Asset',
            },
            {
                $Type : 'UI.DataField',
                Value : assetDescription,
                Label : 'Asset Description',
            },
            {
                $Type : 'UI.DataField',
                Value : assetSubnumber,
                Label : 'Asset Sub Number',
            },
            {
                $Type : 'UI.DataField',
                Value : companyCode,
            },
            {
                $Type : 'UI.DataField',
                Value : mainAssetNumber,
                Label : 'Main Asset Number',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Status',
            ID : 'Pruebita',
            Target : '@UI.Identification',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : asset,
            Label : 'Asset',
        },
        {
            $Type : 'UI.DataField',
            Value : assetSubnumber,
            Label : 'SNo.',
        },
        {
            $Type : 'UI.DataField',
            Value : assetTagNumber,
            Label : 'Asset TAG',
        },
        {
            $Type : 'UI.DataField',
            Value : assetDescription,
            Label : 'Description',
        },
        {
            $Type : 'UI.DataField',
            Value : status.statusId,
            Criticality : status.criticality,
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : costCenter,
        },
        {
            $Type : 'UI.DataField',
            Value : companyCode,
        },
    ],
    UI.SelectionFields : [
        companyCode,
        costCenter,
        status_statusId,
    ],
    UI.Identification : [
        {
            $Type : 'UI.DataField',
            Value : status_statusId,
            Label : 'Status',
            Criticality : status.criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Value : status.statusDescription,
            Label : 'Status Description',
        },
    ],
    UI.HeaderInfo : {
        TypeName : 'Assets',
        TypeNamePlural : 'Assets',
        Title : {
            $Type : 'UI.DataField',
            Value : assetDescription,
        },
        TypeImageUrl : 'sap-icon://technical-object',
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Asset Overall',
            ID : 'Status',
            Target : '@UI.FieldGroup#Status',
        },
    ],
    UI.FieldGroup #Status : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : status.statusId,
                Criticality : status.criticality,
            },
            {
                $Type : 'UI.DataField',
                Value : assetTagNumber,
                Label : 'Asset Tag Number',
            },
            {
                $Type : 'UI.DataField',
                Value : inventoryNumber,
                Label : 'Inventory Number',
            },
        ],
    },
);

annotate service.Assets with {
    status @(
        Common.Text : status.statusDescription,
        UI.MultiLineText : false,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'AssetStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status_statusId,
                    ValueListProperty : 'statusId',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.Text.@UI.TextArrangement : #TextSeparate,
        Common.FieldControl : #Mandatory,
        Common.Label : 'Status ',
    )
};

annotate service.Assets with {
    companyCode @Common.Label : 'Company Code'
};

annotate service.Assets with {
    costCenter @Common.Label : 'Cost Center'
};

annotate service.AssetStatus with {
    statusId @(
        Common.Label : 'Status',
        Common.Text : statusDescription,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Assets with {
    asset @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Assets',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : asset,
                    ValueListProperty : 'asset',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'assetDescription',
                },
            ],
            Label : 'AssetValueHelp',
        },
        )};

annotate service.AssetStatus with {
    statusDescription @(
        UI.MultiLineText : true,
        )};

