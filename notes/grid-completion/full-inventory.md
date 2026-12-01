# Full book-property and source-space inventory

Historical execution ledger. The [unified completion plan](../../plans/unified-completion.md)
now owns priorities and worker assignments. Earlier counts and per-session execution
instructions below belong to their checkpoints; requirements and proof evidence remain useful.

Status: active, 2026-11-30. Supersedes the first-pass scope of `plan.md`.

## Completion target

Account for all 61 book chart columns on every existing space and every space
represented in the pinned π-Base and second-edition Steen–Seebach layers.
Five bundled separation columns may be conjunctions of canonical properties.
Include countability and the other three cardinality predicates, without requiring
a general cardinal-invariants framework. Additional π-Base properties are excluded.
The owner reaffirmed this boundary on 2026-12-01: finish analysing the book
properties before selecting a later subset of π-Base-only properties.
Family and homeomorphism identifications require explicit coverage accounting;
generic book constructions must be accounted for rather than silently omitted.

Every settled entry requires Lean verification. After reasonable effort an
unresolved entry is recorded as an open problem and work proceeds, as the owner
explicitly instructed for this goal. Records must distinguish a mathematical
question from a known result whose formalisation remains incomplete; they must
never imply novelty or present an unproved assertion as verified.

Completion requires a source-column mapping, source-space coverage accounting,
complete rows (including documented unresolved entries), exposition and source
provenance, generated checks, clean Lean build and lint, Python checks, strict
site build, publication and successful CI. Existing studies must remain valid.

## Starting point and work order

The starting checkout is clean at f1c3f1c. The roadmap records 183 rows and
44 main properties, confirmed by fresh `content check` (8,047 Lean cells and
five documented open cells). `remaining --all --format json` confirms 57 source
records not yet covered and one staged space. No added property is promoted to main
before its existing-row coverage is ready.

1. Formalise missing definitions and common implications, with staged records.
   Initial parcels: metacompactness/countable metacompactness; cardinal predicates.
2. Audit the remaining seven topological columns against source definitions,
   particularly fully normal/fully T4 terminology and empty-space conventions.
3. Settle expanded columns on existing rows, integrating complete property groups.
4. Import remaining source spaces with the expanded vocabulary; reassess family
   instances whenever new properties distinguish formerly identical rows.
5. Audit every source column and source space against the published grid.

## Auditable inventories

`book-column-coverage.csv` accounts for each of the 61 chart columns in source
order. All have canonical definitions, using 57 distinct properties and their
conjunctions. All 57 are now main. The current 216 spaces have 12,305 Lean-verified cells
and seven documented open cells across these properties.
Expressions include `book_bundles` from canonical records; in particular
semiregularity and extremal disconnectedness require T2 when interpreting the
book. This inventory records definition coverage, not completed proof coverage
on all source spaces.

`source-space-worklist.csv` is the initial snapshot of `remaining --all --format
json`, including existing, staged and missing source records. Counts in its last
two columns refer only to the old 44-property vocabulary and must not be read as
completion of the expanded goal. Generic book examples remain visible for review.

## Representative-size audit

The expanded vocabulary distinguishes previously adequate representatives.
`nested-interval` currently uses `WithUpper Natᵒᵈ × WithTopology Bool top`;
the book's interval presentation instead has continuum-sized indiscrete blocks.
Its existing equivalence result concerns the continuum-block version. Preserve
the existing countable space and add an explicit continuum-block row (or family
members), with the book cross-id on the latter. Do not assert that the Bool model
covers the book's cardinality columns. Audit other parameterised representatives,
especially `right-order-bounded-real`, before promoting cardinality properties.
The indiscrete-pair family member also carries source ids S000193 and S000194;
its new countability fact is witness-only and those source cardinalities require
separate members. The odd-even/deleted-integer presentations likewise differ
in cardinality.

## Integrated theory progress

The three new cardinality predicates and four basic implications are now canonical
secondary properties/theorems in `Theorems/ChartCardinality.lean`; independent
mathematical review found no discrepancy. `content check` passes with 44 main,
25 secondary properties and 633 theorems. Promotion remains pending all-space
coverage. Five elementary countability records are integrated; the family member's
countability is witness-only. Further countability values and covering theory remain staged. Arc connectedness,
local arc connectedness, biconnectedness and dispersion points are now integrated
as secondary properties with six implications; independent mathematical reviews
passed. Arc-connected and locally arc-connected values each derive on 109 of the
183 existing rows. Full-space coverage still remains before promotion.

## Source splits integrated

The indiscrete family now has explicit Bool, Fin 3, natural-number and real-number
witnesses, with S000004, S000190, S000193 and S000194 respectively. All three new
rows derive the full original 44-property vocabulary and cardinality predicates.
There are 186 rows. Independent source/prose review passed. Countability obstructs
arc connectedness for the three countable nontrivial witnesses, via the newly
integrated convex-arcs and countability theory. The real line and unit interval
also have direct verified arc-connectedness facts.

## Further coverage

Sigma-locally finite bases are integrated with second-countable/discrete sufficient
conditions, first-countable necessity, subspace inheritance and invariance. Existing
content derives 143/186 values. Five further countability values bring that column
to 183/186 (the three unresolved representatives await their source splits).
Arc connectedness is settled on 132/186 and local arc connectedness on 110/186.
These counts are computed from `space_row`, not source predictions. Independent
review and the generated Lean content build pass; all 22 content tests pass.

## Complete definition vocabulary

All 61 chart columns now have canonical definitions or explicit expressions.
Metacompactness, countable metacompactness, fully T4 and full normality are integrated
as secondary properties, with twelve implications. Independent review passed.
`expanded-property-coverage.csv` records the derived Lean-status values of all 13
added/promoted predicates on all current rows; unresolved is not an open-problem
classification. It is a worklist requiring proof attempts and source research.
The initial coverage is 150/186 metacompact, 138/186 countably metacompact,
169/186 fully T4 and 175/186 fully normal. Full-grid promotion is still pending.

