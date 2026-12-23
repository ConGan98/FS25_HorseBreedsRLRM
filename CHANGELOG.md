# Changelog

## 0.10.1.0 — 2026-12-23

### Changed
- **Prices for RLRM 1.5.** RLRM 1.5 values every horse on two things: its meat, and what it's worth as a
  horse you keep and ride. A horse sells for whichever is higher, and the pack's breeds now have both:
  - **Value as a horse:** RLRM 1.5 follows real European horse prices by age, so most horses are worth less
    than before. They're worth the most from 5 to 10 years old and lose value after that. A healthy mare in
    those years is worth 3200 (Cob) to 6400 (Thoroughbred, Friesian) never ridden, and 5200 to 10400 fully fit
    and ridden that day. A healthy, clean donkey jenny is worth 700 (Irish) or 2500 (Poitou).
  - **Meat value:** about 3.5 per kg of a horse breed's adult weight, as for RLRM's own horses. That's 1259 for
    a Connemara mare and 3496 for a Shire stallion. An old horse sells for this. A donkey's meat value goes
    by its price instead: 245 for an Irish jenny, 874 for a Poitou jenny.
- **Growth curves.** Foals and donkey foals now grow on RLRM 1.5's horse growth curves, fastest in their
  first year, instead of in a straight line. Mares and jennies are fully grown at 4½ years, stallions and
  jacks at 5½.
- **Weights follow RLRM 1.5's horse.** Foals are a little heavier at birth, and a stallion's or jack's top
  weight is higher. The breeds' adult weights don't change.
- **Stallions and jacks eat about 6 % more.** The pack's feed is scaled from RLRM's own stallion, which RLRM
  1.5 made lighter (530 kg, was 575) without cutting its feed.
- **Transport fees** follow RLRM 1.5: they go by the breed's price and the horse's age, so moving a grown
  horse costs less than half what it did for most breeds.
- **Donkeys in RLRM 1.5's animal details** show only their cleanliness, as on RLRM's other screens: no
  fitness or daily riding.
- **Needs RLRM 1.5** for these prices (checked against the 1.5.0.0 release). With an older RLRM the
  prices won't match the README tables.
- After updating, refresh the animal dealer so its stock is made with the new weights and values. The horses
  you already have keep their weights, but most are worth less than before.

### Fixed
- The README said fitness feeds into a horse's health. It doesn't: RLRM sets a horse's health from its feed
  alone. Riding and fitness only change its price.

## 0.10.0.0

### Added
- **Two donkey breeds: the Irish Donkey and the Poitou Donkey**, each as a jenny and a jack.
  - The **Irish Donkey** is small and hardy. It's mostly grey-dun with the dark shoulder cross, but also comes
    in light grey, brown, black and skewbald.
  - The **Poitou Donkey** is the rare giant of western France, with a long shaggy coat in bay-brown or black.
  - Donkeys live in the horses' paddocks and stables and eat their feed. They grow up through the same four
    stages as the foals, each with its own model, walk and trailer look.
  - Each donkey keeps its coat for life. It has a short upright mane and a tufted tail, and the Poitou's coat
    moves with its body.
  - Each breed has its own store picture at every age.
- **Donkeys can't be ridden.** They have no ride prompt, the hired worker's riding task passes them by, and
  they have no riding need.
  - The animal screen shows only their cleanliness, not fitness or daily riding.
  - A healthy, clean donkey sells for its full price.
- **Donkeys breed only with donkeys.** Jennies and jacks can breed from 17 months, and a jenny carries her foal
  for 12 months. There are no mules.
- **Donkeys bray.** The game has no donkey sound, so the pack brings seven brays cut from free recordings of
  real donkeys (credits in the README). The Poitou's bray is lower and a foal's is higher and shorter, and
  donkeys call less often than horses because a bray is long.

### Fixed
- **White markings no longer cover a horse's eyes.** On a leopard Quarter Horse or a spotted Cob the eyes could
  be painted white like the coat, or half covered by a spot, because the pack draws its markings by where they
  fall on the body. The eyes now always keep their own colour, whatever the coat, pattern or face marking.

