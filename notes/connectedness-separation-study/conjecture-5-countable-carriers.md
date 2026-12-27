# Countable carriers and light Polish resolutions

The existence of a nontrivial Polish biconnected space without a dispersion
point remains unresolved. The constructions below settle two
auxiliary questions. A nontrivial countable first-countable connected T1 carrier has a
connected Polish resolution with totally disconnected fibers. The particular
resolution constructed here always contains two disjoint nondegenerate
connected subsets, so it cannot answer the main question. Also, a proper
compact clopen transversal can exist in a totally disconnected Polish space;
the countability hypothesis in the compact-transversal theorem cannot simply
be dropped.

The [formal resolution theorem](../../lean/TopologyByExample/Theorems/ConnectedGluing/Resolution.lean)
is `ConnectedGluing.exists_resolution`. It gives a continuous surjection
with closed totally disconnected fibres, and a countable closed discrete
set meeting each fibre once whose complement is totally disconnected.
For a Hausdorff carrier the kernel relation is closed. The representatives
need not form a continuous section. The [Cantor transversal](../../lean/TopologyByExample/Spaces/ClopenTransversalSeed.lean)
is covered by `exists_compact_cantor_transversal`.
The [upper-seed proofs](../../lean/TopologyByExample/Theorems/ConnectedUpper)
give a second route via the open projection and a general continuous
section theorem in §5. They also give the unthinned version in §1.

## 1. Seed data

The completed-row construction underlying the
[formalization](conjecture-5-formalization.md) supplies a totally disconnected
Polish seed Z, a countable closed discrete port set F, and a continuous
surjection p onto a zero-dimensional Polish space V homeomorphic to Baire
space. Its relevant additional properties are:

1. Every continuous binary function on Z factors continuously through p.
2. The restriction of p to F is a bijection onto a countable dense set D in V.
3. After deleting any subset A of F, every continuous binary function on the
   remaining seed factors continuously through V minus p(A).

In particular F meets every nonempty clopen subset of Z. For the thin seed,
V is obtained from the horizontal Cantor set by splitting each boundary-port
coordinate into adjacent lower and upper copies and deleting the upper copy.
The surviving lower copies form D. Both sets of copies are dense in the
split compact Cantor set, so V is Polish and nowhere locally compact.

The factorization follows from generic upper-ray constancy in the crossing
argument. Over a nonboundary coordinate all surviving points have one color,
and a monochrome rectangle makes that color locally constant in the ordinary
horizontal topology. At a surviving boundary midpoint the left overlap with
generic rays gives left-sided local constancy, precisely the split topology.
Deleting boundary ports removes only the corresponding singleton fibers:
all internal midpoint bridges and all nonboundary fibers remain. The same
argument proves property 3. This property is used below only for boundary
deletions, not for arbitrary deletions from the seed.

An unthinned version also works. First remove the whole fibers over a
countable dense set of nonjump coordinates. Its base is again Baire space.
Upper points remain over every port coordinate, so its binary reflection
persists on the *whole* base after boundary-port deletion. This stronger
property is not required below. The two seed versions have different fibers
over their ports and should not be identified.
In [the unthinned construction](../../lean/TopologyByExample/Theorems/ConnectedUpper/Reflection.lean),
the crossing argument only needs the **projection** of the deletion to
be countable and the surviving midpoint coordinates dense on each internal
row. For the generic domain one may use any countable set with the same
projection. The colour closures still refer to the actual deletion. On
the surviving generic rays, a binary colouring agrees with its pullback
along the section. Density extends the agreement to the entire remainder.

## 2. Fans inside the port coordinates

Let Y be a nontrivial countable first-countable connected T1 space. For each
y choose a nested open neighborhood base U_n(y), with U_0(y) = Y and
intersection {y}. Give its underlying set the fan topology W_y: points other
than y are isolated, and the U_n(y) are the neighborhoods at y. A complete
ultrametric puts the shell U_n(y) minus U_(n+1)(y) at distance 2^-n from y
and separates distinct points in that shell by the same distance. The
identity q_y from W_y to Y is continuous.