## Right-order source representatives

The right-order family now has separate real-unit-interval, rational-unit-interval
and omega+1+omega* witnesses for S000159, S000151 and S000167. The original omega+1
witness retains S000160. All three added rows have complete original 44-property
coverage and four cardinal predicates. Both existing right-order witnesses now
have explicit countability values, distinguished from their family hypotheses.
Independent source/prose review and generated Lean checks passed. There are 189 rows.

## Countability promotion audit

Every current row now has a Lean countability value (190/190), but promotion
exposed source-accounting issues: odd-even still carries uncountable S000006
(deleted integer topology), requiring a separate continuum-block row. The book's
generic indiscrete example 4 marks countability inapplicable, which comparison
currently treats as false; its countable members need an explicit explanation
of the parameter-dependent source mark. Countability remains secondary until
these source issues are resolved, rather than pinning an incorrect source identity.
Cardinality bounds are integrated, and the nested-interval continuum source
representative is now a separate row; its countable model remains available.

## Countability promoted

The deleted-integer space is now separately represented by discrete naturals times
indiscrete reals, with a proved homeomorphism to the integer-block presentation.
Book 7/S000006 moved from odd-even; book 6/S000005 remain on the countable model.
The generic indiscrete source mark is explained in three pinned differences.
Countability is now main: all 191 rows have verified values. Content validation
and generated Lean checks pass with 45 main properties, 8,590 Lean cells and the
five pre-existing open cells. This supersedes the promotion blocker above.

## Discrete source splits and metric bases

The discrete power set of the reals now represents S000219, and the actual subspace
of successors of nonzero countable limit ordinals represents book 44. The latter
has cardinality aleph-one in ZFC, with verified CH/not-CH cases for equality with
and strict inequality below the continuum. Those source IDs no longer attach to
the discrete real line. The grid has 193 spaces. Metrizable spaces now have a
verified sigma-locally finite basis theorem; that column derives on 154/193 rows.
All these parcels received independent mathematical review.

The published countability checkpoint is 4e0b4a8: all 639 tests, clean Lean build,
lint, generators, content validation and strict site build passed locally. Pages
and Checks CI both passed.

## Real-sized representatives

Thirty independently reviewed cardinality records now establish continuum
cardinality for real lines, planes, intervals and finite point adjunctions.
Together with existing implications they settle 75 previously missing cells:
30 continuum equalities, 30 failures of strict inequality below the continuum,
and 15 upper bounds by two to the continuum. Generated Lean and content checks
pass. Family-member facts refer to the specified witnesses. The fortissimo
record remains staged until its real, aleph-one and aleph-two source
representatives are separated.

## Particular-point covering properties

Infinite particular-point spaces are now recorded as not countably metacompact.
A point-finite refinement has only finitely many nonempty members because all
contain the particular point, which would force countable compactness. The
ordinary points have no accumulation point, contradicting that consequence.
The weaker failure of metacompactness is derived rather than stored separately.
Independent review, generated Lean, content validation and all 22 content tests
pass.

## Wheel integrated

Book 132 / S000129 is represented by the actual generated punctured-disc topology.
The closed graph in the Euclidean plane times the radial metric plane gives
complete metrizability; radial paths and rim collars give path connectedness and
local path connectedness. An interior circle is closed discrete of continuum
cardinality, and such circles obstruct compact neighbourhoods at the rim.
Independent review passed, including the expanded continuity and collar arguments.
The grid now has 194 spaces; the wheel settles all 45 current main properties.
Its additional book columns remain part of the active goal.

## Wheel publication checkpoint

The 194-space checkpoint passes all 639 Python tests (226.11 seconds while
parallel proof workers were active), a clean own-library Lean build, Lean lint,
both generator checks, content validation and the strict 1,197-page site build.
The final pass removed two unused topology assumptions from cardinality transfer
lemmas and extended the site facts-scope test to cover independent secondary
facts. Further reviewed parcels remain staged for the next integration.

## Basis and countable-cover theory integrated

The countable chain condition or countable compactness makes a sigma-locally
finite base countable. The two independently reviewed implications settle 35
previously missing basis cells. Countable T₁ spaces are metacompact, by finite
deletion from a cover chosen along an injection into the naturals; this settles
16 further covering cells. The integrated total is 51 new cells, with generated
Lean, content validation and all 22 content tests passing.

## Upper-order, chain and long-space results integrated

A point-finite open cover in a linear upper topology has a finite subcover:
fix a point p; for each x a cover member containing min(x,p) contains both.
The resulting countable-metacompactness obstruction settles four cells on the
real and reversed-natural right-order examples. Separately, hereditarily
connected fully T₄ spaces are compact by the exact point-star definition,
settling five more fully T₄ cells. Six long spaces now have proved continuum
cardinality, settling 18 cardinality cells. Independent review, generated Lean,
content validation and all 22 content tests pass. These 27 additional cells
bring this integration round to 78 newly settled cells on the existing rows.

## Fortissimo representatives separated

The real fortissimo witness retains S000022 and book 25; new aleph-one and
aleph-two witnesses cover S000155 and S000157. Their carriers have the exact
source cardinalities, and all 45 main properties inherit from the family.
The real witness now has its continuum-cardinality fact. Aleph-one comparisons
have verified CH/not-CH cases; the aleph-two comparisons have exact iff results
and remain unfilled secondary cells rather than unsupported independence claims.
Both new upper bounds by two to the continuum are verified. There are 196 rows.
Independent source/prose review, generated Lean, content and 22 content tests pass.

## Countably compact full normality and powers

The independently reviewed point-star argument proves countably compact fully
T₄ spaces compact without separation assumptions. It settles eight fully T₄
and eight fully normal values. Countable-power cardinal arithmetic, together
with the double-arrow cardinality, settles eight continuum equalities and
eight failures of strict inequality below the continuum. The integrated 32
cells pass generated Lean, content validation and all 22 content tests.
The published d31b9e2 checkpoint has now passed both Checks and Pages CI.

