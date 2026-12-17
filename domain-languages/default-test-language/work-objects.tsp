// m1spec-artifact: workObjects 9c5eb6c9-abd1-4776-a1bf-30db50fda260
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Default Test Language", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "9c5eb6c9-abd1-4776-a1bf-30db50fda260",
  languageName: "Default Test Language",
};

/** A physical or digital item that can be bought, sold, or managed within the system */
@workObject("493a65b6-462f-4ed8-94b1-8772d4b62ecd")
@icon("/iconify/mdi/package-variant.svg")
model Product {}

/** A formal request to purchase one or more products, tracked through its lifecycle */
@workObject("48a089db-dea5-4bf1-93fa-11506a5fe51e")
@icon("/iconify/mdi/clipboard-list.svg")
model Order {}

/** A financial document issued to a customer detailing amounts owed for products or services */
@workObject("ddb161ff-603a-473d-8f0e-3c31b81ee372")
@icon("/iconify/mdi/file-document.svg")
model Invoice {}

/** A monetary transaction that settles all or part of an outstanding invoice */
@workObject("34bfcdb3-8da3-4724-a8ac-d4935fef7dca")
@icon("/iconify/mdi/credit-card.svg")
model Payment {}

/** The current stock levels and location of all products held by the organisation */
@workObject("95994ea4-4b25-4a46-b316-e60a02f94edd")
@icon("/iconify/mdi/warehouse.svg")
model Inventory {}
