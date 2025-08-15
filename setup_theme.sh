#!/bin/bash
set -e

echo "Creating theme directory structure..."
mkdir -p artisan-connect-theme/config
mkdir -p artisan-connect-theme/layout
mkdir -p artisan-connect-theme/locales
mkdir -p artisan-connect-theme/sections
mkdir -p artisan-connect-theme/snippets
mkdir -p artisan-connect-theme/templates

echo "Creating placeholder theme files..."
touch artisan-connect-theme/layout/theme.liquid
touch artisan-connect-theme/templates/index.liquid
touch artisan-connect-theme/templates/product.liquid
touch artisan-connect-theme/assets/theme.css
touch artisan-connect-theme/assets/theme.js

echo "Creating Shopify app configuration documentation..."
cat << EOF > SHOPIFY_APP_CONFIG.md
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

EOF

echo "Setup complete."