## Arc obstructions and the wheel

The wheel now has direct arc-connected and locally arc-connected proofs, replacing
the weaker direct path-connected records. It is not biconnected; absence of a
dispersion point derives from that fact. The local proof retains the collar-basis
argument and omits constant radial segments when an endpoint lies on the rim.
The general theorem that locally arc-connected spaces smaller than continuum are
discrete settles many finite and countable examples. Together these additions
settle 34 cells. Independent review, generated Lean, content validation and all
22 content tests pass; six family witness expectations now include the new local
arc obstruction.

## Mysior plane integrated

The actual displaced-spoke topology of S000215 now has a canonical row, bringing
the grid to 197 spaces. A shared closure-on-axis lemma proves nonnormality from
the rational/irrational partition and failure of countable paracompactness from
decreasing rational tails. Independent review checked the source topology,
core properties and both obstruction arguments. All 45 main properties are
settled, and generated Lean, content validation and all 22 content tests pass.
The sigma-locally finite basis column remains under active work; this row's main
coverage is not a claim that the full 61-column target has been completed.

## Full-normality columns promoted

Both fully T₄ and fully normal are now main properties, with all 197 rows
Lean-settled. Fully T₄ has 106 true and 91 false values; fully normal has
75 true and 122 false. This raises the grid to 47 main columns. Independent
review covered the closed-subspace/retract/sum transfers and the final direct
obstructions; the source audit found one book-chart error, Sierpiński/fully T₄.
That difference is pinned and the source README records the erratum while the
imported chart retains its printed mark. Generated Lean, content validation
and all 22 content tests pass. The audit is recorded in
`notes/grid-completion/full-normality-audit.md`.

## Retracts, regular bases and divisor covering obstruction

Continuous retracts inherit both metacompactness and countable metacompactness;
product-factor transfers settle six further cells. The divisor topology fails
countable metacompactness, settling two more and replacing the weaker stored
countable-paracompactness failure. Regular spaces with sigma-locally finite
bases are countably paracompact, settling two negative basis values, including
the Mysior plane's final book column. The ten-cell integration passes generated
Lean, content validation and all 22 content tests after independent proof/prose
review. The remaining three basis values are staged for review and source audit.

## Further arc examples

Reviewed convex-subspace and product arguments, circle charts and injective
cofinite paths settle 24 further cells: eight arc values, ten local arc values
and six cardinality consequences. Nine weaker direct path/local-path records
were removed and their prose links redirected to the stronger proofs. The
heterogeneous-coordinate product argument is stated explicitly, and cofinite
endpoint choices are distinct. Generated Lean, content and all 22 content tests
pass; the indiscrete-real witness expectations include its new arc facts.

## Sigma-locally finite basis column promoted

All 197 rows now have Lean-verified values: 110 true and 87 false. Product
preservation and the regular-normal perfect-normality criterion settle the final
three gaps; a separate theorem rules out such bases on every closed tail of the
open long ray. The property is now main, bringing the grid to 48 columns.
Independent mathematical and source review passed. Four genuine printed book
errors (examples 15, 17, 35 and 99) are pinned and documented as errata; the raw
charts remain unchanged. Generated Lean, content and 22 content tests pass.
The source audit is `notes/grid-completion/sigma-basis-audit.md`.

## Three-column publication checkpoint

The 197-space, 48-main-property checkpoint passes the full 639-test Python
suite (276.61 seconds while parallel proof workers were active), a clean
own-library Lean build, Lean lint, both generator checks and the strict site
build. Canonical content remained unchanged throughout those checks. This
checkpoint includes the complete fully T₄, fully normal and sigma-locally
finite basis columns, the Mysior plane and the separate fortissimo witnesses.

## Dispersion and biconnectedness criteria

General criteria for dispersion points, extensions and biconnected spaces settle
122 additional cells: 52 biconnectedness, 62 dispersion-point, four arc and four
local-arc values. Eight direct negative biconnectedness records are now derived
and have been removed. Independent mathematical and prose review passed;
generated Lean, content validation and all 22 content tests pass. Biconnectedness
is settled on 152 of the 197 rows and dispersion points on 160.

## Lexicographic Hilbert cube

The actual lexicographic order topology on natural-number sequences in the unit
interval is integrated as π-Base S000212. Seven direct proofs settle all 48 main
properties and 73 total properties, with no source differences. Independent review
checked the exact carrier, order completeness, endpoint neighbourhood bases and
constant-path argument. Generated Lean, content validation and all 22 content
tests pass. The inventory now contains 198 rows. Both Checks and Pages CI passed
for the preceding published checkpoint `6a38aba`.

## Further dispersion criteria

Hereditary connectedness now gives exact cardinality criteria: biconnectedness
holds exactly for spaces of at most three points, and a dispersion point exists
exactly for spaces of one or two points. A biconnected product has a subsingleton
factor. Cofinite and cocountable partitions, free-ultrafilter properties and
dispersion at infinity in connected one-point compactifications are integrated.
The three-point-chain values are explicitly witness-specific. Independent review,
generated Lean, content validation and all 22 content tests pass; the snapshot
updates reflect the new witness-specific deductions.

## Dense traces and cardinal bounds

Connected Euclidean open intervals remain connected in the four rational and
irrational dense-trace extensions. Two disjoint open rays therefore rule out
biconnectedness and dispersion points in all four spaces. Seven further direct
cardinality proofs cover the two unit squares and five retopologized ordinal or
real carriers. Independent review, generated Lean, content validation and all
22 content tests pass. Ordinal family values are stated for their witnesses.

## Ellentuck and the lexicographic integer power

