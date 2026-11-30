# Batch 3: what the parcels handed back (coordinator's summary for integration)

Every parcel below is committed under `staging/` and `lean/TopologyByExample/Wip/` (checkpoint commits "Batch 3
(staged): …"). Each ran the real generator on a scratch copy and built its Wip modules with `--wfail`. This file
collects the items the integrator must act on; it replaces "every parcel's hand-back" in `parcels/I-integration.md`.
Where this file and that brief differ, this file is later and wins.

## Rows

Finished (57 rows): T1 and T2 are theory only.

| Parcel | Rows (staging ids) |
|---|---|
| S16 | `converging-sequence-non-hausdorff`, `fortissimo-sierpinski`, `two-limit-lattice` |
| S14 | `golomb-space`, `kirch-space`, `irrational-slope` |
| S2 | `indiscrete-rational-extension`, `indiscrete-irrational-extension`, `pointed-rational-extension`, `pointed-irrational-extension`, `discrete-rational-extension`, `rational-extension-plane` |
| S13 | family `closed-ray-topologies` with members `closed-ray-bounded-rationals`, `closed-ray-omega-one`; `omega-one-plus-one-plus-reverse-omega`, `cofinite-left-ray-omega-one` |
| S10 | `knaster-kuratowski-fan`, `punctured-knaster-kuratowski-fan` |
| S1 | `deleted-dieudonne-plank`, `thomas-plank`, `alexandroff-plank`, `dieudonne-plank` |
| S3 | `countable-complement-extension`, `deleted-sequence-of-intervals`, `reals-cocountable-point` |
| S6 | `butterfly-space`, `rational-tangent-disc` |
| S7 | `irregular-lattice`, `arens-square`, `scott-arens-square`, `simplified-arens-square` |
| S15 | `strong-ultrafilter`, `katetov-subspace` |
| S11 | `real-projective-plane`, `long-circle`, `altered-long-ray` |
| S8 | `post-office-metric`, `radial-metric`, `radial-interval`, `countable-bouquet-of-circles` |
| S4 | `telophase`, `modified-telophase`, `omega-one-plus-one-doubled-endpoint`, `everywhere-doubled-line`, `double-origin-plane` |
| S9 | `nested-rectangles`, `nested-angles`, `infinite-cage`, `wheel-detached-spokes`, `integer-broom` |
| S5 | `deleted-diameter`, `deleted-radius`, `half-disc`, `radial-plane` |
| S12 | see "S12" at the end of this file |

**Not to be promoted:** `staging/spaces/wheel-without-hub/` and `Wip/WheelWithoutHub.lean` are a scaffold and a stub
(deferred to a later batch; the plan is in `work/batch-3-S8/notebook.md`). Leave both where they are, untouched; so
`Wip/` is not removed at the end of this batch, and it must hold nothing else.

**No new row:** book #100 / π-Base S000098 (the minimal Hausdorff topology) is homeomorphic to content's
`non-urysohn-space` (S7 gives the map: a ↦ pole false, −a ↦ pole true, (ω, j) ↦ mid (j−1), (i, j) ↦ iso false (j−1)
(i−1), (−i, j) ↦ iso true (j−1) (i−1); the neighbourhoods match `poleNhd` and `midNhd`). Add `steen-seebach: [100]`
and `pi-base: S000098` to that space's cross-ids (check the comparison agrees first) and the alias "minimal Hausdorff
topology"; its page may say the book's presentation is the same space. The homeomorphism is not formalised; say
nothing about "no strictly coarser Hausdorff topology" (not proved).

## The decisions of step 1 of the brief (settled; do not ask)

- Page boundaries are as the parcels staged them: the closed-ray family is one page with two members; "same row"
  pairs are separate pages with **no comparison or non-homeomorphism claim** unless a Lean result on the page proves
  it; the integer broom is a base row; the rational/irrational extensions are six separate pages.
- The radial metric and the wheel without its hub: the wheel is deferred, so nothing to decide.
- The radial plane's second-category cell is settled (true, in Lean): step 4 of the brief (open problem) does not apply.

## Theory to promote (wave 1) and Lean moves

- **T1**: promote its properties and theorems; **replace** `content/theorems/open-extension-second-category.md` by
  T1's staged copy (`--check` flags the duplicate until then). Move its six Wip modules (`Submetrizable`,
  `ClosedDiscreteContinuum`, `Dowker`, `OrderSeqCompact`, `OpenExtensionSecondCategory`,
  `CompletelyMetrizableUnion`) to `Theorems/` (or into existing files where they belong). Many rows' chosen
  derivations go through T1's theorems (`metrizable-implies-submetrizable`,
  `submetrizable-implies-functionally-hausdorff`, `perfectly-normal-implies-countably-paracompact`,
  `closed-discrete-continuum-implies-not-countable-extent`, the two Jones implications, T488), so T1 goes first.
