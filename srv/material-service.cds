using mm as m from '../db/schema';

service MaterialService {

  entity ManufacturedMaterials as projection on m.ManufacturedMaterials;

  entity RawMaterials         as projection on m.RawMaterials;

  entity VendorInput          as projection on m.VendorInput;

}