The Ellentuck topology (S000223) and the lexicographic integer power of length
omega-one (S000214) are integrated, bringing the inventory to 200 spaces. Both
have all 48 current main properties settled. Independent review checked their
actual source constructions and every staged proof and exposition; generated
Lean, content validation and all 22 content tests pass, with 34 unchanged source
differences. The Ellentuck row includes its Baire fusion proof and a closed
separable witness excluding normality and countable paracompactness. The checked
Plewik reference is now in the bibliography. The integer power has cardinality
2 to aleph-one; equality with the continuum awaits conditional-case handling,
not a claim of mathematical ignorance or of a fixed ZFC value.

## Two-hundred-row publication checkpoint

All 639 Python tests pass (301.57 seconds with parallel proof work active).
The clean own-library Lean build passed; explicit instance names were then added
for source-page indexing and fusion-state fields documented. The final Lean build
and lint pass, both generator checks pass, and the strict site builds 1,280 pages.
The full test suite was rerun after the source-link fixes. This checkpoint has
200 spaces, 48 main properties and 34 pinned source differences.

## Biconnectedness and dispersion-point columns promoted

Both columns are now main and Lean-settled on all 201 rows: biconnectedness
has 19 true and 182 false values; dispersion points have 13 true and 188 false
values. The distinct left-ray omega-plus-one witness now carries S000166,
while the three-point chain retains S000187. General specialization-pair,
real-injection and connected-partition criteria complete the remaining values;
multiple-origin and overlapping-interval arc results are also integrated.
Six weaker direct path/local-path records were removed and their links redirected.
Independent mathematical and prose review, generated Lean, content validation
and all 22 content tests pass. The main grid has 50 columns.

The three new source-comparison notes concern the finite indiscrete pair and
triple. The book's Example 4 treats an unspecified set of at least two points,
and its chart marks these properties inapplicable at the family level. The
finite witnesses satisfy the properties proved here. Direct inspection of the
example, chart and chart guide confirms this distinction; no book erratum is
claimed. There are 37 pinned source differences.

## Metacompactness criteria and examples

Countable closed compact covers give metacompactness; nonmeagre hyperconnected
countably metacompact spaces are countably compact. A countable closed-refinement
construction proves countable metacompactness whenever closed sets are G-delta,
including the closed-discrete remainder criteria. The rational-sequence and
strong-ultrafilter spaces, pointed rational extension, rational extension plane,
Niemytzki plane and half-disc plane follow. A closed countably compact noncompact
tail rules out metacompactness of the open long ray. The three parcels settle
19 additional cells. Independent review, generated Lean, content validation and
all 22 content tests pass.

## Connectedness bounds and exact cardinality transfers

Connected spaces smaller than continuum have only constant continuous real-valued
functions. Together with finite-sum, finite-product and one-point-construction
cardinality rules, this settles 71 additional cells. Fifteen now-derived direct
continuum-cardinality records were removed and their links redirected to the
applicable general results. Independent mathematical and prose review, generated
Lean, content validation and all 22 content tests pass.

## Exact ordinal representatives and CH cases

The real-carrier Dieudonné plank remains an additional example; the new
aleph-one product now carries its exact source identifier S000191. The deleted
plank's link points to this ordinal representative. Eight existing ordinal or
deleted-plank representatives have exact aleph-one cardinality results and
Lean-verified CH/negated-CH comparisons with continuum; the construction rules
propagate further comparisons without stored derived values. Independent review
covered both the staged proofs and the clarified real-plank exposition. Generated
Lean, content validation and all 22 content tests pass. There are 202 rows.

Both Checks and Pages CI passed for the published 200-row checkpoint `f04505d`.

## Cardinal-arithmetic cases

Three explicit comparison assumptions now cover equality of 2 to aleph-one with
continuum, equality of continuum with aleph-two, and continuum strictly above
aleph-two. They settle the remaining equality case for the lexicographic ordinal
integer power and both comparisons for the aleph-two Fortissimo witness. Each
positive and negative assumption has checked relative-consistency provenance;
no joint consistency assertion is needed for these single-assumption cases.

Independent review checked the author-hosted Friedman–Honzik preprint's abstract,
which states Easton's realization theorem, and its application to the specified
finite initial continuum-function assignments. CH supplies the negative cases.
The formal consequences and incompatibilities with CH are ordinary Lean theorems
with hypotheses, not added Lean axioms. Generated Lean, content validation and
all 22 content tests pass. The bibliography now includes the checked preprint.

## Further covering arguments

A decreasing-closed-set criterion and Baire arguments rule out countable
metacompactness for the pointed irrational extension and everywhere doubled line.
Arbitrary-origin lines are countably metacompact, and the interlocking interval
topology has a fixed point-finite refinement. These settle eight further cells.
Independent mathematical and prose review, generated Lean, content validation
and all 22 content tests pass.

## Arc joining and modified planes

First-intersection shortening proves transitivity of arc joining in Hausdorff
spaces, and connected locally arc connected Hausdorff spaces are arc connected.
The comb and closed broom are arc connected; five modified plane topologies are
locally arc connected. Seven redundant path-connectedness records were removed
and incoming links redirected to the stronger results. Independent review,
generated Lean, content validation and all 22 content tests pass.

## Further exact cardinalities

Fifteen spaces with real coordinates have continuum cardinality. Four more
ordinal constructions have size aleph-one, with both continuum comparisons
checked under CH and its negation. The bouquet and nested rectangles have
continuum cardinality. The Franklin–Rajagopalan space has size equal to the
tower number, and its countable power has continuum cardinality in ZFC.
Independent review, generated Lean, content validation and all 22 content tests
pass; family-witness expectations now include the real-indexed origins example.

## Fifty-column checkpoint

The 202-space, 50-main-property checkpoint passes a clean build of the library,
final environment lint, both generator checks, content validation, all 639 Python
tests (345.87 seconds), and the strict 1,353-page site build. The finishing pass
removed six unused topology assumptions from cardinality-only lemmas, added
thousands separators to grid totals, and removed a repeated bibliography year.
The first full test run found only those two presentation issues; the complete
rerun passes. Independent review covers the finishing edits.

