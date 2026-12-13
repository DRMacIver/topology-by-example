# Concrete finite T₀ catalogue

Build the 32-property table and its witnesses from the repository root with the
pinned Lean toolchain and the Mathlib cache installed.

```sh
cd lean
lake build --wfail TopologyByExample.Wip.FiniteT0Compact
lake lint -- --no-build TopologyByExample.Wip.FiniteT0Compact
lake env lean --run ../tools/export_finite_t0_catalogue.lean --profiles
```

## Indexing a site

The last command writes one JSON object per line. It reads the index without
constructing the spaces. Use the unsigned decimal `word` as the key. Each
`declaration` names a Lean definition of type `Certified word`. The `bits`
string has 32 characters. Character zero is the **least significant** bit.
The authoritative property order is [`coordinate`](../lean/TopologyByExample/Wip/FiniteT0FullCode.lean).
In Python, `int(bits[::-1], 2) == word`. Enumeration positions and point
labels may change when a construction changes.

A detail page can request a size or a full order by word. For example, from
the same directory, the following queries give the sizes of two spaces and
the order of the second.

```sh
lake env lean --run ../tools/export_finite_t0_catalogue.lean --sizes 2776642688 2776641664
lake env lean --run ../tools/export_finite_t0_catalogue.lean 2776641664
```

The first space has six points. The second has ten, with one new point
above each of the original four maxima. For a space of size `n`, labels
run from 0 to `n - 1`. The test `down[j][i] == "1"` means that `i ≤ j`,
equivalently that point `j` specialises to point `i`. The topology consists
of the upper sets. The order includes all reflexive and transitive comparisons.

The size query enumerates the points. The order query writes a quadratic
number of characters, so keep the index separate from matrix requests.
Use `--all-sizes` to enumerate every witness in one process.

## Checking witness sizes

After building the catalogue, run this from the repository root.

```sh
uv run tools/gen_finite_t0_catalogue.py --check-sizes
```

The size check compares all 2,260 Lean enumerations with the planner
and fails if any profile is missing or any witness exceeds 1,000 points.
Of these witnesses, 1,976 have fewer than 200 points. The largest has
987 points and represents word `337125376`.

The planner reads the seed orders and tracks both the number of points and
the number of maxima. For a rigid connected input with $n$ points and $m$
maxima, the semiregular completion adds a lower leaf at every point, then an
upper leaf at each of the $2n-m$ nonmaxima. It has $4n-m$ points and $2n$
maxima. Disconnected inputs may have isolated points, so the construction
first adds an upper leaf at each point. This gives $7n$ points and $4n$ maxima.

A connected order can also be made rigid by putting a zigzag path under
it. Label each peak and valley by an original point, with each valley
label below or equal to the labels of its adjacent peaks. Every original
point must occur as a label, and every original minimal point must occur on a
peak. Each path point
lies below precisely the original points above its label. Projection to
the labels retracts the enlarged order onto the original.

The valleys are the minimal points. The peaks are the nonminimal points
whose strict predecessors are all minimal. Every automorphism fixes the
unique peak with just one predecessor and consequently the entire path.
Each original point is the least original upper bound of a path point,
so it too is fixed. With $k$ peaks, the path adds $2k$ points. Adding one
leaf above each nonmaximum then gives a rigid semiregular order with
$2(n+2k)-m$ points. See [the path proof](../lean/TopologyByExample/Wip/FiniteT0FastFence.lean).

For two rigid semiregular summands, the planner also tries joining maxima
with largest principal ideals. If both ideals have at least two points, the
identified point has a strictly larger ideal than every other point. Every
automorphism therefore fixes it. If deleting the chosen point
leaves the first summand connected, an automorphism moving it into the
second summand would exhibit the first as a retract of the second. This
is impossible if the first has more points, or if its fundamental group
has torsion and the second has torsion-free fundamental group. The same
obstruction applies to integral homology because a retraction induces a
split injection on homology in each degree. This distinguishes the two
summands of sizes 25 and 131 in the 155-point example. The resulting
rigid wedge has $n_1+n_2-1$ points. See
[the wedge proof](../lean/TopologyByExample/Wip/FiniteT0FastDirectWedge.lean).

In a rigid space, choose a maximum with a largest principal ideal and
place one, two or three incomparable points immediately above it. Each
new point has more predecessors than any old point, so automorphisms
preserve the original space and fix it pointwise. The new points may be
permuted freely. A single new point preserves rigidity and destroys
semiregularity, since it is the unique maximum above the chosen point.
Two or three new points preserve the semiregularity coordinate and give
automorphism groups $S_2$ and $S_3$, respectively.

