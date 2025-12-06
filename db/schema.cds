using { cuid, managed } from '@sap/cds/common';

namespace mm;

// 1 : N  (ManufacturedMaterial → RawMaterials)

entity ManufacturedMaterials : cuid, managed {

  materialCode : String(20);
  description  : String(100);

  // 1 → N (association)
  rawMaterials : Composition of many RawMaterials
                   on rawMaterials.manufacturedMaterial = $self;
}


entity RawMaterials : cuid, managed {

  rawCode          : String(20);
  rawDescription   : String(100);

  // N → 1 (association)
  manufacturedMaterial : Association to ManufacturedMaterials;

  // 1 : 1 tightly coupled → Composition
  vendorInput      : Composition of one VendorInput
                       on vendorInput.rawMaterial = $self;
}


entity VendorInput : cuid, managed {

  rawMaterial  : Association to RawMaterials;

  vendorName   : String(80);
  vendorRating : Integer;
  vendorPrice  : Decimal(10,2);
}