The next cardinality promotion needs exhaustive conditional derivations to be
reported by the grid, and a distinct representative for the line with
2-to-continuum many origins specified by the pinned source. These are being
prepared without duplicating derived values. Additional arc and covering parcels
have passed independent review and await serial integration.

## Ordered spaces, final topologies and local arcs

Arc proofs now cover long orders, the sphere and projective plane, tangent-disc
topologies, radial topologies, the Hawaiian earring and the countable bouquet.
Countable path images obstruct both forms of arc connectedness for the ordinal
ray topologies. Injective paths distinguish two different doubled real lines.
General results handle final topologies defined by locally injective maps,
products with indiscrete spaces and local arc connectedness of sums.
Ten redundant path-connectedness records were removed and links redirected.
Independent review, generated Lean, content validation and all 22 content tests
pass. The family tests reflect the new witness-specific arc proofs.

## Further covering properties of planks and extensions

Deleted products of spaces with one possible nonisolated point have explicit
point-finite refinements. Closed copies of the countable ordinals obstruct
metacompactness in the deleted Tychonoff and Alexandroff planks. Open-part
criteria prove countable metacompactness of the deleted Tychonoff plank and
metacompactness after adjoining a cocountable point to the real line. The
countable-complement extension fails countable metacompactness by a Baire
argument. Independent review, generated Lean, content validation and all
22 content tests pass.

## Opening a subset

Making one subset open preserves metacompactness whenever every original
subspace is metacompact. The metric and regular hereditarily Lindelöf cases
settle both indiscrete real extensions and the strong parallel line.
Independent review, generated Lean, content validation and all 22 content
tests pass.

Both Checks and Pages CI passed for checkpoint `e7c4227`.

## Arc columns complete on the current spaces

Arc connectedness and local arc connectedness are now main properties.
All 404 cells on the 202 current spaces are Lean-verified: global arcs hold
on 47 spaces and fail on 155; local arcs hold on 54 and fail on 148. The
remaining proofs cover specializing endpoints, compact-complement
neighbourhoods, the simplified Arens square, Alexandroff square, lexicographic
cone and both extended sine curves. Six redundant path-connectedness records
were removed. The grid now has 52 main and 26 secondary properties.

The three new source differences comprise two indiscrete-family scope marks
and the telophase error: the book calls the doubled-endpoint interval arc
connected, but an injective path between the endpoints would repeat an ordinary
point by the intermediate value theorem. The printed marks and text were
checked visually; the source README records this erratum and imported data
remain unchanged. There are 40 pinned differences.

Independent review, generated Lean, content validation, all 22 content tests
and the strict 1,391-page site build pass.

## Further covering results

Countable closed refinements with countable or closed discrete remainders now
provide point-finite refinements for the deleted-radius and deleted-diameter
planes. The Alexandroff plank is countably metacompact: its closed bottom edge
is countably compact, and its open complement is Hausdorff and sigma-compact.
Mysior's space is metacompact by a point-finite family of wedge neighbourhoods.
The Ellentuck topology is not metacompact, since its closed separable supersets
subspace contains a closed discrete subset of continuum cardinality.

All six modules and seven records passed independent mathematical and prose
review, generated Lean checking, content validation and 82 content tests.
The cardinality transfer lemmas also now allow factors in different universes;
the generalisation passed independent review, the full build and lint.

## Remaining cardinality proofs

The ultrafilter cardinality computations, punctured fan computation and
tower-cardinality cases are integrated. The additional axiom records
$\mathfrak t=\mathfrak c$ and its negation, with checked relative-consistency
references. Cardinality transfers now work between different Lean universes.

The line with $2^{\mathfrak c}$ origins is a separate member of the origins
family. It carries the pinned π-Base S000085 identification; the existing
line with $\mathfrak c$ origins remains as an additional example. There are
now 203 spaces. The three remaining cardinality properties stay secondary
until derived conditional cases can be published and checked throughout
constructed spaces. This avoids storing consequences as extra value records.

Independent mathematical and prose review, the generated Lean checks,
content validation and 82 content tests pass for these parcels.

## Metacompactness settled on the current spaces

A topology refinement on an open metacompact part preserves metacompactness
when every subspace of the original topology is metacompact and neighbourhoods
outside that part are unchanged. Applying this to the Michael line times the
Baire space settles the last metacompactness cell on the 203 current spaces.
Katětov's subspace is countably metacompact by the closed discrete subset with
countable complement criterion. The remaining countable-metacompactness cells
are the Ellentuck topology, radial plane and Sorgenfrey plane.

The three modules and three records passed independent mathematical and prose
review, the integrated Lean build, content validation and 82 content tests.

## Countable extent criteria

Closed subspaces inherit countable extent, and an uncountable closed discrete
subspace obstructs it. These results settle the negative cases for the
uncountable particular-point family and the Ellentuck topology. A countable
cover by countably compact subsets gives countable extent, without separation
assumptions or closedness of the covering subsets; this will be applied to
the remaining positive cases.

Independent review, the integrated Lean build, content validation and all
104 content and content-data tests pass. The family inventory test now
includes the power-set origins member and its witness-specific derivations.
A stale deleted-radius proof link now points to its hereditary Lindelöf proof.
The strict site build passes with 1,414 pages.

## Two product extent obstructions

The constant sequences in the Baire space of weight continuum form an
uncountable closed discrete subspace. The same obstruction occurs in the
product of the rationals and discrete reals, by fixing the rational coordinate.
Both negative countable-extent values are integrated after independent review,
a warning-free Lean build, content validation and 104 content tests.

## Cardinality columns promoted

The three remaining cardinality predicates are now main properties. The grid
has 203 spaces and 55 main properties: 11,165 cells, including 55 independent
cells with both branches Lean-verified and the same five recorded open cells.
All three cardinality columns are settled throughout the current spaces.
The 27 new source differences explain the book's varying-cardinality families
versus the particular spaces considered here; there are 67 pinned differences.