Each W_y embeds as a closed subset of V contained in D. In Baire coordinates
choose its apex d in D. For shell n, select one D-point in each of sufficiently
many distinct cylinders [d restricted to n, followed by a], where a differs
from d(n). Each shell is closed discrete, and its only possible accumulation
with the other shells is the included apex. This is exactly the fan topology.

Every nonempty closed subset W of Baire space is a retract. Partition its
complement into the minimal cylinders [s] missing W. Map each constantly to
a point of W in the parent cylinder, and fix W. Near a point of W the shared
prefix lengths tend to infinity, proving continuity. Thus choose a retraction
r_y onto W_y and put g_y = q_y composed with r_y. Each selected fan port now
has its own carrier label, and the label map on a seed is g_y composed with p.

## 3. A connected Polish resolution

Start with a reference core R containing one point r_z for each z in Y. For
every core point k with label z, form a reference vector R^k: its z-entry is
k and its w-entry is r_w for w different from z. At each stage, for every
core point already present and every y, attach a fresh seed copy with fan
W_y. Identify its selected fan port of label w with R^k_w. Attach every other
port to its own fresh core point, with the label prescribed by g_y. Iterate
through countably many stages. Every core point eventually receives all its
fan tests. The schedule contains only countably many pieces and core points.

For a continuous binary coloring of the amalgam, factor its restriction to
each seed through V. The fan tests make the coloring of each reference vector
continuous at every point of Y. Connectedness makes each vector constant.
The base vector is constant, and every R^k agrees with it at another label.
All core points therefore have the same color. Port transversality forces
every piece to have that color, proving connectedness.