## 0.9.4.4

### Changed
- **Shorter names for three breeds.** The Irish Draught, Irish Sport Horse and Irish Cob are now the Draught,
  Sport Horse and Cob, in every language. Only the names the game shows change, so horses already on a farm
  keep their breed.
- **RLRM is listed as a required mod.** The game's mod screen now warns you if RLRM isn't turned on, and
  offers to turn it on if it's installed. Without RLRM the pack does nothing.

## 0.9.4.3

### Fixed
- **Hair tapers to fine tips close up in the game.** Up close, manes, forelocks, tails, feathers and foal hair
  still ended in flat grey blocks with straight ends and even slits between them. 0.9.4.1 and 0.9.4.2 didn't
  find the cause (0.9.4.2's explanation was wrong). The real cause: the game draws the strands from smaller,
  blurred copies of the strand picture, and already does so at arm's length. The pack made those copies in a
  way that suits solid shapes, but on strands it turned each lock into a solid bar ending at its strands'
  average length. The close-ups used in testing drew the full-size picture, so the fault never showed there.
  Now the smaller copies keep each lock's uneven ends. Each lock of hair also narrows to a point at its tip,
  so it ends in a point even where the game draws the smallest copies. A pulled mane and a sport tail still end
  straight, as they're cut. The store pictures show the new hair.

## 0.9.4.2

### Fixed
- A second attempt at the square hair ends close up in the game, which made no difference there either. Each
  hair card now uses one set of picture positions for its colour and its strands. See 0.9.4.3.
- **Sharper store pictures.** GIANTS Editor drew them before it had loaded the full-size textures, so the
  coats and the hair came out softer than in the game. The pictures are now drawn from the full-size textures.

## 0.9.4.1

### Fixed
- A first attempt at the square hair ends close up in the game, which made no difference there. See 0.9.4.2.

## 0.9.4.0

### Changed
- **A natural forelock.** The forelock hung from between the ears as one wide, flat curtain with a square
  end. Now it falls from the poll in a few locks of strands that gather down the forehead, each ending at its
  own length in fine tips. It covers the poll with no hard edge across it between the ears. This is the
  normal and the long forelock, from yearlings up; the foal's tuft is as before.
- **Tails no longer end in a hard edge at the sides.** Some of the outer strands now stand out of the
  bundle, so the outline breaks up into strands and the tail looks a little fuller. This is every grown
  and yearling tail; the foal's tail is as before. The store pictures show the new forelocks and tails.

## 0.9.3.0

### Fixed
- **Manes, forelocks and tails taper to fine ends close up.** Up close, a grown horse's mane ended in flat,
  stepped combs, as if cut. The shader thickens the hair at a distance so it doesn't thin out, but it judged
  the distance by the strands' length, which the cards squeeze, so close up it used a blurred picture of the
  strands and thickened that. It now judges by their width. From riding and paddock distance the hair is as
  full as before.

### Changed
- **Softer leg feathers.** The feathers were a bell of flat, square-cornered panels with a flat white edge
  round the hoof. Now they fall in locks of fine strands with their own strand pictures, each lock ending at
  its own height over the hoof instead of folding along the ground. They're thinner where they start at the
  top, flare out less, and the cards turn this way and that, not all flat on the leg.
  - The hair no longer cuts into the leg and the hoof. A fifth of it used to sit inside where the fetlock and
    the hoof bulge out, and what showed on the hoof wall looked like white blots. Each lock now lies just
    clear of the leg, so heavy feathers stand fuller and cover more of the front of the hoof.
  - This changes the feathers at every age, foals' too. The store pictures show the new feathers and mane
    ends.

## 0.9.2.1

### Fixed
- **The foal mane no longer splits into a V.** Seen from behind, the brush mane of newborns and foals parted
  down the middle into two halves leaning apart, one lit and the other in shadow. It's now one bushy ridge
  whose tips nod to one side, then the other, along the neck. From the side it looks as before.

## 0.9.2.0

### Fixed
- **Horses show in the livestock trailer.** RLRM looks for the trailer model in the mod's top folder instead
  of `models/horse`, so the file wasn't found and the trailer looked empty. The log said
  `I3D file '.../FS25_HorseBreedsRLRM/horseStandardNewborn.i3d' not found`. The pack now points the trailer
  at the right file before it loads. The paddocks were never affected: the game reads their models from the
  right folder itself.

### Changed
- **A softer foal mane.** The short mane of newborns and foals (under a year) is now fine, crimped hair in
  uneven tufts that thins out at the poll and the withers. Before, it looked like stiff, cut-off bristles
  with straight edges, and a thin line of light showed along its base. The foal's forelock is softer too.
  - The hair now grows out of the skin, and each short card has a short strand picture of its own, so the
    strands aren't squeezed and don't blur into blocks at a distance.
  - The hair's alpha map is twice as wide (2048 × 1024) to hold the new strands. Grown horses' and
    yearlings' hair is unchanged, apart from the odd pixel at its edges from a distance.

## 0.9.1.0

### Changed
- **Horses in the livestock trailer look like themselves.** Each one shows its own coat, mane, tail and
  feathers, its build, a stallion's neck and its white markings and coat pattern, at its size and age, the
  same as in the paddock and under the saddle. Before, every trailer horse had the base build and a mare's
  neck, the default hair, no markings, and the breed's first coat.
  - The trailer now uses each horse's paddock model, held still in the base game's trailer pose, so the
    separate trailer models are gone.
- The zip is about 10 MB smaller.

## 0.9.0.0

### Added
- **Store pictures for every breed.** Each breed has its own picture at every age: a newborn foal, a foal, a
  yearling, the grown mare and the grown stallion (with his crested neck). They replace the base game's coat
  pictures in the store and the animal screen.
  - Each picture shows a typical horse of the breed, one the pack itself makes: a piebald Irish Cob with a
    blaze, white stockings and feathers; a sabino Clydesdale; a chestnut Haflinger with its flaxen mane; a
    Quarter Horse with a banded mane; a black Friesian with its long mane.
  - They are rendered in GIANTS Editor from the pack's own models and shaders, so they show the breed's size,
    build, coat, markings and hair as the game draws them.

### Changed
- The zip is about 3 MB bigger (60 pictures).

## 0.8.3.0

### Added
- **Four new manes.**
  - *Split*: a thick double mane, parted on the crest and falling to both sides of the neck. Connemaras,
    Haflingers, Irish Draughts, Irish Cobs and the heavy horses.
  - *Long and wavy*: a long mane crimped into waves that run along the neck, with a long forelock. Friesians
    and Irish Cobs.
  - *Running braid*: one braid along the crest from the poll to the withers, its end hanging over the withers.
    Friesians, Clydesdales, Shires and Percherons.
  - *Banded*: a western show mane, pulled short and banded in small bunches that lie flat down the neck.
    Quarter Horses.
- See the README's hair table for each breed's shares.

### Changed
- Nothing is saved, so a horse's mane is worked out again from its identity. Because the breeds above now have
  more manes to choose from, some of your horses of those breeds change to one of the new manes. None changes
  to a different one of the old manes. Tails and feathers stay as they were.

## 0.8.2.0

### Changed
- **Tails, manes and feathers no longer look boxy.** Every hair card used to be solid from its root down, so a
  tail showed rows of flat-topped boards where its cards began. The strands are now drawn as locks with gaps
  between them, each starting thin and at its own height, and the sheets under a mane have ragged edges. The
  tail's cards start on the dock, inside the tail, and lift off from there.
- **Hair keeps its fullness at a distance.** Alpha-tested hair thins out and breaks up as the game's smaller
  texture levels average it down; the pack's shader now makes up for that.
- **Fuller feathers.**
  - Clydesdale, Shire and Irish Cob: long, full hair from below the knee and the hock, all round the fetlock
    and over the hoof down to the ground, flaring out at the bottom (about three times as much hair).
  - Friesian: more than twice as much, down the back of the cannon and round the fetlock.
  - Percheron: a slightly fuller fringe.

## 0.8.1.0

### Changed
- **Soft edges on every marking.** Socks, stockings, stars, stripes, blazes and snips no longer end in a hard,
  straight line: each has an uneven edge of its own, where white hairs thin out into the coat. Up close you
  see the single flecks; further off they blend in (they fade to their average where they would be smaller
  than a pixel, so they don't flicker). The feathers fade with the leg, and the spots of a leopard or a
  blanket and the blanket's edge are softened the same way.
- **Clydesdales and Shires get a sabino roan** instead of the even roan: white hairs in patches, heaviest
  low on the body and on the belly and thinning up the flanks, with the topline, the head and patches of the
  body keeping their colour (35 % of Clydesdales, 10 % of Shires). The even roan of Quarter Horses and
  Connemaras is drawn as white hairs too, a little whiter than before.
- Nothing new is saved. Every horse keeps its face and leg markings, now drawn with soft edges. Because
  more Clydesdales and Shires are roan now, a few of your plain ones become sabino roans; every roan one
  stays roan.

## 0.8.0.0

### Added
- **White markings.** Every horse has its own: a star, snip, stripe, blaze or bald face, and white on each
  leg from a coronet up to a high stocking. The feathers are white where the leg is, and the hoof keeps its
  colour. Each breed has its own shares (see the README's table): a Friesian is almost always solid black,
  Thoroughbreds and sport horses often have a star and a sock or two, and a Clydesdale nearly always has a
  blaze and white stockings. A horse with a lot of white on its face tends to have white legs as well, and
  hind legs are white more often than front legs.
- **Coat patterns**, on the coats they come in:
  - roan Clydesdales, Shires, Connemaras and Quarter Horses (0.8.1: a sabino roan on the heavy horses);
  - piebald (black and white) and spotted Irish Cobs, next to the skewbald;
  - spotted-blanket and leopard-spotted Quarter Horses;
  - flaxen manes and tails on chestnut Arabians and Quarter Horses.
- **Chestnut Haflingers** with flaxen manes and tails, next to the palomino ones. Haflingers you already have
  stay palomino.
- The markings are drawn by the pack's shader from where each point is on the horse, so they need no new
  textures (the zip stays the same size). They stay on the skin at every gait, at every size and age, and a
  foal is born with the markings it keeps for life.

### Changed
- In multiplayer, the ridden horse also sends the horse's farm and unique ids (two short strings), so every
  client shows the same markings as the server. Savegames are not affected: nothing new is saved.

### Known limits
- Horses in the livestock trailer show no markings or patterns.
- On a grey the white hardly shows, and greys are never roan or spotted.

## 0.7.0.0

### Added
- **The body builds are back**, done another way. The pack now has its own horse shader
  (`shaders/horseBuildShader.xml`, the base game's horse shader with the build added): every vertex of the
  horse carries how far it moves for each build factor, and the shader moves it there before the game
  animates the horse. So the body really gets wider and deeper, the legs thicker, and a horse moves exactly
  as smoothly as the base game's at every gait. Each breed has its build within its size, every horse varies
  a little from the others, and a foal fills out from half its breed's build at birth to all of it at two
  years (see the README's table).
- **The stallion's neck is back**: a grown stallion's neck is deeper and wider, its top raised most in the
  middle, with rounder jowls. It starts at two years and grows until about six; a gelding keeps only a hint
  of it, and mares have none.
- The saddle, bridle and reins follow the build on a shader of their own (`shaders/horseTackShader.xml`),
  and so do the mane, tail and feathers.

### Changed
- The legs now thicken about their own middle, and with a wider body (or bigger quarters) they set wider
  and stay straight.
- The 41 extra joints that 0.6.0 put in the skeleton are gone; every model has the base game's skeleton
  again.
- The ridden horse still sends the same 6 bytes in multiplayer. Savegames are not affected.

### Known limits
- In the livestock trailer every horse has the base game's build and a mare's neck (the trailer uses one
  model per age for every horse).

## 0.6.1.0

### Fixed
- **Misshapen horses.** In 0.6.0 the pack's horses had sagging bellies, chests hanging almost to the knees
  and short, bunched-up legs, even on the breeds whose build is close to the base horse's. Every horse now
  has the base game's shape again.

### Changed
- **The body builds and the stallion's neck are switched off.** Both scaled extra joints in the skeleton,
  but the game skins a horse with each bone's position and rotation only and ignores its scale. A
  scaled joint never made the body wider or deeper; it only slid that part of the skin by an amount that
  grows with the joint's distance from the model's origin. That is what dropped the bellies, pulled the legs
  together, and showed a stallion's gums at the corner of its mouth. The stallion's neck from 0.5 never
  really thickened either: it only moved a little. The builds will come back done another way.
- Nothing else changes: breeds, coats, sizes, hair, foals and riding work as before. Savegames are not
  affected.

## 0.6.0.0

### Added
- **Body builds.** Within its size, each breed now has its own build. The Shire, Percheron and Irish Cob are
  broad and deep with heavy legs and big hooves, and the Clydesdale has the heaviest legs for its width. The
  Quarter Horse has big hindquarters, the Haflinger is a stocky pony, and the Thoroughbred and Arabian are
  narrow and fine-legged. Each breed has five factors: width, depth (the barrel drops below the back line,
  so the saddle stays put), bone (leg thickness), quarters, and neck (on mares too, with a stallion's crest
  on top). The README has a table of them.
- **Every horse its own.** Each factor varies a little from horse to horse, so no two horses of a breed are
  quite alike. A horse keeps its build for life, in the paddock and ridden, and every player sees the same.
- Foals show half their breed's build at birth and fill out to all of it by two years.

### Changed
- `Script/StallionLook.lua` is now `Script/BodyShape.lua`, which handles the build and the stallion's neck.
- Multiplayer: the ridden horse sends five more bytes (its build), so every player needs this version.

## 0.5.2.0

### Fixed
- **The ridden stallion's neck.** A stallion (or gelding) you ride now shows its neck; before, the ridden
  horse always had a mare's neck, because the script looked for the joints among the model's shapes instead
  of in its skeleton.
- **"uses many bones" warnings in the log.** The stallion joints no longer add bones to the horse's shapes:
  each joint takes its bone's place in the shape's bone list, so no shape has more bones than the base
  game's horse (60), and the engine no longer warns about `body_LOD2`.

## 0.5.1.0

### Fixed
- **A stallion's neck when grazing.** The neck no longer goes lumpy and the mane no longer tears into strips
  at the poll and the withers when a stallion (or a gelding) puts its head down. Each neck joint now takes
  over all of its bone's skin instead of part of it, so the neck bends as smoothly as a mare's. The neck is
  about as heavy as before: deeper and wider, its top raised most in the middle, and rounder jowls.

## 0.5.0.0

### Added
- **Stallions.** A grown stallion has a stallion's neck: deeper and wider, with a crest along its top, and
  rounder jowls. It starts at two years at half its full weight and goes on thickening until about six;
  how heavy it gets depends on the breed (heaviest on the Irish Cob, Friesian, Shire and Percheron, lightest
  on the Thoroughbred). The mane and the bridle stay on the neck, and a ridden stallion shows it too.
- **Geldings.** A gelded horse has only a fifth of a stallion's crest. Gelding a stallion slims its neck
  down: at once from the animal screen, by the next day when RLRM's herdsman does it.
- The README has a section on stallions and geldings.

### Changed
- Multiplayer: the ridden horse sends one more byte (its neck), so every player needs this version.

## 0.4.0.0

### Added
- **Foals and young horses.** A horse now grows through four stages, each at its breed's size:
  - newborn foal (0–4 months, about 64 % of the grown height): long legs, a short, shallow body, a short
    neck and a big head
  - foal (4–12 months, about 83 %)
  - yearling (12–24 months, about 93 %): lanky and light
  - the grown horse from 24 months, when it can be ridden

  Each stage is the horse reshaped bone by bone, with its own copy of the animations: it grazes, walks,
  canters, lies down and gets up like the base horse in its own proportions, with its hooves on the ground,
  and walks with a shorter, quicker stride. A horse changes to the next stage's model as it ages and keeps
  its coat.
- **Foal hair.** Newborns and foals have a short, fuzzy mane standing up like a brush, a tuft of forelock and
  a short, fluffy tail; foals of feathered breeds have their feathers. Yearlings grow their breed's mane and
  tail.
- Every stage has its own model in the livestock trailer.
- The README has a section on the young horses.

### Changed
- In the livestock trailer the grown horses show the pack's hair (a natural mane and tail) instead of the
  base game's painted mane.

## 0.3.0.0

### Added
- **Hair styles.** Every breed has its own mane, forelock, tail and leg feathers:
  - manes: natural, thick, long, pulled (short, blunt edge), plaited (a row of plaits and a plaited
    forelock) and hogged (clipped)
  - tails: natural, long to the ground, squared off
  - feathers: light, medium and heavy
  
  A breed with more than one mane gives each horse one of them (an Irish Sport Horse is pulled or
  plaited, an Irish Cob long-maned or hogged), and each horse keeps its styles for life — in the paddock,
  under the saddle and for every player in multiplayer. Nothing new is saved: the style comes from the
  horse's RLRM identity. The hair takes the horse's coat colours and moves with it at every size.
- **Pinto hair follows the patches.** On a pinto (the Irish Cob) the mane, forelock and feathers are white
  where they grow from white skin, and the tail is two-tone: white on the side of the white buttock.
- Tails hang and swing in a smooth curve and read as a round bundle of hair.
- The README lists each breed's hair.

### Changed
- The standard-size breeds (Irish Draught, Irish Sport Horse, Thoroughbred, Friesian) now use the pack's
  own model of the base horse (with the hair styles) instead of the base game's files, in the paddock and
  ridden. The livestock trailer still shows the base game's horse.

## 0.2.0.0

### Added
- **Breed sizes.** The breeds now come in four sizes, from the base game's horse:
  - pony, 1.44 m (14.1 hh): Connemara Pony, Haflinger
  - small, 1.55 m (15.1 hh): Arabian, Irish Cob, Quarter Horse
  - standard, 1.68 m (16.2 hh, the base game's horse): Irish Draught, Irish Sport Horse, Thoroughbred, Friesian
  - heavy, 1.81 m (17.3 hh): Clydesdale, Shire, Percheron

  Each size is its own model with its own copy of the animations, so it moves like the base horse at
  every gait, with the hooves on the ground. The size shows in the paddock, in the livestock trailer and
  while riding; the ridden horse's body, collision, jump height and stride are scaled with it, and the
  rider sits in its saddle.
- **Riding age.** The pack's horses can be ridden from 2 years (24 months). A younger horse can't be
  ridden or exercised by the hired worker, can't be unloaded from a trailer as a free horse, and doesn't
  lose fitness for not being ridden. RLRM's own horses are unchanged.
- The breed table in the README shows each breed's size.

## 0.1.0.0

### Added
- **12 horse breeds**, each as a mare and a stallion:
  - Irish: Irish Draught, Irish Sport Horse, Connemara Pony and Irish Cob
  - light horses: Thoroughbred, Arabian and Quarter Horse
  - baroque: Friesian
  - mountain: Haflinger
  - heavy horses: Clydesdale, Shire and Percheron
- **Real coat colours per breed.** Each breed is born only in its own colours, from the base game's 8
  coats: a Friesian is always black, a Haflinger golden with a flaxen mane, an Irish Cob coloured, a
  Connemara mostly grey or dun, a Quarter Horse in seven colours. Each horse keeps its coat for life.
- **The ridden horse keeps its coat.** In the base game a ridden horse shows its breed's first coat;
  now it wears its own, in single player and for every player in multiplayer.
- **Breed stats.** Weight, price, feed, water, straw, manure and transport cost per breed, calibrated
  against RLRM's own horse, and a riding need per breed: Thoroughbreds and Arabians need plenty of
  riding to stay fit, the heavy horses, the cob and the Haflinger very little.
- Breed info line in the purchase menu, in 9 languages (EN, DE, FR, IT, ES, NL, PL, PT, RU).
