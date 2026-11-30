-- Migration 0044: product names, families, stories and notes from the Milsen & Croft SKU Master Blueprint.
-- Pulari (MC-KER-001) and Reimei (MC-JAP-001) replace the working names Mazha Fresh and Seiran Fresh.
-- The cover posters in the blueprint are theme references only; no product images are set here.
-- MC-KER-003 (Malathi) and MC-JAP-002 (Goken): the notes below are the blueprint's first draft and are being revised by the owner.
-- Both stay "concept", so nothing in this migration changes what the public can see except the two published fresh products.
-- Notes are stored top, then heart, then base.

update products set name = 'Pulari', family = 'Fresh', story = 'Inspired by the first monsoon rain of Keralam.',
  notes = '["Wet Earth Essence (Petrichor)","Malabar Lime","Green Apple","Crushed Mint Leaves","Aquatic Accord","Water Lily","Green Vetiver (Ramacham)","Oakmoss","Transparent Musk"]'::jsonb
 where code = 'MC-KER-001';
update products set name = 'Jwalan', family = 'Spicy', story = 'Inspired by crimson whispers under temple twilight.',
  notes = '["Red Chili Extract","Crimson Pepper","Blazing Ginger","Smoked Cardamom","Burning Incense","Cinnamon Bark","Red Sandalwood (Rakta Chandan)","Amber Resin","Smoldering Teak"]'::jsonb
 where code = 'MC-KER-002';
update products set name = 'Malathi', family = 'Floral', story = 'Inspired by the night-blooming jasmine of Malabar.',
  notes = '["Dewy Night Jasmine (Mulla)","Kaffir Lime Leaf","Green Stems","Royal Coral Jasmine (Parijatham)","Tuberose Absolute","Hedione","Smooth Santal","Creamy Musk","Iso E Super"]'::jsonb
 where code = 'MC-KER-003';
update products set name = 'Reimei', family = 'Fresh', story = 'Inspired by the dawn mist over Kyoto tea gardens.',
  notes = '["Cold-Pressed Yuzu","Japanese Mint","Kaffir Lime","Ceremonial Matcha Green Tea","Shiso Leaf","Ginger Blossom","Clean Vetiver","White Cedar","Transparent Musks"]'::jsonb
 where code = 'MC-JAP-001';
update products set name = 'Goken', family = 'Spicy', story = 'Inspired by the sacred Hinoki forests of Mount Koya.',
  notes = '["Sichuan Pepper","Black Pepper","Bergamot","Sacred Hinoki Wood","Kyara Incense Smoke","Dry Clove","Dark Amber","Guaiac Wood","Patchouli"]'::jsonb
 where code = 'MC-JAP-002';
update products set name = 'Hanami', family = 'Floral', story = 'Inspired by the cherry blossom blooms of Kyoto.',
  notes = '["Spring Cherry Blossom (Sakura)","Nashi Pear","White Ozone","Ethereal Pink Peony","Magnolia Petals","Camellia Blossom","Transparent White Suede","White Musk","Blond Woods"]'::jsonb
 where code = 'MC-JAP-003';