Here is a compatible complete metric which also makes the label map
continuous. Normalize each seed metric to be bounded by one, with distinct
ports at distance one. Such a normalization is obtained by adding distances
between continuous bump coordinates which send the closed discrete ports to
distinct unit basis vectors, then truncating at one. For each label z and
base neighborhood U_n(z), normality supplies a continuous function u_(z,n)
equal to one on all ports of label z and zero outside the inverse image of
U_n(z). Add the pseudometrics |u_(z,n)(x) - u_(z,n)(x')| with positive summable
weights depending only on (z,n), common to all pieces, and truncate again at
one. These metrics remain compatible and complete, and ports remain at
distance one.

Use the shortest-chain metric after the port identifications. Pieces remain
isometric, since an excursion between distinct ports costs at least one.
Distinct core points are at distance at least one. A Cauchy sequence whose
distance to the core tends to zero converges to one core point. Otherwise
a sufficiently small Cauchy tail stays in one complete piece. The amalgam is
therefore complete, and is separable because there are countably many
separable pieces and countably many core points.

The common weights give a uniform positive radius at every port of label z
whose image lies in U_n(z). A path shorter than one cannot pass through a
different core point, so these radii prove continuity of the label map at
the core. Off the core continuity is inherited from the individual pieces.
The map is onto Y because all reference points are present.

Fix a label z. Each new piece fiber attaches to exactly one old z-core point
and otherwise to fresh z-core points. Its incidence graph is consequently a
tree rooted at r_z. Retract the full fiber onto any one piece fiber by
collapsing every other branch to its unique attachment port in that piece.
These retractions are continuous: locally at a noncore point the map is
constant or the identity; locally at a z-core all incident branches map to
the same port, except for the identity on the target piece when it is
incident. They separate every two fiber points, by using a piece along their
unique incidence path. The target piece fibers are totally disconnected,
so the full fibers are totally disconnected. They are closed because Y is T1.
The retractions need not be globally Lipschitz: ambient shortcuts through a
core point of another label can shorten distances.

This proves the promised connected Polish light resolution. If Y is
Hausdorff its kernel equivalence relation is closed. No assertion that the
map is a quotient map is needed or made.

## 4. Why this resolution is never biconnected

The reference core R is a closed discrete dispersion set. After R is
deleted, each piece has at most one old surviving port, its fresh parent;
all its other surviving ports were new at its birth. The incidence graph
across all labels is a forest. The same continuous retractions onto seed
pieces show that the complement of R is totally disconnected.

Nevertheless, two disjoint connected subspaces can be constructed. The
carrier Y is crowded and has a countable base, so choose disjoint dense
subsets A_0 and A_1 by a fresh-point recursion through that base. Choose two
different initial base-vector pieces, one for each index i. Include all bulk
points and fresh ports of the chosen piece. Whenever a fresh core k is
included, include all pieces parented by k and all their fresh cores,
recursively. Keep precisely the reference roots with labels in A_i, omitting
all other selected base ports from included pieces. Call the resulting
subspace C_i.

Each fresh core has a unique birth piece. Thus these two attachment families
have disjoint bulk and fresh cores, and their reference roots are disjoint
by construction. Each family has fresh cores of every label: for z different
from a fan apex y, the retraction fiber of the isolated fan point z is a
nonempty open subset of V. The selected W_y is closed, countable, and nowhere
dense. Hence that open fiber contains fresh ports in D outside W_y. The fan
copies of an included fresh parent, as y varies, supply every label.

Let a continuous binary function on C_i color its reference roots by c on
A_i. At a in A_i choose a fresh parent with a different label z and use its
apex-a fan. Boundary-deletion factorization gives fan continuity; shrink the
carrier neighborhood to exclude z, using T1. This proves continuity of c at
a. At a label z outside A_i, use a fresh parent of label z and its apex-z
fan. It says that c is constant on A_i intersected with some neighborhood of
z, with value equal to that parent's color.

These local extensions are unique and combine to a continuous binary
function on all of Y. Indeed, intersecting two witnessing neighborhoods
meets dense A_i; and if c is constant on A_i intersected with an open U,
every extension value at a point of U must equal that constant. Connectedness
of Y makes the extension constant, say t. Every fresh core has color t as
well: apply its apex fan and use density of A_i minus its label. Removing
one point preserves density here because Y is crowded and T1.

All remaining ports of every included piece now have color t. Its fresh
ports have dense coordinates: they are D outside the selected closed
countable fan. Boundary-deletion factorization therefore makes the whole
remaining piece monochrome. Thus C_i is connected. It is nondegenerate
because A_i is infinite. The disjoint C_0 and C_1 show that this actual
resolution is not biconnected, regardless of any further property of Y.

## 5. Compact clopen transversals need not be countable

Use instead the unthinned upper seed over the original compact horizontal
Cantor set C, without removing any generic fibers. Its clopens factor
through the ordinary horizontal projection onto C. On the open upper
domain, with the boundary ports removed, that projection is open. This
domain is itself Polish and still projects onto C: each vertical upper
fiber has uncountably many surviving points.

To see this, take a rectangle U times I around a surviving upper point,
small enough to stay above the boundary row. In the actual completed-row
data all jump coordinates are distinct and the jump widths are summable.
Only finitely many jumps have width at least the length of I. Shrink U to
avoid their coordinates except possibly the center coordinate. At every
other coordinate, at most one row deletes a nondegenerate interval, of
length smaller than I; the other rows delete only countably many singleton
points. They cannot cover I. The center coordinate already has the chosen
surviving point. Thus the rectangle projects onto a neighborhood.

An open continuous surjection from a completely metrizable space onto a
zero-dimensional compact metric space has a continuous section. Construct
finite clopen partitions of the base recursively and assign nested open
balls upstairs, with closures contained in the previous balls and diameters
tending to zero. Maintain that each base cell is contained in the projection
of its assigned ball. Openness supplies the required image neighborhoods;
compactness and zero-dimensionality supply finite clopen refinements.
Completeness gives the unique limits. For a fixed base point, choose a
witness in its fiber in each assigned ball. These witnesses converge to the
same limit, so continuity of the projection puts that limit in the prescribed
fiber. The limits form the continuous section.

Apply this to the upper domain. The section image K is compact and
homeomorphic to C, and it misses every boundary port. Since it projects
onto C and every seed clopen is a projection preimage, K meets every nonempty
clopen of the full seed. It is therefore a proper compact clopen transversal
in a totally disconnected Polish space. This shows why the existing
compact-*countable* transversal theorem does not extend merely by retaining
Polishness and dropping countability.

This note was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
