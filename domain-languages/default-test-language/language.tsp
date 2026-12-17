// m1spec-artifact: domainLanguage 9c5eb6c9-abd1-4776-a1bf-30db50fda260
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Default Test Language". */
const domainLanguage: DomainLanguage = #{
  id: "9c5eb6c9-abd1-4776-a1bf-30db50fda260",
  name: "Default Test Language",
  color: "#000000",
  workObjects: #[
    #{
      id: "493a65b6-462f-4ed8-94b1-8772d4b62ecd",
      name: "Product",
      description: "A physical or digital item that can be bought, sold, or managed within the system",
      icon: "/iconify/mdi/package-variant.svg",
    },
    #{
      id: "48a089db-dea5-4bf1-93fa-11506a5fe51e",
      name: "Order",
      description: "A formal request to purchase one or more products, tracked through its lifecycle",
      icon: "/iconify/mdi/clipboard-list.svg",
    },
    #{
      id: "ddb161ff-603a-473d-8f0e-3c31b81ee372",
      name: "Invoice",
      description: "A financial document issued to a customer detailing amounts owed for products or services",
      icon: "/iconify/mdi/file-document.svg",
    },
    #{
      id: "34bfcdb3-8da3-4724-a8ac-d4935fef7dca",
      name: "Payment",
      description: "A monetary transaction that settles all or part of an outstanding invoice",
      icon: "/iconify/mdi/credit-card.svg",
    },
    #{
      id: "95994ea4-4b25-4a46-b316-e60a02f94edd",
      name: "Inventory",
      description: "The current stock levels and location of all products held by the organisation",
      icon: "/iconify/mdi/warehouse.svg",
    },
  ],
  actors: #[
    #{
      id: "2090af2d-2d4d-46e8-8e08-96797fdfadde",
      name: "Customer",
      description: "End user who browses, orders, and tracks purchases through the system",
      icon: "/iconify/mdi/account.svg",
      type: "human",
    },
    #{
      id: "16ece588-7dce-4f68-ad56-0bf92e371473",
      name: "Administrator",
      description: "Internal user with elevated privileges to manage configuration and override business rules",
      icon: "/iconify/mdi/shield-account.svg",
      type: "human",
    },
    #{
      id: "5baab810-91b4-46dc-a5ae-f07e91c27395",
      name: "System",
      description: "Automated process that executes scheduled tasks and reacts to domain events without human input",
      icon: "/iconify/mdi/cog.svg",
      type: "internalSystem",
    },
    #{
      id: "d076c843-1d7d-4fd2-a479-a81db46d470b",
      name: "Dynamics System",
      description: "Microsoft Dynamics CRM system that manages customer data and processes business transactions",
      icon: "/iconify/streamline-logos/microsoft-dynamics-logo-solid.svg",
      type: "internalSystem",
    },
    #{
      id: "d2606e10-e8e2-40f7-b548-6a386daf1101",
      name: "Mobile app",
      description: "A mobile application that allows customers to browse products, place orders, and track deliveries from their smartphones",
      icon: "/iconify/carbon/application-mobile.svg",
      type: "internalSystem",
    },
    #{
      id: "ceec8a15-8707-4ada-bc77-7fb5f8bc24f4",
      name: "Support Agent",
      description: "Internal staff member who assists customers and resolves issues on their behalf",
      icon: "/iconify/mdi/headset.svg",
      type: "human",
    },
    #{
      id: "bd0c6eef-4649-4277-8f99-675e967af04f",
      name: "Manager",
      description: "Business stakeholder who reviews reports, approves exceptions, and sets operational policies",
      icon: "/iconify/mdi/account-tie.svg",
      type: "human",
    },
  ],
  commands: #[],
  events: #[
    #{
      id: "2b154757-b274-48c8-a1ff-11b2e2a196f2",
      name: "Order Placed",
      description: "A new order has been successfully submitted and is awaiting fulfilment",
      icon: "/iconify/mdi/cart-check.svg",
    },
    #{
      id: "6f5e9efe-a393-47a1-b83a-29089ecc2e83",
      name: "Order Cancelled",
      description: "An existing order has been voided and no further processing will occur",
      icon: "/iconify/mdi/cart-remove.svg",
    },
    #{
      id: "4de57260-1b9e-4d65-af13-90c95f630a2c",
      name: "Payment Processed",
      description: "A financial transaction has been completed and funds have been captured",
      icon: "/iconify/mdi/cash.svg",
    },
    #{
      id: "428371e8-b8f4-473d-8f5b-765792ef8563",
      name: "Stock Updated",
      description: "Inventory levels for one or more products have changed",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
    #{
      id: "a02f103d-a620-4daa-897f-0e38199ccc72",
      name: "Account Registered",
      description: "A new customer account has been created and is ready for use",
      icon: "/iconify/mdi/account-check.svg",
    },
    #{
      id: "f883ece8-4276-4dc2-9595-5624d9e53e64",
      name: "Request Approved",
      description: "A pending action requiring authorisation has been granted and will now proceed",
      icon: "/iconify/mdi/check-decagram.svg",
    },
    #{
      id: "1420a0e9-078c-4337-bd0d-27308407cd6c",
      name: "Refund Issued",
      description: "Funds have been returned to the customer and the associated payment has been marked as refunded",
      icon: "/iconify/mdi/cash-minus.svg",
    },
  ],
  policies: #[
    #{
      id: "17d551fc-e651-4b0b-b665-a8d12e4ab923",
      name: "Order Validation Policy",
      description: "An order may only be confirmed when all requested products are in stock and payment authorisation succeeds",
      icon: "/iconify/mdi/shield-check.svg",
    },
    #{
      id: "4e0b1949-f8ae-48a8-a12a-721b3975cdc5",
      name: "Payment Authorization Policy",
      description: "Payments above a configurable threshold require a secondary verification step before capture",
      icon: "/iconify/mdi/lock-check.svg",
    },
    #{
      id: "d8b637f7-fb16-4603-b598-23723289153c",
      name: "Low Stock Alert Policy",
      description: "When inventory for any product falls below its reorder threshold, a replenishment command is automatically triggered",
      icon: "/iconify/mdi/alert-circle.svg",
    },
    #{
      id: "a0b0202c-d2f7-4ebc-be57-e57ab32e3c26",
      name: "Refund Eligibility Policy",
      description: "Refunds may only be issued within 30 days of the original payment and only for orders that have been fully delivered",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "e3bad387-cdca-424a-a497-2e4dfcb88bed",
      name: "Discount Application Policy",
      description: "Promotional discounts are applied automatically when a customer's basket meets the qualifying criteria defined in the active campaign",
      icon: "/iconify/mdi/tag-multiple.svg",
    },
  ],
  triggers: #[],
  datastores: #[],
};
