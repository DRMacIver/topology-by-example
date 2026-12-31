# Order, lattices and specialisation

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

The distinction between ordered spaces and spaces ordered only by specialisation matters here. The hypotheses are stated separately in each entry.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O084

**Example.** [Lean term for this direction](../terms/o080.md#o084).

**Required**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Locally orderable](../../../content/properties/locally-orderable.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

Take all finite words on two alphabets L and R, ordered lexicographically with the terminator placed in the cut L + {end} + R. Here L has type ω₁ and R has type ω\* (reverse naturals). Give this order its order topology. Each cone of words with fixed prefix is open since it has no endpoints and is convex.

It is closed as well, since ancestors can avoid the one specified next letter. The cone is order-isomorphic to the whole space. A neighbourhood of a node contains all but countably many of its immediate child cones, by the left and right cofinalities. Cutting away an initial segment of L and a final segment of R among those cones leaves a clopen neighbourhood order-isomorphic to the whole space provided the omitted segments are bounded away from the end cut.

Thus any two different points have disjoint clopen neighbourhoods each order-isomorphic to the whole with the points corresponding to the empty word (exclude the child leading to the other point if necessary). Swapping the two neighbourhoods proves homogeneity. At each node a sequence of right child cones tending to the cut is a local π-base.

However no countably many open neighbourhoods isolate the point, since a common left child cone remains by regularity of ω₁. Taking a section of a Gδ diagonal would isolate it that way. To select from successive covers start by covering the root, and whenever a recorded node is covered record its at most countably many child cones not entirely covered by the chosen set, by recording their roots.

Dovetail the enumerations of these additions so every recorded node is eventually served. Every finite word is then covered, since otherwise its path would be recorded successively through to that word. Extra turns may use arbitrary choices. This gives Rothberger.

**Informal check**

Prefix cones are convex and open without endpoints, and each ancestor can avoid the specified next cone. Cutting boundedly away from the terminator on the two sides retains the same child order types, giving the required clopen swaps. The order topology is locally orderable, the right cones give local π-bases, and countably many neighbourhoods leave a full left cone, ruling out a Gδ diagonal by sections. The countable scheduling works since each missed word has only a finite path and every uncovered child cone on that path is recorded. The asymmetric word order and recursive selection are specialized.

### O113

**Impossibility.** [Lean term for this direction](../terms/o110.md#o113).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$d$-space](../../../content/properties/d-space.md) · [Menger](../../../content/properties/menger.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Strongly KC](../../../content/properties/strongly-kc.md)

A d-space is T₀, so a clopen base makes it Hausdorff. Menger implies Lindelöf by repeating a cover. If Y is countably compact, extend any open cover of its closure to the space by adding the complement of that closure, and refine by a countable clopen cover by Lindelöfness. Finitely many of these clopens cover Y, hence their closed union covers its closure. This proves that the closure is compact and thus finite. Consequently Y is finite and closed, proving strong KC.

**Informal check**

The T₀ requirement together with a clopen base gives Hausdorffness, and repeating a cover gives Lindelöfness. A countable clopen refinement of the extended cover has a finite subfamily covering the countably compact subspace, whose union is closed and hence covers the closure. The closure is compact, therefore finite, making the original subspace closed. This is a short elementary deduction.

## Proposed constructions

### B052

**Proposed construction.**

**Required**  [Cut-point space](../../../content/properties/cut-point-space.md) · [k-Menger](../../../content/properties/k-menger.md) · [Locally orderable](../../../content/properties/locally-orderable.md) · [Punctiform](../../../content/properties/punctiform.md)

Use a graph of rays. The ray indices s are finite sequences of pairs (i,α) in ℕ×ω₁. Ray s has vertices (s,k), k≥0, and edge j≥0 links positions j,j+1 on it. Each nonroot ray r=s⌢(i,α) also has an edge labelled −1 on r, from position 0 on r to the attaching vertex (s,i). The graph is connected. Define a second relation of topological children as follows.

For r=s⌢(i,α), assign each (r,k) as child of both endpoints of one edge on s. For k=0 use label i−2 if i≥2, label 2 if i=0, and label −1 if i=1 and s is nonroot (use 3 instead at the root). For k&gt;0 use label i+2k+5. Every graph edge thus has ℵ₁ shared children. Define a cone as a vertex and all iterated topological descendants.

At each vertex take as basic neighbourhoods the vertex and the cones of all but countably many of its immediate topological children. This defines a topology since each retained cone contains all descendants of its points. Each cone is an ordinary rooted tree under the child relation. Indeed a cone meets each ray in at most one vertex and cannot meet a ray when it contains its attaching vertex.

Induct on ray length starting at the seed, since descent strictly increases length. For a new ray r the chosen edge labels on s have pairwise disjoint endpoints, avoid position i on s, and include −1 only when i≠0. By induction the cone contains at most one of all vertices on s together with its attaching vertex.

Thus at most one vertex of r is reached, in just one way, and none if (s,i) is reached. This proves the assertion including uniqueness of paths. The space is T₁ since a different vertex can be omitted by deleting at most one child cone. It is a P-space by the countable exceptions rule, hence punctiform since every countable subset is closed discrete.

Each cone is open and orderable. At each node split its ℵ₁ children into two lists of type ω₁, placing one list of whole subtrees on its left in increasing order and the other on its right in reverse order. Compare at the first divergence, or at the shorter node for an ancestor pair. Subtrees are convex without endpoints, hence open, and intervals around each node contain all but countably many child subtrees.

Conversely countably many exceptions are bounded in both lists and can be avoided by such an interval. Every two endpoints of an edge are inseparable by their shared children, so by graph connectivity X is connected. For v=(s,i), after deleting v take all vertices on rays extending r=s⌢(i,0), including r itself.

This is a nonempty open set closed under topological descent. Its complement in the deletion is nonempty and open. Any descent path from there into that set must pass through a vertex of r or v, since a step skipping r into a longer ray can enter from outside only via the attaching edge of r. The cone tree property allows one to omit the child cones leading to these countably many vertices.

Thus every point cuts. Finally root-ray cones cover X by following parents backwards. Each cone is Lindelöf, since a cover member at the root leaves at most countably many child cones to visit, and repeating for finite depths suffices. Hence X is Lindelöf. Products of a Lindelöf P-space with a Lindelöf space are Lindelöf by covering each vertical fibre by countably many open rectangles and intersecting their first factors to get a neighbourhood of its index, then using Lindelöfness of the first factor.

Thus all finite powers are Lindelöf, and every ω-cover has a countable ω-subcover by taking powers. Compacta are finite. Given a sequence of k-covers, for each finite set intersect one member containing it from every cover. These intersections are an open ω-cover by the P property. Enumerate a countable ω-subcover and on turn n use the nth factor of the nth intersection. This proves even k-Rothberger.

### F026

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [GO-space](../../../content/properties/go-space.md)

On ω₁ choose coherent finite-to-one functions eβ:β→ω (restrictions to smaller domains agree with the corresponding functions except finitely). At successors extend the preceding function. At a countable limit use consecutive blocks [δi,δ(i+1)) of an increasing cofinal sequence starting at 0, copying eδ(i+1) on block i and raising values below i to i.

Each block has only finitely many changes, and every proper initial segment lies in finitely many blocks. Additionally schedule every finite F⊂ω₁ and n&lt;ω at some distinct stage β&gt;sup F (by recursion through ω₁ requests), raising the values on F to at least n at that stage. These finite changes preserve coherence.

Generate the topology by U(α,n)={α}∪{β&gt;α:eβ(α)≥n}. Each singleton is Gδ by intersecting over n, the tails U(α,0) show no countable set is dense, and every finite intersection of subbasic opens is nonempty by scheduling. Thus the space is anti-Urysohn and vacuously countable dense homogeneous. A GO-space is Hausdorff by convexity and T₁ (separate using an intermediate point, or the cut at adjacent points), precluding this hyperconnected example.

For Lindelöfness, otherwise choose ω₁ many points with basic covering neighborhoods missing all later points. Thin to increasing points and to a Δ-system of finite coordinate supports with a common bound on thresholds and identical conditions on the root. A later point above the first infinitely many supports satisfies the root and misses the petal conditions on at most finitely many of those supports, by finite-to-one and disjointness.

This contradicts the choice. For a sequence of covers use countable basic subcovers refining each. All used coordinates lie below one countable ordinal δ. Above δ the restrictions of eβ to δ are finite changes of eδ, so only countably many membership patterns occur, including the countably many earlier points. Assign each pattern a turn and choose a covering member containing a basic set covering that pattern. This proves Rothberger.

### F032

**Proposed construction.**

**Required**  [Alster](../../../content/properties/alster.md) · [Connected](../../../content/properties/connected.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Scott topology](../../../content/properties/scott.md)

Use the countable Hausdorff connected space G of positive integers with basic congruence classes a mod m, gcd(a,m)=1. Basic intersections refine by lcm, large primes separate points, and closures of any two basic sets meet at common multiples of both moduli by the Chinese remainder theorem. In G^ω₁ take X of finite supports relative to 1.

It is connected as a union of connected finite powers sharing a point. Every nonempty original open set is uncountable by varying a fresh coordinate. Refine by allowing deletion of countable sets from open sets. A separation would yield a cover by original open sets expanding the two sides, with no two expansions from opposite sides meeting, since any nonempty intersection would survive the two countable deletions.

Thus X stays connected, is Hausdorff and has countable sets closed. Every cover by original Gδ sets has a countable subcover. Start with countably many coordinates, cover every point supported there by choosing one set each, and add the countably many coordinates on which its basic cylinder conditions at that point depend.

Iterate ω times. Truncating any point to the union of the chosen coordinates gives a point covered at a finite stage, with all covering conditions still true at the original point. Each refined Gδ is an original Gδ minus a countable set, so choosing countably many expansions leaves at most countably many points to cover. This implies Alster. Its specialisation is equality, with discrete Scott topology, whereas X is nontrivially connected.

## Proposed obstructions

### A084

**Proposed obstruction.**

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Locally orderable](../../../content/properties/locally-orderable.md)

**Excluded**  [ω-bounded](../../../content/properties/omega-bounded.md)

Each point has an open Hausdorff neighborhood inside an orderable one. In that open neighborhood the compact open sets contained there are clopen and form a base, so connected subsets of it are singletons. Every path is consequently locally constant and hence constant. Singular H₀ over Z is free on the path components, so finite generation forces finitely many points, implying ω-boundedness.

### B021

**Proposed obstruction.**

**Required**  [K-analytic](../../../content/properties/k-analytic.md) · [Locally orderable](../../../content/properties/locally-orderable.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [$k_{\omega,3}$-space](../../../content/properties/k-omega-3-space.md)

K-analyticity implies Lindelöfness. Given a cover, finitely cover each K_f and use upper semicontinuity to get a neighbourhood of f served by the same finite family, then use second countability of Baire space. A finite locally orderable space is T₁ and discrete. Suppose the cardinal κ is infinite. There is an isolated point.

Otherwise no nonempty open could have size below κ, since repeatedly removing a relatively open set of that smaller size from the remaining κ-sized copy for κ steps gives a scattered κ-sized subspace by choosing one point at each step. Its least chosen point in each subset is isolated. But then a nonempty open Hausdorff chart has size κ and contains disjoint nonempty open sets.

One of them together with one point of the other would have size κ with an isolated point. Let I be the isolated points. If |I|=κ the space is discrete by Toronto. Otherwise μ=max(ℵ₀,|I|) is below κ (for countable κ, the existence of an isolated point forces infinitely many, since finitely many can be removed in a T₁ space).

The space is scattered because any dense-in-itself nonempty subspace of size κ is forbidden, and iterating removal of isolated points until termination gives a scattered part, which must have size κ if anything remains. In particular I is dense. Cover X by countably many open subspaces of ordered charts.

Any such subspace Z is scattered and has dense D of size ≤μ. For each d in D consider the union of all relatively open convex sets of size ≤μ containing d. For each other D-point in that union take one of these sets containing both it and d, including also a set for d if possible. By convexity and density these choices cover the union except possibly its two extreme points.

Indeed a missed point above d could have no larger point in the union since the relatively open upper ray above it would then meet D in the union. Hence each such union has size ≤μ. All relatively open convex sets of size ≤μ together therefore have union of size ≤μ. If |Z|&gt;μ, its remainder is nonempty and has no isolated points, since each convex neighbourhood of a remaining point has size &gt;μ. This contradicts scatteredness. The countable chart cover now yields |X|≤μ, impossible. Consequently X is countable discrete, and the increasing finite exhaustion tests closedness.

### F074

**Proposed obstruction.**

**Required**  [Compact-bounded](../../../content/properties/compact-bounded.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Sober](../../../content/properties/sober.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Countable sets are closed and discrete, so an infinite compact subset would contain a countably infinite closed discrete subspace, impossible. Compact-boundedness thus rules out an infinite disjoint sequence of nonempty opens. Every nonempty open must then contain a nonempty hyperconnected open, since otherwise repeatedly splitting off a disjoint open produces such a sequence.

The closure of a hyperconnected open is irreducible and by sobriety is the closure of a singleton, hence a singleton by T₁. The isolated points are consequently dense and finite, hence the entire space. Finite spaces are Rothberger.

## Partial results and failed approaches

### E112

**Partial result or failed approach.**

**Required**  [Toronto](../../../content/properties/toronto.md) · [$W$-space](../../../content/properties/w-space.md)

**Excluded**  [Sober](../../../content/properties/sober.md) · [Submetacompact](../../../content/properties/submetacompact.md)

The initial-segment topology on ω₁ is Toronto, has least neighbourhoods and is not submetacompact, since every refining cover of the bounded initial segments has infinitely many members through 0. But its nonempty closed sets are principal tails, so it is sober. The reverse orientation gives a compact space. Allowing finite deletions in the initial segments retains a right-separated ordering with isolated least point in every subspace, and in this T₁ variant irreducible closed sets must be singletons. I cannot combine nonsobriety with the covering obstruction and Toronto.

### F044

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Sober](../../../content/properties/sober.md)

If a proper closed set has the full infinite size κ, adding an outside point and using Toronto gives an isolated point in every κ-sized subspace. Removing one at a time for κ stages produces a κ-sized subspace indexed by ordinals with each point isolated from all later points. It is T₀ and sober: in an irreducible closed set the first point is relatively isolated and must belong to every nonempty relatively open set.

Thus the original space would be sober. Consequently all nonempty opens must have complements of size &lt;κ. For κ=ω₁ this gives a Lindelöf countable power: a non-Lindelöf power would yield an ω₁-long right-separated sequence with basic rectangles using the same finite coordinates after thinning. Thin the coordinate tuples by the Δ-system lemma so each coordinate is fixed or takes pairwise distinct values. The first rectangle then contains all but countably many of the tuples. Larger κ allow uncountable complements and I cannot derive the corresponding power bound from hereditary separability.

### O076

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$d$-space](../../../content/properties/d-space.md) · [Normal](../../../content/properties/normal.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Pytkeev property](../../../content/properties/pytkeev.md)

Zero-dimensionality and the T0 part of the d-space axiom give Hausdorffness, and normal pseudocompact spaces here must be countably compact by extending an unbounded function from a closed discrete countably infinite set. A small countably compact subspace of a Stonean compactum can avoid infinite compacta, but I cannot ensure normality after adjoining sequence cluster points. The usual ultrafilter compactification itself has infinite compacta.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