Conditional consequences remain derived. The engine discovers complementary
consistent axiom branches, retains their proof trees, generates Lean checks
for them and publishes their assumptions and derivations. Private polymorphic
rule helpers avoid replaying instance search at concrete types. Unverified side
conditions are excluded from publishing. Three redundant cardinality records
were removed after checking that their consequences are still derived.

Independent review and compiled synthetic cases cover nested constructions,
axiom contraposition, family witnesses and universe compatibility. A 40-rule
Lean stress sample and the integrated warning-free build passed. All 220
selected content, source-data, generator and site tests passed. The full-suite
and clean-build checkpoint remains to be run before publishing these changes.

## Countable extent and metacompactness promoted

Countable extent is now settled on all 203 current spaces: 172 positive and
31 negative values. Metacompactness is likewise complete, with 155 positive
and 48 negative values. Both columns are main, giving 57 main properties and
21 secondary properties. Comparison against the pinned book and π-Base layers
found no additional disagreements; the 67 source differences remain current.

Positive extent proofs use countably compact tails, ordinal parts and Lindelöf
remainders; the sum theorem covers the initial Franklin–Rajagopalan space
plus a countable discrete summand. The final obstructions are the uncountable
closed discrete edges of the deleted Dieudonné and Thomas planks and a binary
Engel-series subgraph in the Michael product. The latter two record the stronger
continuum-sized closed discrete subset fact, leaving extent as a consequence.

All five modules and ten records passed independent mathematical and prose
review, the integrated warning-free Lean build, content validation and 119
content, source-data and conditional-case tests.

## Chart-scope audit

A direct comparison against the imported chart definitions confirms exactly
61 column identifiers, with no missing or extra inventory rows. Their expressions
use 57 canonical properties. Countable extent is defined in the book but is not
a chart column, so it remains secondary: its new proofs and general criteria
are retained as auxiliary knowledge. This corrects its provisional promotion
above without expanding the requested grid vocabulary. At that checkpoint the grid had
56 main and 22 secondary properties; the countable-metacompactness integration
below brings all 57 chart properties into the main grid.

## Sorgenfrey plane and checkpoint verification

The Sorgenfrey plane is countably metacompact. Its closed sets are countable
intersections of open sets. Each open set is the union of its interiors in
the two mixed product topologies and countably many closed remainder pieces;
the mixed interiors are F-sigma by the second-countable product lemma. The general
closed-G-delta product lemma and the specialized plane proof are formalized.
The exposition and the Heath–Michael reference were independently checked.

The clean library build completed 19,093 jobs, and environment lint passed.
Generated conditional-rule wrappers retain uniform binders; a local
`unusedArguments` exemption covers topology instances unused in cardinality
proofs. Both generators, content validation and the strict 1,426-page site
build passed. Site tests now account for the promoted cardinality group and
check visible source-comparison prose without rejecting declaration filenames.
The final full Python suite passed all 654 tests in 184.93 seconds.

## All book chart properties on the current spaces

Countable metacompactness is now main, completing the 57 canonical properties
used by the book's 61 columns. Across 208 spaces it has 193 positive and 14
negative Lean-verified values, and one documented open value for Ellentuck.
The radial-plane obstruction uses a Euclidean-dense sequence with no three
collinear points: its tails are radially closed, and two applications of the
Baire theorem to countable closed covers exclude countable metacompactness.

The Ellentuck space and van Douwen's Ω embed as closed subspaces of each other.
The equivalence of their countable metacompactness is proved in Lean. Daniels
records the question of van Douwen and Scott, and van Mill lists it as open in
1994; targeted searches found no later resolution. The problem record states
that bounded literature-search outcome without claiming novelty or a current
literature consensus. The pointed rational extension is positive, contrary to
the book's printed chart entry: its closed discrete irrationals and countable
complement make every open subset F-sigma. The source layer retains its mark;
the erratum and 68th pinned difference explain it.

Five source spaces were integrated: the continuum cube (book 105 / S000103),
its products with ω₁ (book 106 / S000104) and the long ray (S000173), Gustin's
sequence space (book 125 / S000122), and the cofinite right-ray topology on
ω₁+1 (S000211). Their constructions, proofs and prose were independently checked.
The cube's separability uses finite interpolation in the separable continuous-map
space; its products contain closed copies of the nonnormal ordinal product.

The remaining-work report now includes derived conditional independence, matching
the grid and preserving the weakest branch's verification status. CI exposed an
unnecessary HTML dependency through the site package initializer in the standalone
Lean generator. Lazy public exports remove that dependency; a subprocess regression
and the actual isolated `uv run` commands check it.

The integrated checkpoint passed a clean 19,111-job Lean build, environment
lint, both isolated generators, content validation, all 658 Python tests
(250.65 seconds while the clean build also ran), and the strict 1,445-page site
build. All six open grid cells are explained by recorded problems.

## Five further source spaces

The continuum power of the discrete naturals, Duncan's space, both Roy lattice
spaces and the finite-support countable power of the closed ordinal interval
are integrated, after independent checks of the constructions, proofs and prose.
The naturals power uses finite interpolation for separability and a finite-support
kernel argument for failure of countable metacompactness. Its source comparison
adds three pinned differences, bringing the total to 71. Two concern the book's
variable index cardinality; the countable-chain-condition difference is a source
error, independent of that choice.

Roy's lattice uses the positive-level convention in the book. Source notes record
both a false neighbourhood claim in the book and malformed indexing in the pinned
π-Base description; imported source records remain unchanged. Duncan's graph
model has the same neighbourhoods as the displayed source metric. Its remaining
zero-dimensionality question is recorded with the book's problem reference and a
dated, bounded literature search. The finite-support ordinal power has cardinality
aleph one, with both continuum comparisons verified under CH and its negation.

At 213 spaces the grid has 12,141 cells: 5,964 true, 6,111 false, 59 independent,
and seven open. All settled cells are Lean-verified; each open cell has a problem
record. The 57 canonical main properties still express exactly the 61 book columns.

