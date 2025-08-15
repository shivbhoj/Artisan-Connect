# Shopify App Configuration for Artisan Connect

This document outlines the configuration for the Shopify apps required for the Artisan Connect MVP. This represents the administrative work that would be done in the Shopify Admin UI.

## 1. Multi Vendor Marketplace (MVM) App

### Artisan Onboarding & Profiles (MVP Feature: Basic profile creation)
- **Vendor Registration:** Enabled.
- **Admin Approval for Vendors:** Enabled. All artisans must be verified before they can sell.
- **Vendor Profile Page:** Enabled. This will serve as the artisan's storefront.
  - **Profile Fields:** Business Name, Bio/Story, Profile Picture, Banner Image.
  - **Storytelling:** The "Bio/Story" field will be a rich text editor to allow artisans to fulfill the "storytelling capabilities" requirement.

### Product & Inventory (MVP Features: Product listing, Inventory management)
- **Allow Vendors to Add Products:** Enabled.
- **Product Fields:** Title, Description, Images (with drag-and-drop support), Price, SKU, Inventory Quantity.
- **Admin Approval for Products:** Disabled for MVP to allow artisans to manage their own listings freely, but can be enabled later.
- **Inventory Management:** Enabled. Artisans will be responsible for tracking their own stock levels.

### Commission (MVP Feature: Commission management)
- **Commission Type:** Global Percentage.
- **Commission Rate:** 12%.
- **Calculation Basis:** Commission is calculated on the product price, excluding shipping and taxes.

### Order Tracking (MVP Feature: Order tracking dashboard)
- **Vendor Order Dashboard:** Enabled. Artisans will have their own dashboard to view and manage their orders.

## 2. Product Reviews App (Third-Party)

### Reviews & Ratings (MVP Feature: User reviews and ratings)
- **Enable Reviews:** Yes.
- **Auto-publish:** Disabled. Reviews will be moderated to ensure authenticity.
- **Verified Purchase Badge:** Enabled to build trust.
- **Review Content:** Allow customers to leave a star rating (1-5), a written review, and upload photos.

## 3. Administrative Backend Features

### Artisan Verification Process (MVP Feature: User verification system)
- **Step 1: Application:** Artisans apply through the MVM registration form.
- **Step 2: Vetting:** An administrator reviews the artisan's application, checking for authenticity, quality of work, and alignment with the platform's values. This is a manual process.
- **Step 3: Approval:** The administrator approves the artisan's account in the MVM app dashboard, which sends an invitation to the artisan to set up their shop.
- **Step 4: Onboarding:** The artisan sets up their profile, products, and payment information.

### Analytics Dashboard (MVP Feature: Basic analytics dashboard)
- **Source:** This will be powered by the native Shopify Analytics dashboard.
- **Key Metrics:** Total sales, top-selling products, sales by artisan, average order value, and site traffic.
- **Artisan Access:** Artisans will have access to a limited dashboard in their MVM portal showing their own sales and product performance.

### Customer Support Ticketing System (MVP Feature: Customer support)
- **App:** A third-party helpdesk app (e.g., Zendesk, Gorgias, or a free alternative) will be integrated.
- **Configuration:**
  - A support email address (e.g., support@artisanconnect.com) will be connected.
  - A contact form will be added to the Shopify store.
  - Pre-written responses (macros) will be created for common questions (e.g., "Where is my order?").
  - Tickets will be routed to the appropriate person (e.g., a customer support agent or an administrator).