- **T2**: its Wip module to `Operators/ProductTransfers.lean`; the first/second-factor records are split; link them
  from `content/operators/product.md` as the existing ones are.
- **Existing rows after T1** (the brief's "assert the minimal set"): consider giving the Niemytzki plane, the
  rational sequence topology and the Sorgenfrey plane the `closed-discrete-continuum` fact so that their ¬normal /
  ¬countably paracompact derive through Jones; the deleted Tychonoff plank's ¬normal and ¬countably paracompact
  proofs can cite `deleted-product-not-normal` (`OmegaOnePlusOne.exists_ne_infty_forall_mem`). Do these only where
  cheap and clean; say which you did.
- **Staged theory by parcel** (promote with the rows that use it): S1 `deleted-product-not-normal`; S2
  `same-closures-connected`, `real-refinement-dense-codense-open-set`; S10 `baire-dense-subspace`,
  `dispersion-point-totally-path-disconnected`; S14 `closures-of-open-sets-meet`; S15
  `dense-subspace-extremally-disconnected`; S11 `one-point-compactification-completely-normal-of-t2` (a transfer
  theorem; the long circle's complete normality derives from it); S8 `collapse-closed-metrizable`,
  `collapse-not-first-countable`, `collapse-baire`; S4 `twin-points`, `closure-neighbourhood-regular-open`; S5
  `plane-horizontal-vertical-baire`.
- **Where the Lean goes** (rename modules, fix imports between them, set every `lean.module`, add to
  `lean/TopologyByExample.lean` and `lean/README.md`):
  - `Theorems/`: `ClosuresMeet` (S14); `DeletedProduct` (S1); `CollapseQuotient`, `SeparatedSets` (S8); `TwinPoints`
    (S4); `PlaneBaire` (S5); `ExtremallyDisconnectedDense` (S15; or merge into `Theorems/Disconnectedness.lean`);
    `OnePointCompletelyNormal` (S11; into `Operators/OnePoint.lean` or its own file); the closed-ray family's theory
    to `Theorems/ClosedRayTopologies.lean` (its `implies_proof`s cite `Theorems/RightOrderTopologies`); S2's
    `RealExtensions` holds six rows' values and two general lemmas: split or keep as one `Spaces/` file as reads best.
  - Single lemmas to rehome: S10's `baireSpace_of_isInducing_of_denseRange` → `Theorems/Category.lean`,
    `totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl` → `Theorems/Disconnectedness.lean`; S13's
    `PartialOrder`/`LinearOrder` instances on `Topology.WithUpperSet` to a shared place (check there is no duplicate
    already); S3's `Set.Countable.isMeagre_real` sits in `_root_`: move it into the project namespace or
    `Theorems/Category.lean`; S7's `t25Space_of_exists_closure` (in `ArensPlane.lean`) may stay with the Arens plane.
  - `Spaces/`: every other module, one per space except: `KnasterKuratowskiFan` (both fans), `ArensPlane` (generic,
    used by `ArensSquare` and `ScottArensSquare`), `DeletedDiscs` (generic, used by `DeletedDiameter` and
    `DeletedRadius`), `ArithmeticProgression` (used by `GolombSpace` and `KirchSpace`).
  - Imports of other Wip modules to fix after the moves: `RealExtensions`, `ButterflySpace` → `Submetrizable`;
    `RationalTangentDisc` → `CompletelyMetrizableUnion`; `KatetovSubspace` → `ExtremallyDisconnectedDense`;
    `PostOfficeMetric`, `RadialMetric` → `SeparatedSets`; `RadialInterval`, `CountableBouquetOfCircles` →
    `CollapseQuotient`; the S4 spaces → `TwinPoints`; `RadialPlane` → `PlaneBaire`; the S1 planks → `DeletedProduct`.
  - `CountableBouquet` and `RadialInterval.Wedge` must stay `abbrev`s of `Quotient` (Mathlib's quotient instances).
- **Order of promotion:** `scott-arens-square` links `arens-square` (promote together); the S15 rows link T1's and
  S15's theorem pages; `long-circle` needs the S11 transfer; `dieudonne-plank` and `long-circle` are constructed rows
  (wave 3).
- `lake lint` was not run by S10 and S5 (nor, probably, by others): run it on the integrated library.

## Source differences to pin (`data/crosswalks/content--sources/differences.yaml`)

Read each parcel's argument (above, or the value's proof) before pinning; each is Lean-proved. A book error also goes
in the errata as the pins do.

1. `countable-complement-extension` / locally-connected: book #63 says true, we say false (S3; **new book error**).
2. `arens-square` / urysohn: book #80 says true (its T₂½ column), we say false: two rational points at the same
   height in 1/4 < x < 3/4 have no disjoint closed neighbourhoods. The book's separate "not functionally Hausdorff"
   claim (item 3) is right. Page image checked (p. 99).
3. `simplified-arens-square` / semiregular: book #81's chart says false, its own text (item 1, p. 100) says
   semiregular; we say true.
4. `radial-interval` / paracompact: book #141's charts conflict with each other; we say true.
5. `nested-rectangles` / weakly-locally-compact, locally-relatively-compact, sigma-locally-compact: book #115 says
   false, we say true (closed in the plane).
6. `nested-angles`: the same three cells, book #122 says true, we say false (the apex).
7. `infinite-cage`: the same three cells, book #123 says true, we say false ((0, 5/2, 0)).
8. `integer-broom` / completely-normal: book #121 **and π-Base S000118** say true, we say false (**new**; the
   separated sets {(2,0)} and {(1,1/k)}). Page image checked (p. 200). Add the π-Base side to the row's
   `upstream_corrections`-style note wherever the crosswalk records such.
9. S16's expected pins (book #80 is item 2; #115, #122, #123 are items 5–7) — nothing further.

Also: update the crosswalk note for π-Base S000185 (`two-limit-lattice` covers it; S16). π-Base's S71 description
puts the points (i, 0) in the isolated set; the book has (i, k), i, k > 0 (a note, not a pin, unless a cell flags).

## Smaller items

- Space groups: none of the new rows is in `content/space-groups.yaml`; add every one (the brief's step 6 suggests
  groups). Hedgehog/metric rows of S8 need a group; the real projective plane goes with the sphere and torus.
- S13: the bounded-rationals member's hypothesis includes `countable` (not `embeds-in-reals`); the ω₁ member needs no
  `countable-cofinal-below`; the closed-ray family has **no book reference** (book Examples 49–50 cover only the
  right order topology).
- S1: the deleted Dieudonné plank is on ω₁, the Dieudonné plank on ℝ: check the two pages do not relate them wrongly.
  `dieudonne-plank` carries no explicit `nonempty` condition (the product gives it).
- S2: #67/#69 share a row, and #70 has the same row as content's `baire-space`: no comparison claims.
- S6: book #83 is a family; the staged row covers S = ℚ.
- S8: the post office space is the plane (book #139); π-Base's name says "real line": no claim that the versions are
  homeomorphic.
- S9: the wheel with detached spokes uses a concrete enumeration; its page does not state density (not formalised).
- References not added because the source is not in `data/sources/index.yaml`: Gillman–Jerison 6Q (Katětov's
  subspace), Math.SE threads (S3), Engelking 4.3.24 (S16, citation unchecked), Bing for the √3 construction (S14,
  unverified). Leave them out; do not add unchecked references.
- S14: the Golomb space's book item 8 is garbled in the OCR; if a statement on the page rests on it, check the page
  image.
- Candidate general theorem pages the parcels suggested (optional; add only those that cost little and that a page
  already uses): almost discrete spaces are paracompact (S16); Fort spaces are Fréchet–Urysohn, the fortissimo space
  on an uncountable set is not weakly locally compact (S1); `SubmetrizableSpace.of_continuous_injective` (S6); a
  continuous open image of a nonempty Baire space is of second category (S7); continuous maps to Urysohn spaces
  identify points whose neighbourhoods have meeting closures (S7); the collapse lemmas for T₁, normal, perfectly
  normal, paracompact (S8); `scatteredSpace_of_continuous_of_finite_preimage`, `WithOrigins.seqCompactSpace` (S4);
  the localized Baire lemma (S5); the closed-projection-along-a-compact-set lemma (S9).

## S12 (compact squares)

Rows: `strong-parallel-line` (book #96, S000094), `concentric-circles` (#97, S000095), `alexandroff-square` (#101,
S000099). That makes **57 new rows: 126 + 57 = 183** (not the brief's 185: the minimal Hausdorff topology is an
existing row and the wheel without its hub is deferred), on 56 new pages (the closed-ray family's two members share
one), and 12 families.

- Lean: `Wip/{StrongParallelLine,ConcentricCircles,AlexandroffSquare}.lean` → `Spaces/`; none imports another Wip
  module. `StrongParallelLine.lean` adds lemmas in namespace `DoubleArrow` (they may move into
  `Spaces/DoubleArrow.lean`); `ConcentricCircles.lean` holds a general `AlexandroffDuplicate Y` (keep it in the file,
  or split it to `Theorems/AlexandroffDuplicate.lean`: then update the `lean:` fields of the two concentric-circles
  results that name `AlexandroffDuplicate.*`).
- Pin: `alexandroff-square` / completely-normal: the book's charts conflict with each other (#101); we say false, as
  π-Base does.
- No staged theory; only content theorems are cited.
- The Alexandroff square's definition section explains in prose why the generating sets give the book's
  neighbourhoods; no Lean result backs that equivalence. The content check should look at that paragraph.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