`source-space-coverage.csv` is the current 57-property accounting snapshot,
including pending sources. It separates canonical, staged and missing records.
There are 29 concrete π-Base spaces still to integrate
and 11 generic book constructions or collections still to account for. A staged row is not a
published result, and generic constructions are not silently treated as covered.
The earlier `source-space-worklist.csv` remains the historical 44-property snapshot.

The checkpoint passed a clean 19,135-job Lean build with warnings treated as
errors, environment lint, both isolated generators, content validation, all
658 Python tests (256.80 seconds alongside the clean build), and a strict
1,465-page site build.

## Three more spaces integrated locally

The supercontinuum power of the naturals, Hart's modified cocountable topology,
and Gao's space have passed independent checks and are integrated. General
Baire and countable-chain-condition theorems cover every power of the discrete
naturals. The larger power has cardinality two to two to continuum and adds one
pinned book comparison, bringing the total to 72. Hart's topology follows the
continuum-sized pinned representative; its bibliography distinguishes the
aleph-one-sized original construction. Gao's proofs include the exact compact-set
criterion and noncontractibility, without adding a new grid property.

The local grid has 216 spaces and 771 theorems: 12,312 main cells, of which
6,015 are true, 6,231 false, 59 independent, and seven explained open.
The integrated checkpoint passed a clean 19,147-job Lean build, environment
lint, both isolated generators, content validation and a strict 1,476-page site
build. All 658 Python tests passed in 263.29 seconds on a fixed snapshot. A test
was narrowed to source-specific comparison wording after it rejected the word
“disagrees” in a mathematical proof. Snapshot verification avoided interference
from concurrent work in the checkout.

The source audit also found that book Example 33 includes the concrete subspace
of the plane whose points have at least one irrational coordinate. It is being
formalised. The separate `book-construction-coverage.md` audit records all eleven blank-chart
construction and collection headings. Collection headings in Examples 32 and 33
must be accounted for item by item; adding one member must not silently mark the whole collection
complete.

## Five further spaces and bounded metrics integrated locally

Weak Hilbert space, Helly space, Cohen’s modified plank and both concrete
members of book Example 33 have passed independent mathematical and prose
review and are integrated. The hyperbolic region includes the nonclosed
projection example. The irrational-coordinate plane includes its local arc
connectedness and its failure of local compactness and σ-compactness.
Helly’s compactness proof uses finite coordinate conditions; a separate source
erratum records the invalid uniform-distance argument in the pinned π-Base
proof without changing its correct compactness assertion.

Two general theorems construct the fractional and truncated bounded metrics,
with their exact distance formulae and unchanged topologies. They introduce
no duplicate space or property. Further metric constructions in book Example
134 remain in progress.

The local grid now has 221 spaces and 773 theorems: 12,597 main cells, of which
6,169 are true, 6,360 false, 61 independent, and seven explained open.
Source differences remain at 72. There are 26 concrete π-Base spaces and ten
blank-chart book construction headings left in the source report. The
construction audit distinguishes the already covered operators from genuinely
unfinished work; this count alone is not the completion criterion.

The integrated checkpoint passed a clean 19,167-job Lean build with warnings
treated as errors, environment lint, both isolated generator checks, content
validation, all 658 Python tests (228.31 seconds), and a strict 1,493-page site
build. Integration fixed a missing documentation string and added plain-text
rendering for the script ell symbol used in the Hilbert-space name. The previous
216-space checkpoint passed both the Checks and Pages workflows.

## Erdős space and Tychonoff’s corkscrew integrated locally

Both spaces passed independent review of their exact constructions, proofs and
prose. Erdős space uses the norm topology on rational-coordinate square-summable
sequences. Its non-zero-dimensionality proof constructs a boundary point using
minimal dyadic coordinate increments. A separate rational-coordinate diagonal
shows that no countable family of compact subsets covers it.

The corkscrew uses the two-ended quotient of integer-indexed deleted planks,
with alternating edge identifications. Each plank remains closed and embedded.
This proves four negative values contrary to the book’s chart: countable
compactness, sequential compactness, weak countable compactness and countable
paracompactness. Independent inspection confirmed all four printed positive
marks. The imported chart is preserved; four pins and a source erratum record
the discrepancy, bringing the total to 76.

Two further metric theorems identify the exact Fréchet weighted sum with the
countable product topology and the book’s compressed real metric with the usual
real topology. The latter metric is incomplete, as its isometric image is the
open interval, while its topology is completely metrizable. No new property or
duplicate space is introduced for these metric presentations.

The local grid has 223 spaces and 775 theorems: 12,711 main cells, with 6,211 true,
6,430 false, 63 independent and seven explained open. These additions are under
integration checks; the last fully verified and pushed checkpoint has 221 spaces.

## Deleted corkscrew and the last two metric constructions

The deleted Tychonoff corkscrew is integrated after independent review, with no
new source discrepancies. Its total separation follows from compact
neighbourhoods of ordinary points, while complete regularity fails by extending
a hypothetical separating function across the deleted end. A countable closed
cover theorem supplies countable metacompactness.

The exact Cauchy-sequence quotient in book Example 137 is now identified
isometrically with the completion, including its representative-distance formula
and dense constant-sequence embedding. Example 138's full nonempty bounded
closed-set hyperspace has its exact Hausdorff metric; compactness is not assumed.
Both are generic constructions, so no input-independent row is invented.

The local checkpoint has 224 spaces and 779 theorems: 12,768 main cells,
6,225 true, 6,471 false, 65 independent and seven explained open. Source pins
remain at 76. The checkpoint passed a clean 19,195-job Lean build with
warnings treated as errors, environment lint, both isolated generators, content
validation, all 658 Python tests (276.68 seconds alongside the clean build), and
a strict 1,516-page site build. The preceding 221-space checkpoint passed both
Checks and Pages workflows.

## Three further source spaces