Even when the input has symmetries, three new points suffice for a
nonabelian automorphism group. Every automorphism preserves their set
and hence fixes their greatest common lower bound.
See [the proof](../lean/TopologyByExample/Wip/FiniteT0FastFan.lean).

For products with the four-point circle or six-point sphere, the order
recovers the rigid semiregular second factor. Two maximal points have the
same second coordinate precisely when they share a lower bound with a
distinct partner having the same strict upper set. Semiregularity then
recovers each second coordinate from the maxima above it. Rigidity fixes
these coordinates, leaving only swaps within two-point levels, which
commute. To obtain a nonabelian group, choose a second factor with two
noncommuting automorphisms and lift them to the product.

The product itself fails semiregularity because the two bottom points of
the first factor have the same maximal upper bounds. Adding a leaf above
each nonmaximal point makes it semiregular while preserving the free
involution and whether the automorphism group is abelian. For a first
factor of size $f$ and a second with $n$ points and $m$ maxima, the two
constructions give $fn$ and $2fn-2m$ points, respectively. See [the product proof](../lean/TopologyByExample/Wip/FiniteT0FastProductLayers.lean).

For a rigid product variant, put one lower leaf below one member of
each pair before adding the upper leaves. The new minimal points are
exactly those whose strict upper set has a least element. Every
automorphism therefore preserves the marked subset of the original
product. This rules out every swap. The lower leaves raise the size
to $3fn/2$ without changing the maxima, so the final semiregular order
has $3fn-2m$ points. See [the separation proof](../lean/TopologyByExample/Wip/FiniteT0FastSeparate.lean).

The command compares the predicted sizes with the lengths of the actual
Lean enumerations for all 2,260 words. A missing plan, a duplicate word,
a size mismatch or a model exceeding the cap fails the check.

For disjoint sums $X \\sqcup Y$, the planner also considers a connected
$X$ and a possibly disconnected $Y$, both nondiscrete. A homeomorphism
moving $X$ into $Y$ would make $X$ a retract of $Y$. To rule this out,
the planner looks for a property of $Y$ that passes to retracts and
fails on $X$. It tests whether the fundamental groups are abelian,
finite or torsion-free, whether integral homology is torsion-free, and
whether the first integral homology group vanishes. To determine whether
the Euler characteristic vanishes, it requires one summand to have Euler
characteristic zero or both to be rationally acyclic.

The planner adds cheaper sums back into the search, tracking both points
and maxima for later constructions. For example, the 167-point model for
word `1150288064` combines the 154-point model for `3297779904` with the
13-point model for `2144871616`.

## What Lean checks

In the namespace `TopologyByExample.FinitePoset`, the declaration
`Catalogue.row2776641664.correct` proves the coordinate equivalences
for the carrier of `Catalogue.row2776641664.model`. The corresponding
statements for all positions are `Catalogue.witnessAt` and
`Catalogue.agrees`. The theorems `Model.bijective_point`, `Model.card`,
`Model.entry_iff` and `Model.down_eq` link the enumeration, size and order
to that same topological space.

`Catalogue.count`, `Catalogue.unique_profile` and `Catalogue.exhaustive`
prove that all 2,260 realised profiles occur exactly once. The last proof
uses the independent upper bound. The classification in `Compact.realised_iff`
uses this catalogue for its lower bound. The JSON encoding and downstream
site rendering are outside the Lean proof.

## Reproducing the table

From the repository root, check the cylinder constructions, the witnesses with
fundamental groups of orders six and eight and the generated catalogue and classification.
Omit `--check` to regenerate them in that order.
The last command measures a cold build
of the table with unrelated dependencies cached. Choose a fresh output directory.

```sh
uv run tools/gen_finite_t0_bundle_attachment.py --check
uv run tools/gen_finite_t0_small_groups.py --check
uv run tools/gen_finite_t0_catalogue.py --check
uv run pytest tests/test_gen_finite_t0_{catalogue,compact,small_cores}.py tests/test_lean_build_profile.py
python3 tools/lean_build_profile.py --cold-table --threads 12 --output work/catalogue-profile
```

