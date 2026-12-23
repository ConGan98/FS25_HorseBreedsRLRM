<p align="center">
  <img src="images/icon.png" alt="FS25 Horse Breeds for RLRM" width="220"/>
</p>

<h1 align="center">FS25 Horse Breeds for RLRM</h1>

A breed pack for **Realistic Livestock – Ritter (RLRM)** that adds **12 real-world horse breeds** and
**2 donkey breeds**. The game has no donkey animal, so the donkeys are added as horse breeds that can't be
ridden: they work as horses, with the limits listed under [Donkeys](#donkeys).

Each horse breed is born in its own real coat colours, at its own size, and with balanced stats: weight,
price, feed and how much riding it needs. Foals grow up through four stages, from a long-legged newborn to
the grown horse, stallions grow a stallion's crested neck, and every horse has its own white markings: a
star or a blaze, white socks or stockings, and on some breeds a roan, piebald or spotted coat.

> **The breeds are built on Giants' existing horse model.** Every breed uses the base game's horse with
> the base game's 8 coats (grey, pinto, palomino, chestnut, bay, black, seal brown and dun), scaled to the
> breed's size, with the pack's own manes, tails and leg feathers, and reshaped into foals and yearlings.
> Each breed is born only in the coats it really has, and each horse keeps its coat and its hair for life.
> The white markings and patterns are drawn on top of those coats by the pack's own shader. The donkeys have
> their own models, rigged onto the same horse skeleton.

## Requirements

- **[Realistic Livestock – Ritter (FS25_RealisticLivestockRM)](https://github.com/rittermod/FS25_RealisticLivestockRM)** — **required.**
  This pack is a bridge for RLRM and does nothing on its own. It lists RLRM as a required mod, so the
  game's mod screen warns you if RLRM isn't turned on. The breeds' weights, growth and values are set for
  **RLRM 1.5** and checked against its 1.5.0.0 release. With an older RLRM the prices won't match the
  tables below.

## Installation

1. Install and enable **RLRM** (link above).
2. Put `FS25_HorseBreedsRLRM.zip` in your Farming Simulator 25 `mods` folder.
3. Enable this pack in the in-game mod list.

### ⚠ Important — refresh the animal dealer
After loading the mod for the first time, **refresh the animal dealer** so the new breeds show up in
the buy list. Until the dealer is refreshed it will keep showing its old stock and the new breeds
won't appear.

### Updating from 0.10.0.0 or earlier
Refresh the animal dealer again so its stock is made with RLRM 1.5's weights and values. The horses you
already have keep their weights and carry on growing on the new growth curves, but most are worth less than
before, because RLRM 1.5 lowered horse prices to match real ones.

## Breeds in this pack

Each breed is available as a **mare** (female) and a **stallion** (male).

<p align="center">
  <img src="images/breeds.png" alt="The 12 breeds: their grown mares as the store shows them" width="720"/>
</p>

Each breed has its own store pictures, at every age: a newborn foal, a foal, a yearling, the grown mare and
the grown stallion. Each shows a typical horse of the breed with its coat, markings and mane, rendered from
the pack's own models.

<!-- BEGIN breed table -->
| Breed | Size | Coats | Mare / Stallion | Feed | Riding need | Mare at 5–10 yrs: never ridden – fit |
|-------|------|-------|----------------:|-----:|:-----------:|----------------------------------:|
| Draught | standard, 1.68 m (16.2 hh) | Grey, Bay, Chestnut, Seal Brown, Black | 600 / 700 kg | 436 | light (0.35) | 4600 – 7480 |
| Sport Horse | standard, 1.68 m (16.2 hh) | Bay, Seal Brown, Chestnut, Grey, Black | 550 / 620 kg | 430 | high (0.45) | 5400 – 8780 |
| Connemara Pony | pony, 1.44 m (14.1 hh) | Grey, Dun, Bay, Seal Brown, Black, Palomino | 360 / 400 kg | 281 | light (0.35) | 3400 – 5520 |
| Cob | small, 1.55 m (15.1 hh) | Pinto | 550 / 625 kg | 365 | low (0.3) | 3200 – 5200 |
| Thoroughbred | standard, 1.68 m (16.2 hh) | Bay, Seal Brown, Chestnut, Black, Grey | 480 / 520 kg | 446 | very high (0.55) | 6400 – 10400 |
| Arabian | small, 1.55 m (15.1 hh) | Grey, Bay, Chestnut, Black | 420 / 450 kg | 316 | high (0.5) | 5600 – 9100 |
| Quarter Horse | small, 1.55 m (15.1 hh) | Chestnut, Bay, Seal Brown, Palomino, Dun, Black, Grey | 500 / 560 kg | 380 | average (0.4) | 4800 – 7800 |
| Friesian | standard, 1.68 m (16.2 hh) | Black | 600 / 680 kg | 459 | average (0.4) | 6400 – 10400 |
| Haflinger | pony, 1.44 m (14.1 hh) | Palomino, Chestnut | 420 / 470 kg | 298 | low (0.3) | 3600 – 5850 |
| Clydesdale | heavy, 1.81 m (17.3 hh) | Bay, Seal Brown, Black, Chestnut | 800 / 900 kg | 569 | low (0.3) | 4400 – 7150 |
| Shire | heavy, 1.81 m (17.3 hh) | Black, Bay, Seal Brown, Grey | 850 / 1000 kg | 596 | low (0.3) | 4600 – 7480 |
| Percheron | heavy, 1.81 m (17.3 hh) | Grey, Black | 800 / 950 kg | 569 | low (0.3) | 4200 – 6820 |
| *RLRM base horse* | *standard* | *one coat each* | *500 / 530 kg* | *400* | *average (0.4)* | *4000 – 6500* |
<!-- END breed table -->

**How to read the numbers**
- **Size** — the breed's size class and its height at the withers, in metres and hands. The standard size
  is the base game's horse; the ponies, small and heavy horses are scaled copies of it.
- **Coats** — the colours the breed is born in. Each horse gets one of them and keeps it, in the paddock
  and while you ride it.
- **Mare / Stallion** — mature target weight in kg.
- **Feed** — the adult's daily food; water, straw and manure go up and down with it. Heavy horses eat the
  most, Thoroughbreds eat more than their size (hard keepers), cobs, ponies and the Haflinger less.
- **Riding need** — how much of the daily riding a horse needs to keep its fitness (the base game uses
  0.4). Fitness feeds into the sell price, so a Thoroughbred with "very high" needs riding nearly every
  day to fetch its best price, while the heavy horses and the cob stay fit on little. (A horse's health
  comes from its feed alone: riding and fitness don't change it.)
- **Mare at 5–10 yrs** — what a healthy, clean mare is worth with RLRM 1.5 at the age she's worth the most:
  never ridden – fully fit and ridden that day. Stallions are worth a little more. Younger horses are worth
  less (a 3-year-old about three quarters), and the value falls after 10 years. Poor health and dirt lower
  it too. RLRM 1.5 also gives every horse a meat value (about 3.5 per kg when grown), and a healthy horse
  never sells for less than that, however old. Only the day's own ride counts, so ride a horse on the day you
  sell it.

All stats are factors on RLRM 1.5's own horse (a 500 kg mare and a 530 kg stallion), so nothing is wildly
out of line with the base horses. Each breed shows a short info line in the purchase menu, and the pack
is translated into 9 languages (EN, DE, FR, IT, ES, NL, PL, PT, RU).

Breeds can be crossed: a foal takes the subtype of its mother or its father, as RLRM does for all animals.

## Sizes

| Size | Withers | Breeds |
|------|--------:|--------|
| pony | 1.44 m (14.1 hh) | Connemara Pony, Haflinger |
| small | 1.55 m (15.1 hh) | Arabian, Cob, Quarter Horse |
| standard | 1.68 m (16.2 hh) | Draught, Sport Horse, Thoroughbred, Friesian (the base game's horse) |
| heavy | 1.81 m (17.3 hh) | Clydesdale, Shire, Percheron |

Each size is a complete model of its own: the paddock horse, the horse in the livestock trailer and the
horse you ride all have the size, and they move with the base game's animations at that size, so the
hooves stay on the ground at every gait. A smaller horse takes shorter strides, so its legs move faster at
the same speed. While riding, the speeds are the same for every size, and the rider sits in the saddle of
each one.

## Body builds

Within its size, each breed has its own build. The table shows how it differs from the base game's horse:

<!-- BEGIN build table -->
| Breed | Width | Depth | Bone | Quarters | Neck |
|-------|------:|------:|-----:|---------:|-----:|
| Thoroughbred | −8 % | −2 % | −10 % | −4 % | −7 % |
| Arabian | −6 % | −4 % | −10 % | −4 % | −6 % |
| Sport Horse | — | +1 % | +2 % | — | — |
| Connemara Pony | +6 % | +4 % | +6 % | +3 % | +5 % |
| Friesian | +5 % | +4 % | +8 % | +3 % | +10 % |
| Draught | +8 % | +4 % | +10 % | +4 % | +5 % |
| Quarter Horse | +8 % | +1 % | +4 % | +15 % | +4 % |
| Clydesdale | +8 % | +5 % | +20 % | +4 % | +6 % |
| Haflinger | +12 % | +6 % | +12 % | +6 % | +8 % |
| Percheron | +16 % | +7 % | +15 % | +10 % | +10 % |
| Shire | +16 % | +7 % | +26 % | +8 % | +10 % |
| Cob | +18 % | +8 % | +22 % | +10 % | +12 % |
<!-- END build table -->

- **Width**: the whole body, wider or narrower. The legs set wider or narrower with it and stay straight.
- **Depth**: the barrel, deeper or shallower. The girth deepens and the belly drops, while the back and the
  saddle stay where they are.
- **Bone**: how thick the legs are below the elbow and the stifle (cannons, fetlocks and hooves), with the
  feathers on them. Each part of the leg thickens about its own middle.
- **Quarters**: the hindquarters, with a wider croup and thighs (the hind legs set wider with them) and
  rounder gaskins.
- **Neck**: deeper and wider, on mares as well as stallions (a stallion's crest comes on top).

No two horses of a breed are quite alike: each factor varies by up to 3 % either way from horse to horse (2 %
for depth). A horse keeps its build for life, in the paddock and under the saddle, and every player sees the
same. A foal shows half its breed's build at birth and fills out to all of it by two years. The mane, the
feathers, the saddle and the bridle stay on the body, and a horse moves as smoothly as the base game's at
every gait: the build is applied by the pack's shader before the game animates the horse.

## Foals and young horses

A horse grows through four stages, at its breed's size:

| Age | Stage | Height | Looks |
|-----|-------|-------:|-------|
| 0–4 months | newborn foal | about 64 % | long legs, a short and shallow body, a short neck, a big head; brush mane, fluffy tail |
| 4–12 months | foal | about 83 % | still leggy, filling out; foal's hair |
| 12–24 months | yearling | about 93 % | lanky and light; the breed's mane and tail |
| from 24 months | grown horse | 100 % | the breed's size; can be ridden |

A foal's legs are nearly full length at birth while its body is short and shallow, so it stands tall on
long legs. The young models are reshaped from the horse bone by bone (each leg bone, the body, the neck and
the head by their own factors), so every stage moves with the base game's animations in its own
proportions, with its hooves on the ground, and walks with a shorter, quicker stride. A horse changes to the
next stage's model as it ages, and keeps its coat.

Foals put on weight on RLRM 1.5's horse growth curve, fastest in their first year: a filly is nearly half
her adult weight at 6 months and about three quarters at 18 months, and fully grown at 4½ years. Colts
grow a little slower and finish at 5½ years. Donkeys grow the same way.

## Stallions and geldings

A stallion grows a stallion's neck: deeper and wider, its top raised most in the middle, and rounder jowls.
It starts at two years old, at half its full weight, and goes on thickening until about six. How heavy it
gets depends on the breed:

| Crest | Breeds |
|-------|--------|
| heavy | Cob, Friesian, Shire, Percheron |
| strong | Connemara Pony, Haflinger, Clydesdale |
| medium | Draught, Quarter Horse, Arabian |
| light | Sport Horse, Thoroughbred |

A gelding (gelded with RLRM) has only a fifth of a stallion's crest; once a stallion is gelded, its neck goes
down to a gelding's (at once when you geld it from the animal screen, by the next day when the herdsman
does). Mares and young horses keep the neck they have. The mane and the bridle stay on the neck, the neck
bends as smoothly as a mare's when grazing, and a ridden stallion shows the same neck as in the paddock.

## Hair

Every breed has its own manes, tails and feathers. Where a breed lists more than one mane, each horse
gets one of them (in the shares shown) and keeps it for life — in the paddock, under the saddle and for
every player in multiplayer.

<!-- BEGIN hair table -->
| Breed | Mane | Tail | Feathers |
|-------|------|------|:--------:|
| Draught | natural (45 %), split (20 %), pulled (35 %) | natural | — |
| Sport Horse | pulled (65 %), plaited (35 %) | squared off | — |
| Connemara Pony | thick (65 %), split (35 %) | natural | — |
| Cob | long (45 %), long and wavy (20 %), split (15 %), hogged (20 %) | long, to the ground | heavy |
| Thoroughbred | pulled (65 %), plaited (35 %) | squared off | — |
| Arabian | natural | natural | — |
| Quarter Horse | pulled (40 %), banded (35 %), hogged (25 %) | natural | — |
| Friesian | long (45 %), long and wavy (30 %), running braid (25 %) | long, to the ground | medium |
| Haflinger | thick (60 %), split (40 %) | natural | — |
| Clydesdale | thick (55 %), split (30 %), running braid (15 %) | natural | heavy |
| Shire | thick (55 %), split (30 %), running braid (15 %) | natural | heavy |
| Percheron | thick (55 %), split (25 %), running braid (20 %) | natural | light |
<!-- END hair table -->

- **Manes**
  - *natural*: medium length, falling to the left.
  - *thick*: fuller and a little longer (ponies and heavy horses).
  - *split*: a thick double mane, parted on the crest and falling to both sides.
  - *long*: long and full, some of it falling to the right.
  - *long and wavy*: as long, crimped into waves that run along the neck (Friesians and cobs).
  - *pulled*: short with a blunt edge, as shown sport horses wear it.
  - *banded*: a western show mane, pulled short and banded in small bunches that lie flat (Quarter Horses).
  - *plaited*: a row of plaits along the crest and a plaited forelock.
  - *running braid*: one braid along the crest from the poll to the withers, its end hanging over the
    withers (Friesians and heavy horses).
  - *hogged*: clipped off.

  The forelock goes with the mane: long with a long or wavy mane, none with plaits or a hogged mane.
- **Tails** — *natural*: to below the hocks; *long*: nearly to the ground; *squared off*: cut straight
  above the fetlocks.
- **Feathers** — long hair over the hooves: light (Percheron: a fringe at the back of the fetlocks), medium
  (Friesian: down the back of the cannons and round the fetlocks) or heavy (Clydesdale, Shire, Cob:
  long, full hair from below the knee and the hock, all round the fetlock and over the hoof to the ground,
  flaring out at the bottom).

Foals have a foal's hair until their first birthday: a short, fuzzy mane standing up like a brush, a tuft
of forelock and a short, fluffy tail (and their breed's feathers, a little shorter). From a year old they
grow their breed's mane and tail.

The hair is made of hair cards built by a script from the base game's mane and tail textures. Each card is
locks of strands with gaps between them, starting thin and at different heights, so no card shows a straight
edge; the ends taper to single strands close up, and at a distance the strands keep their fullness
instead of thinning out. Feathers have their own strand pictures, falling in locks and ending at different
heights over the hoof. The forelock falls from the poll in a few locks gathered down the forehead, each with
its own uneven end, and a tail's outline breaks up into strands instead of a smooth edge. The hair takes
the horse's coat colours (a palomino's flaxen mane, a bay's black one). On a pinto it is white where it
grows from white skin: a white stretch of mane over a white neck patch, white feathers on white legs and a
two-tone tail. It moves with the horse, at every size.

## Markings and coat patterns

Every horse has its own white markings, in the paddock, under the saddle and for every player in
multiplayer. Each breed has its own shares: a Friesian is almost always solid black, a Clydesdale nearly
always has a blaze and white stockings, and a Cob can be skewbald, piebald or spotted. Each horse
keeps its markings for life, from the day it is born.

<!-- BEGIN markings table -->
| Breed | White on the face | White legs (hind, front) | Patterns |
|-------|-------------------|--------------------------|----------|
| Draught | 65 %: star, stripe, blaze | 45 %, 33 %: pastern, fetlock, sock | — |
| Sport Horse | 70 %: star, stripe, blaze | 55 %, 41 %: pastern, fetlock, sock | — |
| Connemara Pony | 60 %: star, stripe, blaze | 40 %, 29 %: pastern, fetlock, sock | roan 10 % of dun, bay, seal brown, black |
| Cob | 90 %: stripe, blaze, bald face | 85 %, 72 %: sock, stocking, high stocking | piebald (black and white) 55 %; spotted (black spots on white) 8 % |
| Thoroughbred | 70 %: star, stripe, blaze | 60 %, 46 %: pastern, fetlock, sock | — |
| Arabian | 75 %: star, stripe, blaze | 60 %, 46 %: fetlock, sock, stocking | flaxen mane and tail 25 % of chestnut |
| Quarter Horse | 75 %: star, stripe, blaze | 65 %, 50 %: fetlock, sock, stocking | roan 12 % of chestnut, bay, seal brown, black; spotted blanket 5 % of all but greys; leopard spotted 2 % of all but greys; flaxen mane and tail 15 % of chestnut |
| Friesian | 10 %: star | — | — |
| Haflinger | 80 %: star, stripe, blaze | 25 %, 17 %: coronet, pastern, fetlock | flaxen mane and tail on every chestnut |
| Clydesdale | 98 %: stripe, blaze, bald face | 97 %, 90 %: sock, stocking, high stocking | sabino roan 35 % |
| Shire | 95 %: stripe, blaze, bald face | 95 %, 86 %: sock, stocking, high stocking | sabino roan 10 % of all but greys |
| Percheron | 40 %: snip, star, stripe | 15 %, 10 %: coronet, pastern | — |
<!-- END markings table -->

- **Face** — a *star* on the forehead, a *snip* on the nose, a *stripe* down the face, a *blaze* (a broad
  stripe to the muzzle) or a *bald face* (white across most of the face and over the muzzle). Every horse's
  is its own size and shape, and a white muzzle shows pink skin.
- **Legs** — white from the hoof up: a *coronet*, a *pastern*, a *fetlock*, a *sock* (to mid-cannon), a
  *stocking* (to the knee or hock) or a *high stocking* (above it). Each leg on its own, with the hind legs
  white more often than the front. The hoof keeps its colour, and the feathers are white where the leg is.
- **Shares** — "White on the face" is how many of the breed's horses have some white there (the commonest
  markings after it). "White legs" is how often a hind leg and a front leg is white. A horse with a lot of
  white on its face tends to have white legs as well.
- **Edges** — no marking has a hard line. Each has an uneven edge of its own, where white hairs thin out into
  the coat (up close you see the single flecks; further off they blend in).
- **Patterns** — at most one per horse, and only on the coats it comes in: *roan* (white hairs evenly
  through the body, the head and lower legs left dark), *sabino roan* (the Clydesdale's and Shire's: white
  hairs in patches, heaviest low on the body and on the belly, the topline and head keeping their colour),
  *piebald* (the Cob's pinto in black and white instead of
  brown and white), *spotted* and *leopard spotted* (white all over with spots of the coat), and a *spotted
  blanket* (white over the croup and hips, with spots). A *flaxen* mane and tail is a chestnut with the
  palomino's pale hair.
- **Haflinger** — now born palomino or chestnut, and every chestnut Haflinger has a flaxen mane and tail.
  Haflingers you already have stay palomino.

## In the livestock trailer

A horse in the livestock trailer looks as it does in the paddock: its own coat, mane, tail and feathers, its
build, a stallion's neck and its white markings, at its size and age. It stands still in the base game's
trailer pose.

## Riding age

The pack's horses can be ridden from **2 years (24 months)**. A younger horse has no "ride" prompt, the
hired worker's riding task passes it by, it can't be unloaded from a trailer as a free horse, and it
doesn't lose fitness for not being ridden. RLRM's own horses are not changed.

## Donkeys

Two donkey breeds, each as a **jenny** (female) and a **jack** (male):

<p align="center">
  <img src="images/donkeys.png" alt="The Irish Donkey and the Poitou Donkey as the store shows them" width="360"/>
</p>

<!-- BEGIN donkey table -->
| Breed | Height | Coats | Jenny / Jack | Feed | Jenny at 5–10 yrs |
|-------|--------|-------|-------------:|-----:|---------------:|
| Irish Donkey | 1.04 m (10.1 hh) | grey dun, light grey, brown, black, skewbald, skewbald brown | 190 / 210 kg | 145 | 700 |
| Poitou Donkey | 1.41 m (13.3 hh) | bay, black | 400 / 450 kg | 305 | 2500 |
<!-- END donkey table -->

- **Irish Donkey**: the small, hardy donkey of Irish farms. It's mostly grey-dun with the dark cross on its
  shoulders, but also comes in light grey, brown, black and skewbald (grey or brown with white).
- **Poitou Donkey**: the rare giant donkey of western France. It has a long shaggy coat (bay-brown or black),
  a big head and heavy bone.

### Donkeys work as horses, with limits

> **To the game, a donkey is a horse.** Neither FS25 nor RLRM has a donkey animal, so the pack adds the
> donkeys as breeds of the horse, the same way as its horse breeds, with their own models and some horse
> features turned off. Anything not listed as different below works just as it does for a horse.

**The same as a horse:**

- **They're listed with the horses.** In the animal dealer, the animal screen and RLRM's menus they're
  among the horses, not a separate animal.
- **They live with horses.** They use the horses' paddocks and stables, can share a pen with horses, and eat
  the horses' feed. There's no donkey-only building.
- **RLRM's horse rules apply.** Health, weight, ageing, getting dirty and being cleaned, buying, selling and
  moving them in a livestock trailer all work as for a horse.
- **They move like horses.** They use the horse's animations (walking, trotting, cantering, grazing, lying
  down) in a donkey's body, and the horse's footstep and chewing sounds.
- **They grow up like foals.** They go through the same four stages (newborn foal, foal, yearling, grown),
  each with its own model, walk and trailer look.

**Different from a horse (the limits):**

- **They can't be ridden.** There's no ride prompt, the hired worker's riding task passes them by, and they
  have no riding need. The animal screen shows only their cleanliness. A healthy, clean donkey sells for its
  full price without ever being ridden.
- **They breed only with donkeys.** Jennies and jacks can breed from 17 months, and a jenny carries her foal for
  12 months. RLRM pairs her only with a donkey jack, so there are no mules.
- **They don't get the horses' hair styles, builds, markings or stallion's neck.** Each donkey keeps its coat
  for life and has a short upright mane and a tufted tail. The Poitou's long coat moves with its body.
- **They bray.** The game has no donkey sound, so the pack brings its own: seven brays cut from recordings
  of real donkeys. The big Poitou's bray is lower and a foal's is higher and shorter. A bray lasts up to
  13 seconds, so donkeys call less often than horses.

## Known limits

- The hair is generated, not hand-sculpted: good from riding and paddock distance, plainer close up.
- On a grey horse the white markings hardly show (as on a real one), and a grey is never roan or spotted.
- The store and the animal screen show one picture per breed and age (a typical horse of the breed), not
  each horse's own coat and markings.
- RLRM's own horses (and the base game's) keep the base game's mane and tail.
- A young horse moves with the grown horse's animations in its own proportions: when it grazes, a newborn's
  muzzle stops just above the grass, and while it gets up or lies down its hooves can lift off the ground
  for a moment.
- The rider keeps the player's size, so on a pony your legs hang a little lower, and on a heavy horse a
  little higher, than on the base horse.
- Donkeys are horses to the game, with the limits listed under [Donkeys](#donkeys-work-as-horses-with-limits):
  they're listed among the horses, move with the horse's animations and footsteps, and can't be ridden.
  There are no mules.
- The brays come from three recorded donkeys, so a herd repeats the same few calls.
- The store shows one picture per donkey breed and age, in its first coat.

See [CHANGELOG.md](CHANGELOG.md) for what changed in each version.

## Credits

- Breed selection, stats and configuration by **Con_Gan**.
- Built for **Realistic Livestock – Ritter**. The horse model and coats are Giants assets; the store pictures
  are rendered from them.
- The donkeys are built from a free-to-use donkey model, rigged onto the base game's horse skeleton so they
  move with its animations. Their mane, tail and the Poitou's long coat use the hair picture of the base
  game's Highland cattle.
- The donkeys' brays are cut from free recordings on Wikimedia Commons:
  - *A donkey is braying in his enclosure in south of France* by **felix-blume**, CC0 (public domain),
    first published on [Freesound](https://freesound.org/people/felix.blume/sounds/157763/).
  - *Домашний Осёл, Киприотский* (a domestic donkey in Cyprus) by **Warper up**,
    [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). The pack's cut and levelled copies of it
    (`models/horse/sounds/donkeyBray_04.ogg` to `_06.ogg`) are under the same licence.
  - The donkey bray from Neumann C, Agil M, Widdig A, Engelhardt A (2013), *Personality of Wild Male Crested
    Macaques (Macaca nigra)*, PLOS ONE, [doi:10.1371/journal.pone.0069383](https://doi.org/10.1371/journal.pone.0069383),
    [CC BY 2.5](https://creativecommons.org/licenses/by/2.5/).
