-- Migration 0045: the region is called Keralam, and six journal drafts (three for Keralam, three for Japan).
-- Journal entries are inserted as drafts: nothing is public until staff review them and publish from Admin > Content.
-- Goken and Malathi entries avoid listing notes because those notes are still being revised.

update regions set name = 'Keralam' where code = 'KER';
update launches set name = replace(name, 'Kerala', 'Keralam') where name like '%Kerala%' and name not like '%Keralam%';

insert into site_pages (slug, kind, title, summary, body) values
  ('keralam-first-rain', 'journal', $t$The first rain of Keralam$t$, $s$Before Pulari there was a smell: dry earth meeting the first monsoon rain. How we chose to bottle the moment after the storm, not the storm itself.$s$, $b$Every place has a smell it is known for. In Keralam it arrives once a year, usually in the first days of June, when the south-west monsoon reaches the coast after months of heat.

First there is the dry earth, warm and dusty. Then the first drops land and something rises from the ground that everyone recognises without needing a word for it. The word that exists is petrichor, from the Greek for stone and for the fluid said to run in the veins of the gods. It is the smell of wet earth and stone, and it is the first note of Pulari.

We did not want a fragrance that smells like a storm. We wanted one that smells like the moment just after: the air cleaner, the leaves washed, the heat gone out of the day. So Pulari opens with wet earth, Malabar lime, green apple and crushed mint. At its heart are an aquatic accord and water lily, the flower of still ponds and backwaters. The base is green vetiver, which Malayalam calls ramacham, with oakmoss and a transparent musk that stays close to the skin.

Pulari is the Malayalam word for dawn, and the first rain often comes in the early hours, before the town is awake. That is the hour we were trying to catch.

Pulari is the first fragrance in our Malabar Rain collection. It is made in a limited run, because the first rain comes only once a year and we would like it to feel that way.$b$),
  ('keralam-ramacham', 'journal', $t$Ramacham, the cool root$t$, $s$In many homes in Keralam a bundle of dry roots sits near the water pot. It is also the quiet backbone of Pulari.$s$, $b$In many homes in Keralam, dried roots of a tall, fine-leaved grass are added to drinking water. The water takes on a faint colour and a cool, earthy taste. The grass is called ramacham in Malayalam. Elsewhere it is better known as vetiver.

Unlike most perfume ingredients, vetiver does not come from a flower. It comes from the roots, which grow deep and dense, and which are dried and distilled to make an oil that is green, earthy and a little smoky. It lasts a long time on skin, which is why perfumers use it as a base note, the part of a fragrance that is still there after the brighter notes have gone.

For Pulari we chose green vetiver, the fresher side of the root, and paired it with oakmoss and a clean, transparent musk. The aim was a base that feels like damp ground in the shade, not a heavy one. If you open the bottle on a hot afternoon, this is the part we hope you notice an hour later.

There is something fitting in the idea that the most lasting note in a fragrance about rain is a root that has always been used to keep people cool.$b$),
  ('keralam-night-jasmine', 'journal', $t$Jasmine after dark$t$, $s$Why the jasmine of Malabar is a night flower, and the thinking behind Malathi.$s$, $b$Walk through a village in Malabar in the evening and the air changes. Jasmine, called mulla in Malayalam, gives off more of its scent as the light fades, and strings of the white flowers are worn in the hair long after dark.

Jasmine is the heart of many great fragrances, and it behaves differently from most flowers. Its scent is rich and a little animal, sweet and green together. Another night flower, the coral jasmine, called parijatham, opens after sunset and drops from the branch by morning, so it can only be enjoyed in the dark hours.

Malathi, the third fragrance in our Malabar Rain collection, is built around that hour. We are still refining its notes, and we will share them here when it is ready. What we can say now is that it is a floral, that it begins with dew and green stems, and that it belongs to the night.

Malathi is not yet on sale.$b$),
  ('japan-uji-dawn-mist', 'journal', $t$Dawn over the tea gardens$t$, $s$Reimei is inspired by the mist that settles over the tea gardens near Kyoto at first light.$s$, $b$South of Kyoto, the hills around Uji have grown tea for centuries. In the early morning, mist gathers in the low rows between the hills and lifts slowly as the sun comes up. This is the picture behind Reimei, the first fragrance of our Miyako Accord collection. Reimei is the Japanese word for dawn.

The best tea for the ceremony is grown in shade for several weeks before it is picked, which makes the leaves sweeter and a deeper green. Ground to a fine powder, it becomes matcha. Its scent is green and creamy, a little marine, and not at all like the tea most of us brew at home. We wanted that quiet, green stillness at the heart of Reimei.

Around it we placed the brighter things of a cool morning: cold-pressed yuzu, Japanese mint and kaffir lime at the top, and shiso leaf and ginger blossom beside the matcha. The base is clean vetiver, white cedar and transparent musks, soft enough to disappear into skin.

Reimei is made in a limited run, the way a good tea harvest is. We hope it feels like standing at the edge of a garden before anyone else has arrived.$b$),
  ('japan-yuzu-winter', 'journal', $t$Yuzu, the winter citrus$t$, $s$A fruit that is too sour to eat, and why Japan has loved it for so long.$s$, $b$Yuzu looks like a small, bumpy mandarin and tastes far sharper than either a mandarin or a lemon. It is rarely eaten on its own. Instead, its juice and rind flavour broths, sauces and sweets, and its peel lends a clear, floral perfume to everything it touches.

It ripens in the cold months, and on the winter solstice many Japanese families float whole yuzu in the bath. The tradition is old, and it is said to keep winter illness away. Whatever the reason, there are few smells as cheerful on a short, dark day.

In perfumery, citrus oils are often pressed from the peel without heat, which keeps their brightness. Yuzu has a fresh, slightly bitter top note with a floral edge, and it fades quickly on skin, so it works best as the first impression, the thing you notice when the bottle is opened. In Reimei it is the opening note, followed by mint and kaffir lime.

If you hold a fresh yuzu and scratch the skin, you will smell what we mean.$b$),
  ('japan-koya-hinoki', 'journal', $t$Hinoki and the forests of Mount Koya$t$, $s$The sacred mountain behind Goken, and the wood that has built Japanese temples for centuries.$s$, $b$High in the mountains south of Osaka, Mount Koya has been a centre of Buddhist practice since the monk Kukai founded a monastery there in the early ninth century. Visitors walk through an old forest of tall cedars to reach the great cemetery at Okunoin, where the air is cool and very still.

Hinoki, the Japanese cypress, is a wood closely tied to this kind of place. Its pale, fine grain has been used to build temples and shrines, and it has a clean, lemony, resinous scent that people also know from traditional baths. Incense is part of daily life at the temples as well, and among the most prized materials is a rare grade of aloeswood known as kyara.

Goken is our attempt to put the feeling of that forest into a bottle: spice at the top, then hinoki and incense smoke, then a dark, warm base. The word means strong and steadfast. We are still finalising its notes and will share them here when it is ready.

Goken is not yet on sale.$b$)
on conflict (slug) do nothing;