Two consecutive local runs on 13 December 2026 took 170.1 and 170.8 seconds
on macOS with 12 logical CPUs (arm64). Each rebuilt all 371 table modules with
310 other imports cached. The timer covers Lake's warning-free build of
`FiniteT0Compact`, including the upper bound, catalogue and axiom checks.
It excludes setup, lint and exporting the orders. The report in `result.json`
records the input digest and the modules rebuilt. See the
[measurement procedure](agents/lean.md#build-and-conventions) for details.

## The bundle attachment

The catalogue uses the 70-point torus bundle directly. Attach its marked
circle to a circle in the 161-point acyclic Higman space by a double mapping
cylinder. Both circle maps induce injections on fundamental groups, so the
235-point cylinder is aspherical. The generated transfer certificate checks
the order and the beat deletions down to a rigid 167-point core.

For homology we can collapse the acyclic summand to a point. This leaves
a 75-point mapping cone, including the four seam points. Checking chains
on the cone reduced the homology module's local build time from 68 to 20
seconds with imports cached.

The core realises word `1419256000`. Its 25 maxima are free of down beat
points, so adding just 142 upper leaves gives a rigid semiregular space
for `1419257024`. Together with variants obtained by adding two or three
points and taking disjoint unions, these seeds bring twelve more witnesses
under the cap. See [the profile proofs](../lean/TopologyByExample/Wip/FiniteT0FastBundleRows.lean).

## The Higman double

Use a second copy of the Higman space in place of the bundle and precompose
one attaching map with a half-turn of the circle. Both attaching maps remain
injective on fundamental groups. The resulting 326-point double mapping
cylinder is aspherical. Mayer–Vietoris shifts the reduced homology of the
circle up one degree because both ends are acyclic.

The cylinder reduces by beat deletions to 190 points. A checked automorphism
search on this core finds exactly the identity and a free involution. This
gives word `1686118528`. Adding upper leaves at all 158 nonmaxima preserves
the free involution. To get a rigid semiregular example instead, mark one
point of each orbit with a lower leaf before adding upper leaves. See
[the double and its decorations](../lean/TopologyByExample/Wip/FiniteT0FastDoubleRows.lean).

For a rigid example without semiregularity, a single new maximum suffices.
Place it above a point with largest principal ideal. Every automorphism fixes
the new maximum and its immediate predecessor. The involution moves that
predecessor, so only the identity remains. Two new maxima at the same point
allow just their transposition. See [the pinned examples](../lean/TopologyByExample/Wip/FiniteT0FastPinnedDouble.lean).
These constructions and their variants bring ten more profiles within the
cap, four of them below 200 points.

## Small candidate orders

The two small orders have checked nine-coordinate homotopy profiles.
The generator retains the original downsets and transports the marked maps
through the same linear extension. The homology certificates identify their
orders with the checked-in orders by reflexivity. Each final agreement
theorem includes a standard-axiom audit.
The catalogue uses the bundle's asphericity proof in the cone calculation
above.

```sh
uv run tools/gen_finite_t0_small_cores.py --check --homology lean/TopologyByExample/Wip/FiniteT0SmallOrders
uv run tools/gen_finite_t0_seifert_group.py --check
uv run tools/gen_finite_t0_seifert_links.py --check
uv run tools/gen_finite_t0_seifert_pairs.py --check
uv run tools/gen_finite_t0_seifert_rows.py --check
uv run tools/gen_finite_t0_small_joined.py --check
uv run tools/gen_finite_t0_joined_row.py --check
cd lean
lake build --wfail TopologyByExample.Wip.FiniteT0{SmallOrders.Bundle70,SeifertRows,JoinedRow}
lake lint -- --no-build TopologyByExample.Wip.FiniteT0{SeifertAspherical,SmallAspherical,SmallOrders.Free80,SeifertProfile,SmallOrders.Bundle70}
```

### Scope of the experiment

At `14eeac52a`, 178 rows exceeded 1,000 points. Matching their words to the
local reduced witness archive and following disjoint unions by component
digest gives the following breakdown. Sizes refer to the archived candidates.
The archive is local, so this historical count is separate from the
reproducible Lean checks above.

| Construction dependencies | Rows | Below 200 | Range |
| --- | ---: | ---: | ---: |
| Seifert model without the bundle | 36 | 30 | 80–348 |
| Seifert model and bundle | 36 | 18 | 146–498 |
| Other constructions | 106 | 106 | 23–198 |

The first group comprises 12 eighty-cell variants, four capped spheres,
two dual shares, 13 covered negative examples without torsion and five
unions. The second comprises nine simple attachments, eight attachments
with trees, three joint covers, eight covered negative examples with
torsion, four five-bundle examples and four unions.

### Fundamental group of the 80-point order

Run `uv run tools/gen_finite_t0_seifert_group.py --check` to reproduce the
presentation certificate, then build `TopologyByExample.Wip.FiniteT0SeifertEnds`.
The certificate starts with the comparability graph of `SmallOrders.sphere`,
uses the spanning tree rooted at point 66, and verifies two changes of
presentation in both directions. The result is
$\langle a,b \mid aba=bab, (ab)^3=a^7\rangle$.

The common power commutes with $a$ and $ab$, hence with both generators.
To detect it, `FiniteT0SeifertAction` gives an action on 42 copies of
$\mathbb Z^2$. Each generator permutes the sheets and acts on lattice
coordinates by $(x,y)\mapsto(x+u,y+vx+w)$. The two relations hold on
the affine coefficients. The common power translates vertically by four
on every sheet, so it has infinite order. The word $ab^3a^3b^3a^2$
preserves sheet zero and translates it by $(2,16)$, so the central
cyclic subgroup has infinite index.

The theorem `sphere_one_end` says that a function on the fundamental group
which differs from each right translate on only finitely many elements
is constant off a finite set. Indeed, one orbit of the central cyclic
subgroup avoids the exceptional set for the central generator. On that
orbit the function is constant. Right translation compares every orbit
with this one, and only finitely many orbits meet the exceptional set.
This proves one-endedness.

### Asphericity of the 80-point order

`Dual.aspherical_of_links` is a reusable criterion for finite orders.
It lifts the incidence, orientation and link conditions from the base to
the simply connected cover. On that cover, an integral two-cycle specifies
differences between the coefficients of adjacent oriented tetrahedra.
Two forest eliminations on each vertex link give local solutions. The
first solves the equations on a dual forest. The cycle equation eliminates
the residual coefficients on a complementary forest in the link. Connectivity
in edge stars makes differences of local solutions constant on overlaps.
Simple connectivity lets us adjust the constants to obtain a global solution.

One-endedness makes the solution constant off a finite set after comparing
the finitely many chamber orbits. Subtracting this constant gives a finite
three-chain bounding the cycle. A three-cycle has constant oriented
coefficients everywhere, hence vanishes since the group is infinite.
Dimension handles higher homology and simple connectivity handles degree
one. The acyclic Hurewicz theorem gives asphericity.

For `Seifert.sphere_aspherical`, Lean checks 540 tetrahedra, the two
oppositely incident cofaces of each of 1,080 triangles, coverage of vertices
and edges, connectivity of every vertex and edge star, and the forest
eliminations at all 80 vertices. This uses only the actual order and its
fundamental group. It requires no identification with a named manifold.

### Catalogue entries from the 80-point order

The catalogue uses the original order for word `3833602176`. Six more
explicit orders add upper leaves. A single leaf breaks the cyclic
symmetry, two at the same point admit a transposition, and paired leaves
around an orbit retain a free action. For semiregular orders we add leaves
above points 40 through 69, then vary their multiplicities or mark a
further point. All seven certificates check the full profile and identify
the common core after beat deletions. Composing the retraction onto the
core with its free symmetry gives a fixed-point-free map even when the
decorated order is rigid.

Including the sums and other derived constructions, these seeds brought
16 further profiles within the size limit. Lean enumerated 2,134 witnesses
within the limit, of which 1,890 had fewer than 200 points.

### Gluing the two small orders

The 154-point double mapping cylinder retains the four-point seam. It
retracts onto the 80-point side and fails the fixed point property.
The certificate in `FiniteT0SmallHolonomy` assigns a permutation of eight
sheets to every strict comparable pair and checks composition along every
three-point chain. The marked loop through points 2, 63, 7, 10 and the
loop through 2, 75, 7, 10 have noncommuting images. This proves the marked
loop is nontrivial and the fundamental groups of the 80-point order and
the cylinder are nonabelian. These conclusions hold without asphericity.

The 70-point order has a direct proof of asphericity. Number the layers
of the projection around the four-point circle, with the two lower points
numbered 0 and 2. Unwrap the circle into an infinite fence. The pullback
covers the original order. Every compact subset lies in a finite strip
starting at a copy of layer 2, a product of two four-point circles.
The inclusion of a shorter strip has contractible inverse principal
ideals or filters, according to the parity of the new layer. Lean checks
all 70 local contractions by beat deletions. Repeated use of the fibre
theorem gives asphericity of each such strip, which suffices since the
images of the cubes representing homotopy classes are compact.

The generated `Bundle70.homotopy` combines this with the homology
certificate to prove all nine homotopy coordinates. In particular,
homology torsion excludes an abelian fundamental group for a finite
aspherical space. This route bypasses the entire history of cell moves.
The detected loop in the 80-point order has infinite order by
torsion-freeness. Combining the two asphericity theorems gives
`SmallOrders.Seifert.joined_aspherical` for the 154-point gluing.

The catalogue keeps the four seam points. The archived 146-point model
identifies the circles directly and would need a separate comparison.
`SmallOrders.joinedIso` checks all nine types of comparison in the
154-point order, labelled by the two component intervals followed by
the seam. A direct integral homology certificate gives torsion, vanishing
first homology and nonvanishing rational homology. The complete profile
has word `3297779904`. Adding 57 upper leaves yields the rigid semiregular
word `3297780928`. Both orders retract onto the 80-point order, so the
free symmetry there gives a fixed-point-free self-map on each.

For word `3297771520` take the 157-point three-tip extension of the
double cylinder and the disjoint 80-point order. A retraction of the
second summand onto the first would contradict torsion-freeness of
homology. This gives a 237-point representative.
The two double-cylinder seeds brought a further 16 words within the
limit, bringing the verified count to 2,150, including 1,893 below
200 points. The 110 other words retain their previous proofs.

With cached imports, Lake reported 1.6 s for the orders and 2.2 s for the
marked maps and cylinder. The additional permutation and loop proofs took
3.8 s. In separate synchronous declaration profiles,
the largest individual checks were the degree-two chain identities
`rows_ok_3_2` on the 80-point side (3.70 s) and `rows_ok_3_1` on the
70-point side (2.76 s). Reuse the homology of each core across gluings
to avoid repeating those checks for each profile.

Lake reported 2.9 s for the periodic covering theorem and 4.1 s for
its application. With imports cached, the homology and nine-coordinate
profile checks took 24 s for Free80 and 16 s for Bundle70 including
axiom audits. Lake reported 0.96–1.2 s per reusable duality
module. The order-specific link checks took 12 s, the orientation and
dimension checks 36 s and the final star searches and asphericity proof
31 s. These individual module measurements exclude dependencies and do
not measure the cold catalogue build.

### Splitting a cell to force fixed points

In the original labelling, divide cell 30 into a piece over faces 9, 14
and 65 and another over face 13. Their intersection is a new common face.
Collapsing all three to cell 30 gives an order map to the 80-point order.
The inverse images of principal lower ideals are themselves principal,
except at cell 30 where ten beat deletions contract an 11-point order.
The fibre theorem transfers the nine homotopy coordinates. The same
comparison applies after gluing on the bundle.

The resulting 82-point order is rigid. Its top cycle uses every point.
A nonsurjective self-map kills the only positive-degree rational homology
and has a fixed point by Lefschetz. A surjection is an automorphism.

For the 156-point gluing the top cycle uses exactly the 82 points of the
retract. If a self-map restricted to these points misses one of them,
its action on the top cycle agrees with that of the map precomposed with
the retraction, which also misses this point. Otherwise the restriction
covers all 82 points and hence maps the retract into itself. In either
case there is a fixed point. The reusable result is
`HomologyCert.fixedPointProperty_of_retractSupport`.

The two split orders and their 113- and 214-point semiregular beat
extensions supply twelve profiles including the fan constructions.
Reproduce the certificates with
`uv run tools/gen_finite_t0_split_sphere.py --check` and
`uv run tools/gen_finite_t0_split_rows.py --check`.

### Rigid wedges and isolated points

Identify point 81 in the 113-point extension with its counterpart in
either a 114-point variant or the 214-point extension. The joint has
the unique largest principal ideal, so every automorphism fixes it.
The larger summand remains connected after removing the joint and
cannot fit inside the smaller summand. Rigidity of both summands
therefore gives rigidity of the wedge. The fixed point and homotopy
proofs use the two summand retractions.

These 226- and 326-point wedges have Euler characteristic −1. Adding
one isolated point gives rigid examples of Euler characteristic zero.
The planner also uses four more pairs of distinct connected summands.
Together with derived constructions this brings 36 further profiles
within the cap. Lean enumerated 2,198 sizes at most 1,000, including
1,904 below 200, with 62 profiles still outside the size calculation.
Check the extra leaf in the 114-point variant with
`uv run tools/gen_finite_t0_split_marked.py --check`.

### A fixed-point model of the Klein bottle

The 23-point order has an exhaustive certificate excluding fixed-point-free
endomorphisms. To compute its homotopy properties we compare it to the
16-point Klein bottle using four monotone maps

```text
23 ← 26 → 24 ← 30 → 16.
```

The first map contracts labels 15 through 18 to label 15. For each map,
Lean checks the inverse image of every principal ideal and replays beat
deletions reducing it to a point. The fibre theorem then gives equality
of all nine weak homotopy coordinates in either direction. The fixed-point
property requires its own proof since the comparison only supplies weak
homotopy information.

Adding ten maximal beat points gives a semiregular 33-point model.
These two orders and four extensions cover six profiles, each on at
most 36 points. Reproduce the comparison and fixed-point certificates
with `uv run tools/gen_finite_t0_small_klein.py --check`.

One more leaf distinguishes a 34-point variant. Identifying its point
22 with point 22 in the 33-point order gives a rigid wedge of size 66
and Euler characteristic −1. The wedge and its extensions give six
more profiles, all on at most 70 points.

### Exchanging two circles

Attach six-point circles at points 12 and 13 of the 16-point Klein
bottle. The free involution exchanges these points and extends by
exchanging the circles. Marking a single minimum on each circle with
a leaf removes the independent reflections. Each attachment is checked
as an open wedge. Folding three consecutive points of the six-point
circle to one maximum compares it to the four-point circle by the
lower fibre criterion.

The resulting 28-point order and a 36-point semiregular extension
replace two larger constructions. The size planner now also covers
the 84- and 140-point derivatives that previously needed separate
enumeration. Check the orders with
`uv run tools/gen_finite_t0_klein_circles.py --check`.

### A rigid wedge without the fixed-point property

Identify point 75 in the 211-point double cylinder extension with point
81 in the 113-point split sphere extension. The same largest-ideal
argument proves rigidity. The cylinder admits a fixed-point-free map
and is a retract of the wedge, so the wedge fails the fixed-point
property. This gives six witnesses of sizes 323 through 327.

### Three cores with finite nonabelian fundamental groups

Ten orders on 64–114 points share three beat cores. The two 64-point
cores use the order-six group presentation already certified for the
support calculations. For the 88-point core, the coset table gives
an upper bound of eight on the order of the fundamental group, and
the permutation action attains it. In each case a nontrivial torsion
element rules out asphericity. The automorphism checks are performed
on the full orders. Reproduce the selected certificates with
`uv run tools/gen_finite_t0_small_groups.py --check`.

### Exchanged summands on a finite sphere

Take the six- or eight-point sphere. At each of its two minima attach
one copy of the same 32- or 45-point order. In the versions requiring
torsion in integral homology, attach a 15-point Moore space to each
copy. This gives seven families. Each family supplies four profiles
by varying semiregularity and commutativity of the homeomorphism group.

The gluing points are minima, so the proof reverses the orders to
make both sides open. Every strict edge and every strict triangle
then belongs to exactly one side. The edge labels on the two sides
combine into a cocycle with values in the free product of their
fundamental groups. Van Kampen gives an isomorphism. When both groups
are nontrivial, the product of a nonidentity element of each has
infinite order by the reduced word theorem. The torsion theorem
for amalgamated products supplies the torsion-free case.

The sphere is a retract, so higher homotopy and positive-degree
rational homology survive. The splitting of positive-degree homology
determines the remaining homology coordinates. At each stage Lean
checks the two inclusions, coverage and intersection. Order reversal
transports the nine homotopy coordinates back. Beat deletions connect
the marked orders to the unmarked cores, while the symmetry checks
run on each marked order itself.

To reproduce the five constituent orders and the seven families, run
`uv run tools/gen_finite_t0_paired_seeds.py --check` and
`uv run tools/gen_finite_t0_paired_orders.py --check`.

### Detecting a sphere in the 84-point acyclic order

The edge presentation rooted at vertex 56 reduces to Higman's group.
Ordinary integral homology vanishes in positive degrees, but the universal
cover has a nonzero integral two-cycle. The proof uses the six vertices
in the three pairs $(20,24)$, $(55,60)$ and $(62,80)$. Choosing one vertex
from each pair gives eight triangles. Their alternating sum lifts to a
cycle in the cover.

To detect the cycle, give each lifted triangle a coefficient in
$\mathbb Z/3$. The coefficient is the product of a weight on the base
triangle and a sign depending on its first vertex upstairs. Integrating
the edge labels on the simply connected cover assigns a group element
to each lifted vertex. Start at the lift of vertex 55 with the identity.
The sign on the powers of the inverse of the third Higman generator
alternates with the exponent, and it is zero off this cyclic subgroup.
The generator has infinite order, so the sign is well defined.

The only face that changes a nonzero weight by nontrivial transport
comes from deleting vertex 24 of the chain $(24,50,70,74)$. Lean checks
the alternating face equations over all tetrahedra. The pairing vanishes
on boundaries but takes value one on the lifted cycle, contributed by
$(24,60,80)$. Any singular filling would have finite image and hence
would give an order filling by comparison on a finite subspace.
Thus the simply connected cover is not acyclic, ruling out asphericity.

Reproduce the order, weights and profile certificates with
`uv run tools/gen_finite_t0_acyclic84.py --check`,
`uv run tools/gen_finite_t0_bubble.py --check` and
`uv run tools/gen_finite_t0_bubble_rows.py --check`.

### Exchanging two cylinders along their common circle

Take two copies of the 154-point order. Identify the four points of
the seam using the half-turn that swaps both minima and both maxima.
The two copies are open in the resulting 304-point space, with the
four-point circle as their intersection. The certificates retain the
actual vertex labels in both charts. This matters because the proof
of injectivity on fundamental groups uses the specific marked circle.
The retraction onto the Seifert side takes the seam to the loop whose
nontriviality was checked there.

The union is aspherical by the gluing theorem. Its first homology
vanishes because every homomorphism from the fundamental group to an
abelian group restricts trivially to both pieces. In degrees at least
two the circle has zero homology, so Mayer–Vietoris injects the
homology of either piece into that of the union. In particular the
integral torsion and the nonzero rational class survive.

Exchanging the two copies acts by the half-turn on the common circle
and leaves no point fixed. To change the Euler characteristic from
zero to $-2$, attach a copy of the 80-point Seifert order at each of
two exchanged maxima. Each attachment identifies one pair of points,
so the new space has 462 points. The two cores also admit semiregular
extensions on 416 and 634 points. Adding two leaves over each of two
exchanged minima introduces noncommuting symmetries.

To check commutativity on each undecorated core, start with a constant
colour. At each round the new colour depends on the previous colour and
the sum of the colours of all comparable points. Every order automorphism
therefore preserves the colours at every round. Lean checks a table
giving at most two possible vertex labels for each final colour. Thus
every automorphism squares to the identity, and applying the same fact
to a product proves commutativity. A collision in the colour calculation
can merge classes, but cannot separate two points in the same orbit.

After decoration, the transposition of the two leaves at one minimum fails
to commute with the exchange. Both pairs of leaves collapse back to
their attachment points. On each core, point 0 lies below every strict
upper bound of point 40 but does not lie below point 40 itself. There
is at least one such strict upper bound. Neither chosen minimum lies
above point 40, so this obstruction to semiregularity survives.
The nonabelian fundamental group rules out an H-space structure on
each connected core, and the leaf collapses preserve this conclusion.

The semiregular completion adds one maximal leaf above each nonmaximal
point that is not the infimum of its strict upper bounds. To see why
this suffices, fix a point $x$ and choose a maximal $y$ among points
that do not lie above $x$. If $y$ is an old nonmaximal point and $x$
is old, then $x$ witnesses the need for a leaf at $y$. That leaf would
contradict the choice of $y$. If $x$ is new, any old strict upper bound
of $y$ gives the same contradiction. Thus $y$ is maximal in the
completion. This gives the maximal points needed to detect the order.

Every automorphism preserves the selection rule and extends to the
new leaves. For the two cores with commuting automorphisms, no old
maximal point has a greatest strict lower bound. Each new leaf does,
so every symmetry restricts to the original order and is determined
by that restriction. The other two cores retain their noncommuting
symmetries. All four retain a fixed-point-free symmetry.

Reproduce the gluing and marking certificates with
`uv run tools/gen_finite_t0_seam.py --check` and
`uv run tools/gen_finite_t0_seam_rows.py --check`.
