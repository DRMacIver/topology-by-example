# Miller's biconnected set without a dispersion point

The primary construction is E. W. Miller, *Concerning biconnected sets*,
Fundamenta Mathematicae 29 (1937), pp. 123–133,
DOI 10.4064/fm-29-1-123-135. The owner's original was checked in full during
A2. Its printed article ends on p. 133; the publisher's landing metadata
has a longer pagination. The proof explicitly assumes CH. The source's word
"connected" excludes singletons; all translations here specify nondegeneracy
where needed.

## Reused prerequisites and completed first milestone

The canonical composant theory already proves density, symmetry, equivalence
under indecomposability, and a countable compact exhaustion by proper
subcontinua. These results are reused. New proofs make each composant meagre,
show that countably many occupied composants leave a dense complement, and
construct the actual quotient by composant equivalence. That quotient is
uncountable. Under explicit CH its cardinality is continuum, using the
second-countable Hausdorff bound on the ambient continuum. This CH-dependent
cardinality proof suffices for Miller's recursion and is not presented as the
full unconditional classical composant-cardinality theorem.

A connected subspace meeting every composant countably is widely connected:
the closure of a nondense nondegenerate connected subset would be a proper
subcontinuum in one composant, contradicting total disconnectedness of
countable subsets of a compact Hausdorff space. The proof in fact needs no
indecomposability assumption once these countable intersections are given.
In a widely connected T1 space, a disconnection of a puncture would give two
closed connected pieces meeting only at the removed point. One piece would
be a proper closed nondegenerate connected set. Thus punctures are connected;
a nontrivial such space has no dispersion point.

For a family of separating sets, property B means a subset meets each member
and leaves a point of each member outside it. Its failure is exactly the
assertion that every transversal exhausts one member. Dense connected sets
meet every separator. Therefore failure of property B in a widely connected
space implies biconnectedness, giving Miller's Theorem 6 and its precise
nondegenerate boundary. The new modules prove this implication, without
pretending to construct the required family yet.

## Completed actual plane continuum

The canonical bucket-handle is the tent-map inverse limit. Binary inverse
branches x/2 and 1-x/2 give a continuous surjection from binary Cantor space
times the unit interval. Interior initial heights determine every bit. At
height one exactly the first bit is forgotten. At height zero the first true
bit determines a level, after which exactly the next bit is forgotten.
The all-zero sequence is the exceptional endpoint code.

The actual planar parametrization uses a parity-transformed ternary Cantor
coordinate. Its middle part is a literal vertical Cantor strip. Upper
polygonal arches identify reflected coordinates about 1/2. Lower arches
occupy disjoint intervals [(2/3)3^{-n},3^{-n}], with centers (5/6)3^{-n}.
Their heights retain a positive vertical size as their widths shrink, giving
a continuous exceptional vertical segment at horizontal coordinate zero.
A uniformly convergent series of clopen indicators proves continuity of the
lower-center function, including that exceptional sequence.

Exact radius/time calculations prove that two parametrized plane points
coincide precisely when their inverse-limit codes coincide. Compactness makes
the coding a quotient map. The descended plane map is continuous and
injective, hence a closed embedding and a homeomorphism onto its actual
compact image K. Thus K is connected, nondegenerate and indecomposable by the
already proved tent-model theorems. Its intersection with [0,1] times [-1,1]
is exactly the ternary Cantor set times [-1,1]. This supplies the actual
ambient continuum and straight rectangular geometry required by Miller;
it does not merely apply an arbitrary planarity theorem to an abstract strip.
The polygonal arch realization is our explicit realization of these stated
hypotheses, not a claim that Miller's illustrated parametrization was formalized
verbatim. The pseudo-arc is not used.

## Completed countable graph construction

An actual sequence of finite clopen modifications produces a continuous
graph over any nonempty compact, second-countable, zero-dimensional T1
space. The graph can approximate a given continuous function arbitrarily
closely, meet a prescribed countable dense subset densely on the graph,
and avoid a disjoint countable set. Each stage preserves all previously
chosen exact graph points and retains quantitative avoidance radii. A
uniformly convergent sequence preserves both the exact pins and the strict
separation of every forbidden point. Enumerating a countable basis proves
density of the resulting trace.

The construction also works in any prescribed open vertical strip when the
countable set is dense there. A dense enlargement outside the strip is used
only during construction; uniform approximation to the middle height keeps
the limit inside, so its dense trace belongs to the original set. Finally,
if a closed set misses that trace, its inverse image along the graph is
nowhere dense. This is the required mechanism for the later projection
avoidance argument. The plane extensions and closing caps have now been constructed. Tietze
extension retains an inner height band, and a bounded distance-to-the-Cantor-set
perturbation fixes its original values. Each forbidden point in a gap excludes
one real parameter; choosing outside that countable set avoids every such
point. Two disjoint height bands and cap coordinates outside the forbidden
horizontal projection give an actual compact plane separator. Convex gauge
rescaling of a rectangle, transferred through complex coordinates and the
explicit vertical homeomorphism, proves that the exact separator is the
image of a closed embedding of the circle. Its intersection with each selected
Cantor fibre is precisely the two graph values, and the combined prescribed
trace is dense on that part of the curve. The projection of its intersection
with any closed set missing the trace is nowhere dense in the Cantor window.
The local-window selection, continuum cardinality and separation of the actual
ambient continuum are now supplied by the checked local geometry parcel.

## Completed countable-history stage extension

The local geometry parcel now constructs an actual new point and curve on
this carrier. Cap endpoints are chosen outside the Cantor set and the
countable forbidden projection. The resulting compact interval window has
continuum many coordinates. Local density in a strip region, rather than
global density in K, gives the two dense exact traces. The graph curve
separates K because its inside and outside both meet a retained fibre.

For a closed connected separator missing the fixed trace set, discard the
countably many one-sided isolated Cantor coordinates by treating their
composants as occupied. A new dense connected composant meets the separator.
If the point is inside the strip, an independently proved boundary-bumping
lemma supplies a local nondegenerate continuum. The vertical case leaves
uncountably many heights after countable curve exclusions. The cross-fibre
case has an open Cantor window in its horizontal projection, and Baire
category avoids the nowhere-dense curve projections and meagre occupied
composant projections. This produces the actual fresh point. The next curve
is then constructed avoiding that point and the previous countable history.
The history type can be any countable type, including empty.

## Remaining original obligations

1. Prove the global connected-separator criterion and cardinal bounds used
   to enumerate the construction's requirements. The existing rectangle
   lemma finds a connected subset of a separator, but does not prove that
   this subset separates K. This is an explicit remaining theorem.
2. Carry out the simultaneous CH recursion for points and curves with all
   avoidance invariants. Verify connectedness of the final set, countable
   composant traces and failure of property B. Then complete the full profile,
   exposition and scratch publication check. The separate non-completeness
   obstruction for dense subsets with countable composant traces is now proved.

Every proper recursion stage has only countably many earlier objects because
of CH. A CH-free Bernstein choice of composant representatives does not
establish the final boundary obstruction and is not a replacement construction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