The Thomas and Hewitt corkscrews and the doubled discrete real line are now
integrated after independent mathematical review. Arbitrary partition
identifications and a closed-image metacompactness theorem accompany them.
Conditional-space support passed all 665 Python tests, an actual generated
CH-dependent Lean fixture, content validation and a strict site build before
this integration. The 224-space checkpoint's Checks and Pages CI both passed.

The current local content check reports 227 spaces and 783 theorems:
12,939 main cells, comprising 6,274 true, 6,591 false, 67 independent and
seven explained open. Source differences remain at 76. The incremental
19,215-job Lean build passes; the clean build and complete checkpoint checks
are still pending.

## Special Luzin set and real subsets

The special Luzin set is integrated with its CH hypothesis explicit in every
proof that needs it. Its carrier is the actual paired avoidance construction
in integer sequence space, with full sumset. Independent review strengthened
the formal cross-avoidance specification to match the stated construction.
All 57 main properties are settled under CH, without new source differences.

Book Example 32 items 1, 3, 5 and 8 now have exact homeomorphism proofs.
Three additional rows represent the reciprocal sequence with a distant closed
interval, the punctured open interval, and a closed interval with two isolated
points. The alternating reciprocal subset is identified with the existing
ordinal space below omega times two. Ambient illustrations and the remaining
closure-complement subsets remain separately tracked.

The local inventory has 231 spaces and 785 theorems: 13,167 main cells,
6,415 true, 6,678 false, 67 independent and seven explained open. The content check, clean 19,237-job Lean build with warnings treated as errors,
environment lint, all 665 Python tests (267.14 seconds alongside the clean
build), both isolated generators and strict 1,550-page site build pass. No source layer was altered; discrepancy pins remain at 76.

## Book-focused integration resumed

The owner requested integration of the remaining book spaces in the dedicated
worktree. Tangora’s connected space (Example 133) is now canonical, with all
57 main properties resolved and no new source differences. The local content
check reports 232 spaces and 13,224 cells: 6,428 true, 6,722 false, 67 independent,
and seven documented open. Checkpoint validation is tracked in
`book-space-integration.md`. The seven other missing named book spaces and the
unfinished collection members retain their full scope there.

## Bing and Michael integrated locally

The exact binary-cube refinement and finite-support closed subspace now have
complete 57-property rows. The 234-space grid has 13,338 cells, with 13,331
verified and the same seven documented open. Their finite-coordinate compatibility
lemma has a general theorem page. Two chart errors for Michael’s space are pinned:
perfect normality and the upper cardinality bound by two to the continuum.
The printed entries were checked visually and preserved. The perfect-normality
source comparison now includes the book’s T1 bundle. Details and verification
status are in `book-space-integration.md`.

## Active parcels

- The generic Luzin subset (S000148), with its persistent-cover recursion.
- Book Example 32's remaining embedded subsets and precise source accounting.
- Tangora's connected space (S000130) has been integrated and passed local checkpoint verification.
- Source coverage and generic book constructions, alongside serial integration
  and verification. Chart-property completion on current spaces does not finish
  this broader inventory.

## Example 32: finite interval sums and fourteen-set theorem

Four further spaces are integrated locally: sums of three and four real lines,
and sums of two and three closed intervals. Seven explicit homeomorphisms identify
them and the existing two-real-line space with the displayed closure–complement
subsets. The exact fourteen-set theorem is now included. Independent Lean and
prose review passed; content validation gives 238 spaces and 13,559 verified
cells out of 13,566, with the same seven open cells. Clean build, lint, 664 Python
tests, generator checks and the strict site build passed;
see `book-space-integration.md` and the updated `book-32-coverage.md`.

## Example 32: closed-ray sums

The three complements of the open words are integrated locally as two closed
rays with one interval, two intervals, or one interval and an isolated point.
Their exact identifications and the basic mixed sum's property proofs were
reviewed independently of the prose pass. A scratch generated Lean check passed.
The 241-space grid has 13,737 cells: 6,722 true, 6,941 false, 67 independent,
and seven explained open. Clean build, lint, 664 Python tests, generator checks
and strict site build passed. Four of the
fourteen embedded subsets still need their exact accounts; the itemised audit
keeps these and the additional illustrations visible.

## Example 32: closure and complement of closure

The compact closure now has its own space and complete row. The complement of
that closure is explicitly homeomorphic to the existing countable sum of real
lines; its proof lists every interval component and combines their maps. The
inventory is 242 spaces and 13,787 verified cells out of 13,794, with the same
seven explained open cells. Independent review, clean build, lint, 664 Python
tests, generator checks and the strict site build passed. The original subset and its complement are the two remaining members
of the fourteen-set collection needing integration.

## Original fourteen-set subset and complement

The final two subsets are integrated locally after independent mathematical and
prose review and a successful scratch generated Lean check. All fourteen members
of the closure–complement collection now have exact subspace definitions or
proved homeomorphisms to canonical spaces. The original set is sigma-compact,
not Baire and not locally connected; its complement is completely metrizable,
not sigma-compact and not locally connected. Both have complete chart rows.

The inventory is 244 spaces and 13,908 cells: 6,815 true, 7,019 false, 67 independent
and seven explained open. All 13,901 settled entries are Lean-verified. The 78
source-difference pins are unchanged. Validation passed: a clean 19,285-job Lean
build with warnings treated as errors, serial lint, 664 Python tests (one optional
clone check skipped), both generator checks, content validation and the strict
1,589-page site build.

## Countable real box product integrated locally

Example 109 is now in canonical content with 50 unconditional properties and
seven documented ZFC questions. Its CH paracompactness theorem is proved for
the actual box topology, through the closed eventual-equality quotient map
with Lindelof fibres. The weaker covering questions explicitly state the limits
of the literature search. This gives 245 spaces and 13,965 cells: 6,826 true,
7,058 false, 67 independent, and 14 explained open. All 13,951 settled entries
are Lean-verified; source differences remain at 78. Full checkpoint validation
is tracked in `book-space-integration.md`.

This note was written by Codex (OpenAI's AI system) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
