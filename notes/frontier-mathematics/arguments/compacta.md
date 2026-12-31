# Compact sets in sparse spaces

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Small compacta often turn a covering condition into one about finite sets. Closed countable subsets can also obstruct the convergence needed elsewhere.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O009

**Example.** [Lean term for this direction](../terms/o001.md#o009).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Take a root p and c many arms, each a copy of the nonnegative integers with the upper-set topology of the fence order in which each even number lies below its adjacent odd numbers and there are no other strict inequalities. Principal upper sets are finite. Fix a free ultrafilter on the positive integers.

On each arm choose disjoint finite blocks of consecutive integers about centres c_j of radii j, for j≥1. A root neighbourhood must contain all of all but countably many arms. In each exceptional arm it must contain blocks about c_j of radii r_j≤j for j in some ultrafilter member A, where r_j tends to infinity in the ordinary sense along A.

Opens have open arm traces and satisfy these conditions if containing p. The minimum of two sets of radii on the intersection works, defining a topology. Each arm with the root has precisely the indicated single-arm topology and is a retract by collapsing the other arms to p. There is no infinite compact subspace.

Given a countably infinite set of nonroot points, choose a root neighbourhood missing infinitely many of them. For infinitely many occupied arms take one point per arm in a countable collection and discard the finitely many blocks near that point on each. For infinitely many points in a single arm, either infinitely many are outside the prescribed full blocks or infinitely many blocks are hit.

In the latter case partition the hit indices into two infinite sets, omit one not in the ultrafilter and keep all other blocks. Use smaller cores if necessary and take their upper closures, which add at most one step and can stay inside the kept blocks. The resulting neighbourhood together with finite principal opens cannot finitely cover the given infinite set.

The root and one arm have the fixed-point property. If a self-map sends the root to an integer, either the arm maps entirely to the root or entirely to integers: continuous maps preserve specialization, consecutive arm points are comparable, and the root is incomparable to each integer. The first case is excluded by continuity at the root.

With no fixed point the map on the arm would satisfy f(n)&gt;n for all n. It starts above 0 and changes by at most one per step. A change of sign without equality would have to interchange adjacent points, impossible by order preservation. This contradicts continuity at p since a finite principal neighbourhood of f(p) must have unbounded preimage on the arm.

For a self-map of the entire space moving p, restrict to the arm containing its image together with p, and compose with the retraction. The resulting fixed point differs from p and is therefore an actual fixed point. Finally, given an open cover choose a member U containing p and enumerate its countably many exceptional arms.

In exceptional arm i choose cores S_i of half the specified radii along the specified A, discarding sufficiently many initial blocks that every core has at least i+3 steps of margin within U. For nonexceptional arms take the whole arm as core. The root together with all the upward closures of cores is open inside U.

Grade each integer by its ordinary distance on its arm to its core. At each grade k all but finitely many principal upper sets based at that grade are contained in U: only finitely many arms can have exceptions by the margin bound, and there only finitely many finite blocks have insufficient margin since radii diverge.

Combine all those contained in U into one open set per grade, keeping the finitely many exceptional principal opens at that grade separately (each refines a cover member containing its base point). Include the root open just constructed. Intersecting grade sets have grades differing by at most two, and the root open meets only grades at most two. This gives a star-finite refinement as claimed.

**Informal check**

The continuum many countable arms give the stated cardinality. The free filter permits exclusion of infinitely many points on one arm or a point on each of countably many arms, and principal opens are finite, proving anticompactness. The root is incomparable to every integer. A self-map moving it restricts after retraction to the indicated fence, where order preservation prevents a jump from strictly above to strictly below the diagonal.

Continuity at the root then precludes avoiding a fixed point. Half-radius cores leave diverging margins within each exceptional arm and increasing margins across arms. Thus each grade has only finitely many exceptional principal opens, and incidence involves only nearby grades. Both the filter construction and the refinement require new arguments.

### O059

**Impossibility.** [Lean term for this direction](../terms/o052.md#o059).

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Rothberger](../../../content/properties/rothberger.md) · [Totally disconnected](../../../content/properties/totally-disconnected.md)

**Excluded**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

The isolated points must be finite. Otherwise a countable infinite set of them is both open and closed and supports an unbounded continuous function extended by zero. Remove the finitely many isolated points. If the remaining clopen space is nonempty, each nonempty clopen subset is nonsingleton and so admits a partition into two nonempty clopen pieces by total disconnectedness.

Iterating gives a continuous map with dense image in the Cantor space of binary sequences. The image is pseudocompact and hence compact as a metric space, so the map is onto. A clopen subspace inherits Rothberger by adding its complement to each cover member, and continuous images inherit it. But covers by cylinders of lengths n+2 allow one choice per round of total product measure at most one half. The remainder must thus be empty and the finite space is hereditarily Lindelöf.

**Informal check**

Countably many distinct isolated points would give an unbounded continuous function on a clopen discrete set, extendible by zero. Removing the finitely many isolated points leaves a clopen subspace without isolated points, still pseudocompact and Rothberger. If nonempty, its nonempty clopen parts are nonsingletons and can each be split by total disconnectedness.

The resulting binary map has dense image and pseudocompactness ensures the metric image is compact. The indicated cylinder covers defeat Rothberger on the full Cantor space since any selection has measure at most one half. Thus the space must be finite, contradicting the hereditary condition. The recursive clopen tree and image argument make this more than a short deduction.

### O064

**Example.** [Lean term for this direction](../terms/o052.md#o064).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Open components](../../../content/properties/open-components.md)

Let K be the Stone space of the complete regular open algebra of Cantor space. This is crowded, zero-dimensional, compact, extremally disconnected (joins give closures of unions of clopens), with countable pi-base from the cylinders. Every infinite subset has at least 2^continuum accumulation points.

Indeed choose points of it in disjoint clopens by successive splitting. Distinct free ultrafilters on those points give distinct limits in K, since complementary subfamilies of the clopens have disjoint closures. Use the classical cardinality of the free ultrafilters on the integers. In particular every nonempty open has that size or larger by taking a clopen inside.

For each finite partial binary function s on omega_1 choose a disjoint countable dense set D_s by meeting the pi-base. Starting with their union, at each stage adjoin one accumulation point outside all these D_s for every countably infinite subset so far. Iterate for omega_1 stages to give Y of size at most continuum.

Every countably infinite subset of Y has such an accumulation point in Y by regularity of omega_1. First refine the subspace topology on Y by taking as open all sets having relatively open trace in every countable subspace of the original topology. This is countably tight: the union of closures of countable parts of A is closed in the refinement, since any countable subset of this union lies in the original closure of a single countable part by taking a countable union of witnesses.

Countable subspace topologies remain unchanged, so each D_s stays dense and the accumulation witnesses persist. Tag members of D_s by s and all other points by the empty function. Further make open the sets of all points with tags extending s, for every s. At x the extra condition in a basic neighbourhood can always be taken to be extension of its own tag.

Thus countable tightness persists by applying it first to the part of A satisfying that condition. Accumulation witnesses have empty tag and retain their neighbourhoods, giving countable compactness in this T1 space. Any compact subset is compact in K and cannot be infinite by the cardinal bound on Y.

The space is ccc: from uncountably many basic opens thin to the same point of a fixed countable dense D_s in their first-refinement open parts, then to compatible finite tag requirements by the delta-system lemma. Their first-refinement intersections meet the dense set for the union tag, giving intersection in the final space.

Hence weakly Lindelöf by taking a maximal disjoint family of refining opens. No countable set is dense since a fresh ordinal outside its tag domains gives a missed nonempty open, so countable dense homogeneity is vacuous. Clopens of K still separate points and there are no isolated points by density of each D_s in the first refinement and the availability of many extensions. Thus components are not open.

**Informal check**

The disjoint clopens in the complete Stone space distinguish ultrafilter limits, giving the required cardinal lower bound for the closure of any infinite set. The recursion keeps size at most continuum and gives every countably infinite subset a cluster point outside the tagged dense sets. The first refinement preserves all countable traces, hence density of each countable dense set and these cluster points.

Unions of closures of countable parts are closed there by countable unions of witnesses. At the final refinement the tag condition at a point is one fixed neighbourhood restriction, preserving countable tightness and the empty-tag cluster points. Compact subsets would be closed in the Stone space, so are finite.

Compatible tags and a common first-refinement point give ccc, hence weak Lindelöfness. New tag domains defeat every countable dense candidate, making the homogeneity condition vacuous. Clopens separate points but no point is isolated, so components are not open. This uses several specialized constructions.

### O083

**Example.** [Lean term for this direction](../terms/o080.md#o083).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Totally separated](../../../content/properties/totally-separated.md) · [Weight at most $\mathfrak{c}$](../../../content/properties/weight-at-most-c.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

Construct X in ω₁ stages, with an injection into βℕ and a topology finer than its trace. Begin with the isolated integers. For each infinite subset of ℕ take two free ultrafilters on it, all choices distinct, labelling one H and one K. This gives stage one points in βℕ. At later stages, for every countably infinite subset of the earlier points, choose an infinite subsequence all of one type H, K or integer.

Give it a new accumulation point in βℕ, of the same type in the first two cases and of type H in the last case. At each step the accumulated set has cardinal at most c, and all choices of new points can be made distinct by the following fact. Every infinite subset of βℕ has 2^c accumulation points. Extract distinct points in disjoint clopen sets by successively splitting an infinite remainder into clopens keeping one part infinite and picking a point in the other.

Any two disjoint sublists of the extracted sequence are separated by a clopen set by taking the closure of a union of the clopens (βℕ is extremally disconnected). Thus all 2^c free ultrafilters on the sequence have distinct limits. The count of free ultrafilters follows e.g. from an independent family of size c on ℕ, obtained by testing each real's finite binary prefixes for membership in arbitrary sets of words of the given length, yielding every finite pattern infinitely often.

For every new point specify an ultrafilter on its chosen earlier sequence converging to it in βℕ, taking the assigned ultrafilter at stage one. Declare U open if at each of its noninteger points U contains an ultrafilter-large portion of that point's sequence. This defines a topology containing the trace of βℕ, so X is totally separated.

Closing a singleton under inclusion of the specified earlier sequences by countably many iterations gives a countable open neighbourhood. Thus tightness is countable and weight at most c by counting all subsets of these neighbourhoods. Every infinite sequence either repeats a point infinitely often or has an infinite distinct sublist bounded in stage, hence with a designated cluster point.

No compact subset is infinite since its image would be closed in βℕ and of size at least 2^c. The H and K labels give disjoint closed sets since each label only uses that label and integers as predecessors. They have no disjoint open neighbourhoods. The trace on ℕ of an open set containing H must be cofinite, since every infinite subset supports a stage one H ultrafilter.

The same holds for K. Finally the diagonal neighbourhood omitting H×K and K×H cannot admit a square root. Otherwise symmetrize that root by intersecting with its inverse, and the interiors of its images of H and K would be disjoint open neighbourhoods of the two sets.

**Informal check**

Disjoint clopen thinning and extremal disconnectedness separate the limits of different free ultrafilters, so there are enough fresh accumulation points and no infinite compact subspace of the resulting size. The predecessor rule gives finite intersections, includes the Stone trace and admits countable open neighbourhoods by iteration.

This proves total separation, tightness and the weight bound. Any countably infinite list is bounded in stage and receives a cluster point on an infinite sublist. The two colour classes are closed and both force cofinite traces on the integers. A symmetric square root would give disjoint open neighbourhoods, a contradiction. This uses substantial ultrafilter machinery.

## Proposed constructions

### A077

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely regular](../../../content/properties/completely-regular.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md)

**Excluded**  [Perfectly normal T₁](../../../content/properties/perfectly-normal-t1.md)

Let X consist of the finite subsets of [0,1], with basic cylinders prescribing their trace on any countable compact subset K of the interval. These cylinders form a clopen base separating points, hence X is completely regular Hausdorff. Each cylinder asks for finitely many positive coordinates and a disjoint compact set of negative coordinates.

Separate the two by a finite union of rational intervals containing all positives and no negatives. Conditions with the same separating set are finitely compatible by taking the union of their positives. This proves ccc. Any infinite subset of X uses infinitely many coordinates, so some countable compact K contains infinitely many of those coordinates by Bolzano–Weierstrass.

The discrete trace map on K then has infinite range on this subset, ruling out compactness. There is no countable dense subset since countably many finite sets miss a coordinate, so countable dense homogeneity holds vacuously. No singleton is Gδ since countably many cylinders can constrain only countably many coordinates.

For Lindelöfness of all finite powers use first the finer topology allowing any countable K. The one-point Lindelöfization of the discrete interval has a special point with cocountable neighbourhoods. Every finite power is Lindelöf by induction: after covering the all-special tuple by a basic box, its complement is covered by countably many lower-dimensional coordinate slices.

Finite unions of singleton supports (special point representing the empty set) give continuous maps of these powers onto bounded-size tuples of finite sets, since countably many coordinate restrictions pull back to open conditions. Thus every finite power of X is Lindelöf by countable unions. A k-cover is an ω-cover by anticompactness, and taking countable subcovers for the covers by powers of its members in each finite dimension gives a countable k-subcover.

### A082

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Limit point compact](../../../content/properties/limit-point-compact.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

Use the Stone space βD of an uncountable discrete D of size ℵ1 and its subspace Y of free ultrafilters supported on countable subsets. Its countable-support clopens A\* for countably infinite A form a base of size at most the continuum. Any sequence in Y lies in a single such compact clopen by taking the union of supports.

Start with two points of every nonempty basic clopen and recursively over ω1 stages add a cluster point in Y for each sequence in the current set. The resulting X has size at most the continuum since c^ℵ0 = c, and is countably compact since the stages of a sequence are bounded. It has no isolated points and is functionally Hausdorff by clopens.

Every infinite compact subspace of βD has size at least 2^c. Indeed select countably many distinct points with disjoint ambient basic clopen neighbourhoods by repeatedly splitting an infinite part, then the closure of those points maps onto βN by extending the function D to N labelling the corresponding disjoint subsets.

This uses the standard size of βN (also obtained by extending all choices on an independent family of c subsets of N). So X is anticompact. The cover by countable-support clopens has no countable dense subfamily of members, since the union of countably many supports misses a countably infinite subset whose corresponding clopen meets X.

### A112

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Has closed retracts](../../../content/properties/closed-retracts.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md)

Fix a free ultrafilter p in βN. Build Y inside βN minus p starting with N and adjoining over ω1 stages a cluster point different from p for every sequence in the current stage. This is possible since a sequence either repeats a value infinitely or has infinite range, from which one can select infinitely many points with pairwise disjoint basic clopen neighbourhoods by successive splitting.

Unions of the respective disjoint subsets of N for even and odd indices give disjoint clopens containing those halves, yielding distinct cluster points. The union Y is countably compact by boundedness of countable sets of stages and has size at most c since c^ℵ0 = c. Add p, giving it neighbourhood base {p} ∪ A for A in p, and keep Y open with its old topology.

This refines the subspace topology, so X is Hausdorff and retracts are closed. It stays countably compact since a sequence either repeats p infinitely or has a subsequence in Y. Every infinite compact subset of βN has size at least 2^c: choose disjoint clopen neighbourhoods of a sequence as before, and label their traces on N by indices to get an extension to βN mapping the compact set onto βN, whose cardinality is 2^c.

Hence X is anticompact. N is dense and consists of isolated points. For each A in N's power set its closure in X is the original clopen trace, still clopen by the neighbourhood rule. Hence closures of opens are open by density. The closed sets {p} and Y minus N cannot be separated: each A in p is infinite and has a free cluster point in Y by countable compactness. This violates pseudonormality.

### B113

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Ultranormal](../../../content/properties/ultranormal.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

Use Moore's oscillation theorem from the construction of an L-space, in the following special case. There is osc:[ω₁]^2→ℕ such that given an uncountable pairwise disjoint family of k-sets a of countable ordinals, an uncountable set B of ordinals and finite m, one can find a and β_j in B above max a for j&lt;m with osc(a_i,β_j)=osc(a_i,β_0)+j simultaneously for all i&lt;k (in increasing enumerations).

Choose ω₁ circle rotations z_ξ rationally independent in the sense that every finite distinct tuple generates a dense cyclic subgroup, by choosing arguments independent over the rationals together with 1. For ξ&lt;β define a binary coordinate c_ξ(β) by which half-circle contains z_ξ raised to osc(ξ,β). For any fixed k-bit pattern and families as in the theorem there is an a and β in B above it realizing that pattern.

Indeed the target product of open half-circles is hit by some initial finite number of iterates of the tuple of rotations from every starting point by density and compactness. Thin to uncountably many a with a common finite bound, then apply the theorem.

For β≤ξ prescribe c_ξ(β) freely. For every pair α≤δ&lt;ω₁ allocate a separate ξ≥δ and prescribe that on [0,δ] this coordinate singles out α by value 1. This is possible recursively because earlier allocations are countable. For any other unprescribed entries put zero. Give ω₁ the topology induced by these binary coordinates.

It is Hausdorff with a clopen base, and every countable set is bounded and closed by the prescribed coordinates. It is hereditarily Lindelöf. Otherwise take an ω₁-sequence of distinct points x_i with basic neighbourhoods missing every later point by recursion on an open cover of a subspace. Thin the finite supports to a Δ-system, with root values fixed and the disjoint petals of one finite size and one pattern.

Empty petals are impossible. Pass to uncountably many indices with each point and petal lying strictly above all points and petals of earlier chosen indices, discarding the bounded exceptions at each step. Apply the derived pattern property to the petals and the set of chosen points, first thinning to ensure the later point is from a later index (for example use petals at alternating positions and points at the intervening positions).

The later point then belongs to the corresponding earlier neighbourhood, impossible. Thus spread is countable. Remove all isolated points, of which there are at most countably many, leaving an uncountable open subspace with no isolated point since countable sets are closed. Countable sets remain closed there, so the topology is not cofinite. Lindelöfness and a clopen base give ultranormality by covering with clopens missing one or the other of two disjoint closed sets, taking a countable subcover, disjointifying in order and collecting pieces meeting the first set.

### D001

**Proposed construction.**

**Required**  [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Cardinality less than $\mathfrak{c}$](../../../content/properties/cardinality-less-than-c.md)

Here is a construction of a completely normal, perfectly normal ccc space of size continuum. Write κ for the continuum and use the nonzero finite-support vectors over F₂ on κ as points. Arrange them in levels D_m of size κ, with extra finite data specified below. Put C_n equal to the first n+1 levels.

Give the space the initial topology of the following binary tests. Each test type t has a compact zero-dimensional parameter space K_t of weight at most κ and a value e_t(y,p) continuous in p at each fixed point y. The initial type has parameters 2^κ and tests the dot product with y modulo two. This separates points.

Add all finite-depth types recursively, countably many in total. A new type specifies n and a finite list of earlier types b with prescribed bits (the list may be empty). A parameter consists of F⊂C_n and, for each z in C_n, a tuple p_z of parameters for that list. This is the compact product 2^{C_n} times the C_n-th power of the finite product of the earlier K_b.

Say y passes z's list when its earlier tests at the tuple p_z give the prescribed bits. At y in C_n the new bit is 1 exactly when y belongs to F and passes its own list. At y outside C_n it is 1 exactly when h_t(y)(p)=1 and y passes the list of some z in T_t(y) intersect F. Here T_t(y) is a finite subset of C_n and h_t(y) is any continuous binary function on K_t.

These rules are continuous in the parameter by finite testing. Use the extra data to realize in every level all specifications of T and h on finitely many types simultaneously, with vectors dense for the dot-product tests for each specification. This is possible as follows. First use abstract level sets of size κ to define the parameter spaces.

There are only κ many specifications, as clopens of compact spaces of weight κ are finite unions from a base of size κ. Partition κ into κ cofinal sets of size κ indexed by a level and a specification, and assign vectors by their maximum support index, identifying each resulting level with its abstract set by a bijection.

Unspecified data can be empty or zero. Each such class meets any consistent finite dot-product conditions. In fact for the associated finite-dimensional map, beyond finitely many exceptional indices every coordinate's image is in the span of the earlier ones, so the kernel contains vectors of every sufficiently large maximum index. Add one to any solution.

To see ccc, take a nonempty basic condition and a point y witnessing it. Record its finitely many dot-product constraints. For every other test parameter required to be 0, prescribe h=0 there for future high-level realizations. For each required 1 prescribe h=1 there, choose a witnessing z (y itself in the low-level case), require T to contain z, and recursively record the lower-level constraints from z's list witnessed by y.

This terminates by finite depth. Bit requirements at any identical test parameter are consistent. Write dot-product parameters in a fixed algebraic basis of the vector space 2^κ and prescribe the finitely many basis bits according to y. In an uncountable family two resulting finite bit patterns on basis elements and other test parameters are compatible by the Δ-system lemma.

All target inclusion requirements combine by finite union. Each compatible finite pattern on one K_t extends to a continuous binary h by zero dimensionality, and the basis bits are solvable by linear independence. Taking a level above all thresholds, the data realization gives a point satisfying both original conditions by induction. Thus ccc holds, which gives weak Lindelöfness by a maximal disjoint open refinement. The same argument for one condition gives witnesses in arbitrarily high levels, hence no isolated points.

The empty-list tests on C_n give arbitrary traces on C_n, and using larger levels separates any outside point from C_n. Each C_n is therefore closed discrete. Every subset is Fσ. More strongly any subset A inside an open U is covered by countably many clopens inside U. For each x in A choose a finite basic condition inside U at x.

Group x by level n and by its finite list of types and bits, keeping the parameter choices p_x. In the new type for that group take F to be the group and use these p_x, completing other tuples arbitrarily. The positive test set contains the group and lies in U by the passing rule. For separated A,B apply this to A inside the complement of the closure of B and conversely. From each covering clopen subtract the finitely many earlier opposite clopens in a common enumeration. The two resulting unions separate them. This proves complete and perfect normality.

No injective sequence converges since a linearly independent subsequence admits a functional alternating on it. Hausdorffness then gives sequential discreteness. For x in cl(A) outside A, enumerate all finite type lists. At stage n address each of the first n lists. For a list, the compact product of its parameters is covered by the clopen conditions that a point a in A agrees with x on all listed tests, as a varies outside previously used finite blocks.

This follows by closure and T₁. Take finite witnesses by compactness, combining them into the next finite block. These disjoint blocks meet every neighbourhood eventually. In particular putting A equal to the complement of a point gives a countable nonclosed set. Finally compact sets are finite. The compact set inherits the countable union of closed discrete layers, each meeting it finitely by compactness.

It is therefore countable compact Hausdorff, hence metrizable by selecting countably many separating neighbourhood pairs and compactness. Sequential discreteness now gives finiteness. The singleton families of the C_n form a σ-locally finite k-network.

Related arguments include [D014](compacta.md#d014).

### D014

**Proposed construction.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

Here is a construction of a completely normal, perfectly normal ccc space of size continuum. Write κ for the continuum and use the nonzero finite-support vectors over F₂ on κ as points. Arrange them in levels D_m of size κ, with extra finite data specified below. Put C_n equal to the first n+1 levels.

Give the space the initial topology of the following binary tests. Each test type t has a compact zero-dimensional parameter space K_t of weight at most κ and a value e_t(y,p) continuous in p at each fixed point y. The initial type has parameters 2^κ and tests the dot product with y modulo two. This separates points.

Add all finite-depth types recursively, countably many in total. A new type specifies n and a finite list of earlier types b with prescribed bits (the list may be empty). A parameter consists of F⊂C_n and, for each z in C_n, a tuple p_z of parameters for that list. This is the compact product 2^{C_n} times the C_n-th power of the finite product of the earlier K_b.

Say y passes z's list when its earlier tests at the tuple p_z give the prescribed bits. At y in C_n the new bit is 1 exactly when y belongs to F and passes its own list. At y outside C_n it is 1 exactly when h_t(y)(p)=1 and y passes the list of some z in T_t(y) intersect F. Here T_t(y) is a finite subset of C_n and h_t(y) is any continuous binary function on K_t.

These rules are continuous in the parameter by finite testing. Use the extra data to realize in every level all specifications of T and h on finitely many types simultaneously, with vectors dense for the dot-product tests for each specification. This is possible as follows. First use abstract level sets of size κ to define the parameter spaces.

There are only κ many specifications, as clopens of compact spaces of weight κ are finite unions from a base of size κ. Partition κ into κ cofinal sets of size κ indexed by a level and a specification, and assign vectors by their maximum support index, identifying each resulting level with its abstract set by a bijection.

Unspecified data can be empty or zero. Each such class meets any consistent finite dot-product conditions. In fact for the associated finite-dimensional map, beyond finitely many exceptional indices every coordinate's image is in the span of the earlier ones, so the kernel contains vectors of every sufficiently large maximum index. Add one to any solution.

To see ccc, take a nonempty basic condition and a point y witnessing it. Record its finitely many dot-product constraints. For every other test parameter required to be 0, prescribe h=0 there for future high-level realizations. For each required 1 prescribe h=1 there, choose a witnessing z (y itself in the low-level case), require T to contain z, and recursively record the lower-level constraints from z's list witnessed by y.

This terminates by finite depth. Bit requirements at any identical test parameter are consistent. Write dot-product parameters in a fixed algebraic basis of the vector space 2^κ and prescribe the finitely many basis bits according to y. In an uncountable family two resulting finite bit patterns on basis elements and other test parameters are compatible by the Δ-system lemma.

All target inclusion requirements combine by finite union. Each compatible finite pattern on one K_t extends to a continuous binary h by zero dimensionality, and the basis bits are solvable by linear independence. Taking a level above all thresholds, the data realization gives a point satisfying both original conditions by induction. Thus ccc holds, which gives weak Lindelöfness by a maximal disjoint open refinement. The same argument for one condition gives witnesses in arbitrarily high levels, hence no isolated points.

The empty-list tests on C_n give arbitrary traces on C_n, and using larger levels separates any outside point from C_n. Each C_n is therefore closed discrete. Every subset is Fσ. More strongly any subset A inside an open U is covered by countably many clopens inside U. For each x in A choose a finite basic condition inside U at x.

Group x by level n and by its finite list of types and bits, keeping the parameter choices p_x. In the new type for that group take F to be the group and use these p_x, completing other tuples arbitrarily. The positive test set contains the group and lies in U by the passing rule. For separated A,B apply this to A inside the complement of the closure of B and conversely. From each covering clopen subtract the finitely many earlier opposite clopens in a common enumeration. The two resulting unions separate them. This proves complete and perfect normality.

No injective sequence converges since a linearly independent subsequence admits a functional alternating on it. Hausdorffness then gives sequential discreteness. For x in cl(A) outside A, enumerate all finite type lists. At stage n address each of the first n lists. For a list, the compact product of its parameters is covered by the clopen conditions that a point a in A agrees with x on all listed tests, as a varies outside previously used finite blocks.

This follows by closure and T₁. Take finite witnesses by compactness, combining them into the next finite block. These disjoint blocks meet every neighbourhood eventually. In particular putting A equal to the complement of a point gives a countable nonclosed set. Finally compact sets are finite. The compact set inherits the countable union of closed discrete layers, each meeting it finitely by compactness.

It is therefore countable compact Hausdorff, hence metrizable by selecting countably many separating neighbourhood pairs and compactness. Sequential discreteness now gives finiteness. The singleton families of the C_n form a σ-locally finite k-network.

Related arguments include [D001](compacta.md#d001).

### E016

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Functionally countable](../../../content/properties/functionally-countable.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

Use Moore's oscillation construction for the L-space. I use its basic simultaneous approximation theorem. There are circle values w(beta,xi) for xi &lt; beta &lt; omega-one such that, for any uncountable pairwise disjoint family of k-element coordinate sets and any uncountable set of row ordinals, one can find a coordinate set a and a row beta above it with w(beta,a(i)) in arbitrarily prescribed nonempty open arcs for all i &lt; k.

This is the single-row case of the oscillation theorem, using the independent circle rotations. Also only countably many distinct initial restrictions to xi &lt; delta occur among beta at least delta, for each countable delta. To recall the latter fact, the standard values are z_xi to the power osc(xi,beta)+1, with oscillation computed by comparing the coherent finite-to-one functions e_xi and e_beta along the finite lower trace L(xi,beta).

At a limit delta and beta above it, sufficiently near delta from below the trace is the ordered concatenation of L(delta,beta) and L(xi,delta), by stabilization of the finite walk to delta and the cofinal growth of the minimum lower trace to delta. There are countably many choices for the first finite trace and for e_beta restricted to delta since this differs only finitely from e_delta.

These determine the oscillation values on that final segment. The rest is countable by induction on delta, allowing countably many cutoffs. At successor stages one adds just one coordinate with countably many possible powers. These are the ordinary lower-triangle values of Moore's construction. Fill in all remaining entries xi at least beta of each row arbitrarily as specified below, and give the resulting set of rows the subspace topology of the circle cube.

The space is hereditarily Lindelöf. Otherwise an uncountable right-separated sequence exists by successively choosing points outside the earlier members of a cover without countable subcover. Choose separating basic cylinders for its terms and thin to a delta-system of finite supports with the same restrictions on the root and the same ordered list of arcs on the petals, using a countable arc base.

If petals are empty this is impossible. Otherwise thin so each next row ordinal is larger than all earlier petal coordinates and each new petal lies above all earlier row ordinals, possible by disjointness. The approximation theorem applied to the petals and rows gives a hit, but could a row hit its own petal?

To preclude this, use the petals of one uncountable subsequence and rows of a disjoint uncountable subsequence. The hit must then be by a later row, a contradiction. Use distinct reserved columns xi at least delta, one for each pair (delta,beta) with beta below the countable ordinal delta, to isolate row beta among the first delta rows, by giving it value 1 and the other early rows value -1.

Such reservations can be made recursively with unboundedly many columns left aside. Hence every countable subset is closed and discrete by applying the reservation also to a proposed exterior point. Every countable set of coordinates has only countably many row patterns, by boundedness and the initial restriction property.

Every continuous map into a second countable metric space depends on countably many coordinates. For each inverse image of a base open use hereditary Lindelöfness to cover it by countably many subordinate cylinders, and collect their coordinates. Thus all such maps have countable range. Take the disjoint sum of two versions of this space.

The reserved isolating columns have identical entries in both versions. Additionally reserve a different column xi_beta at least beta for each row beta where the two versions have different values on beta and equal values on all other rows. All these changes are in the freely assignable triangle. The finite sum is hereditarily Lindelöf, hence ccc, and functionally countable.

Each countably compact subspace is finite since an infinite one would contain a countably infinite closed discrete set, so it is strongly KC and has no convergent injection. The space is zero-dimensional since each coordinate has countable range and admits a clopen base there. Countable clopen refinements of covers disjointify by subtracting preceding members, hence disjoint closed pairs are separated by clopen partitions, giving weak infinite dimensionality with empty partition sets.

In the product of the two summands the set of matched pairs of rows is closed by equality on all the common isolating coordinates, and each pair is isolated in that set by the open inequality on xi_beta. Thus the square is not Lindelöf. But k-Rothberger would imply that the square is Lindelöf. Given a cover of the square, take all open V whose square admits a finite subcover from it.

Each finite set lies in such a V, by taking sufficiently small open rectangles at the finitely many pairs and intersecting the required neighbourhoods of each point. If X itself is not such a V these form a k-cover, since compact sets are finite. Repeating that cover gives countably many V covering all pairs within their squares, a contradiction.

Related arguments include [E094](diagonal.md#e094).

### E027

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Normal](../../../content/properties/normal.md) · [Second category](../../../content/properties/second-category.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

Let D have size c and X=D^N, so |X|=c. Choose disjoint sets T_x ⊂ D of size c for x∈X. Write [s] for sequences extending a finite string s. Basic neighbourhoods of x consist of x together with all cylinders [x|n followed by a] for n≥m and a∈T_x outside a countable set E and different from x(n). These form bases since intersections at x use the larger m and union of the exceptions, and every other included point lies in a full cylinder, which is open by increasing m.

No point is isolated, and at x one can exclude a given countable set missing x by forbidding its first differing letters. For disjoint closed A,B choose at each centre in either a basic neighbourhood missing the opposite set. Two such neighbourhoods from opposite sides cannot meet. If a point of intersection differs first from the centres at different indices, the earlier differing cylinder contains the other centre.

At equal indices its letter would belong to two disjoint T sets. Meeting at a centre was already excluded. Thus the unions separate the closed sets. Every nonempty open contains a cylinder, so for countably many dense opens one can nest cylinders of strictly increasing lengths successively inside them, producing a point in the intersection. Finally identify D bijectively with the reals. The usual separable metrizable product topology on R^N is coarser since all cylinders are open.

### E045

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md)

Use the following one-column consequence of J. T. Moore’s oscillation theorem. There is c:[ω₁]²→2 such that given uncountably many pairwise disjoint increasing k-tuples a, an uncountable B⊂ω₁, and prescribed bits i_j, some a and β∈B above a satisfy c(a_j,β)=i_j for all j. Indeed use the sign of the real part of z_α raised to osc(α,β)+1, with the z_α rationally independent rotations.

For each tuple of rotations, Kronecker density and compactness of the torus give a finite length hitting the prescribed product of open semicircles from every initial phase. Thin to uncountably many tuples with the same length. Moore’s theorem gives a tuple and that many β in B for which all the oscillation counts advance by one at each step.

This yields the required bits. Use points x_β,y_β for β&lt;ω₁ and binary coordinates f_α, both values equal to c(α,β) for β&gt;α. Partition the rows into two unbounded sets. On the first, assign for every ξ unboundedly many rows α≥ξ on which, for β≤α, both values are the indicator of β=ξ. On the second choose a distinct row d(ξ)≥ξ for each ξ and set the values for β≤d(ξ) to zero except for a one on y_ξ.

Use zero for any remaining unspecified values. The coordinate topology is zero-dimensional Hausdorff and all countable sets are closed, since late indicator rows separate a point from any countable set of other indices and the row d separates twins. It is hereditarily Lindelöf. Otherwise there is a right-separated ω₁-sequence, with each term having a finite coordinate cylinder excluding all later terms, by choosing successively uncovered points of a subspace cover without countable subcover.

Thin the supports to a Δ-system with common bits on the root and a fixed sequence of bits on the ordered petals. The petals can be assumed nonempty since otherwise the same cylinder recurs. Thin further so each later point index is larger than all earlier supports, and later petals are above all earlier point indices, using disjointness of the petals.

The coloring applied to these petals and the point indices of a disjoint uncountable subsequence (take petals only from the other subsequence) puts a later point inside an earlier cylinder, a contradiction. Here one thins to distinct point indices since there are only two points per index. Lindelöfness of every subspace implies ccc.

Every compact subset is finite since an infinite one would contain a countably infinite closed discrete subset. Every subspace is zero-dimensional Lindelöf, so its covers admit countable clopen refinements and hence disjoint clopen refinements by successive differences. These yield point-star refinements, and applied to a cover by neighbourhoods meeting at most one member of a discrete closed family give disjoint open expansions by grouping the pieces.

Every open set depends on countably many rows by hereditary Lindelöfness and the cylinder base. Thus every Gδ does too, whereas the set of all x_β distinguishes twins for every β and needs every row d(β).

Related arguments include [E013](symmetry.md#e013), [E022](paths.md#e022), [E043](remainders.md#e043), [E078](star.md#e078).

### E108

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md)

Use Moore's oscillation theorem on ω₁. In the one-column case it gives an integer-valued osc(ξ,β), ξ&lt;β, such that for uncountably many pairwise disjoint k-element sets a (as a family), an uncountable set of column indices B, and any positive n, one can find a from that family and n columns β_m in B above a with osc(ξ,β_m)=osc(ξ,β_0)+m for ξ in a and 0≤m&lt;n.

This gives a binary matrix c(ξ,β) attaining any prescribed k-bit row pattern on some such a and some β in B. Indeed choose reals r_ξ rationally independent together with 1, and use the bit for which half of the circle contains osc(ξ,β)r_ξ modulo 1. For each a, finitely many initial multiples of the vector of r's meet the prescribed open half-box from any starting point by Kronecker density and compactness.

Thin the family to have the same finite bound n, then apply the theorem. Construct points x_{β,i} in 2^ω₁, β&lt;ω₁, i=0,1, with lower coordinates ξ&lt;β equal to c(ξ,β). On the remaining coordinates arrange that every bounded initial group of points is discrete with distinct points. For each countable ordinal δ and each labelled point with β≤δ reserve a distinct coordinate above δ (recursively over ω₁ tasks), giving that point bit 1 and all the others with β≤δ bit 0.

Fill unused entries arbitrarily. Their union Y is hereditarily Lindelöf. Otherwise recursively select ω₁ points with basic neighbourhoods excluding every later point from a subspace cover with no countable subcover. Thin to increasing distinct β's and a Δ-system of finite coordinate sets with common bits on the root and common ordered bit pattern on the petals.

Empty petals already contradict separation. Otherwise thin further so that each successive petal and point index exceed all earlier petals and indices. The matrix property on these petals and the set of indices of the selected points gives a later point satisfying an earlier petal and also the common root.

Here one may ensure strict lateness by taking petals at even stages and column indices at intervening odd stages, so a column above a petal cannot come from its own stage. This contradicts separation. Every countable subset is closed because, together with any extra point, it lies in a bounded discrete initial group.

Take X=Y. Countable spread follows from hereditary Lindelöfness. Any two disjoint closed sets have clopen separation. Cover by clopen cylinders missing one or the other, choose a countable subcover and disjointify in order by removing the finitely many earlier sets at each step. The resulting partition has clopen unions, giving the separator and allowing empty partitions between every requested pair.

Every open set depends on countably many coordinates, by taking a countable cover of it by basic cylinders. The same holds for every Gδ, so it cannot separate the two points with index β above all these coordinates. Thus the set of points labelled 0 is not Gδ.

Related arguments include [E105](omega-selection.md#e105).

### F013

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Cardinality less than $\mathfrak{c}$](../../../content/properties/cardinality-less-than-c.md)

Let I have size c. Give the Boolean group X of finite subsets of I the topology induced by all parity maps F↦|F∩A| mod 2 for countable A⊆I into discrete two-point groups. These separate points. Taking a vector-space basis of the space of countably supported tests over F₂ gives the same topology, and the image is dense in the corresponding Cantor cube: any finite list of independent tests is jointly onto by linear algebra.

Thus X is Tychonoff and ccc by the cube's ccc (the finite-support Δ-system argument) and density. The cardinality is c, and no countable subset is dense since its supports miss an index detected by a singleton test. Countable dense homogeneity is therefore vacuous. There is no injective convergent sequence: translate its proposed limit to zero and choose a linearly independent subsequence, possible since finite spans are finite.

All terms have support inside one countable J. A functional on the finite-subset group of J taking 1 on the independent subsequence exists by basis extension and is a countably supported parity test, a contradiction. Any infinite compact subset would have an infinite sequence of distinct elements supported on a countable J.

Its compact intersection with the closed subgroup supported on J is infinite and metrizable since the singleton tests on J separate points and give a continuous injection from that compactum into a metric cube. This would yield a converging injective sequence. Finally E={∅}∪{{i}:i∈I} is a continuous image of the one-point Lindelöfification of discrete I since each test uses only countably many indices.

That domain is a Lindelöf P-space and so are its finite powers: the projection of an open cover can be handled by covering each vertical slice countably and intersecting the corresponding countably many horizontal neighbourhoods, then applying Lindelöfness horizontally. Finite powers X^m are countable unions of continuous images of such powers by summation.

For each sequence of open covers, each such image admits a countable cover by pieces lying in a single member of every respective cover: on the domain take the open intersections of chosen covering sets over all innings at each point, and extract countably many. Enumerate the resulting pieces from all images and at inning n cover the first n with finitely many choices. Each point belongs eventually, and if the covers lack finite subcovers then all selected unions are proper, so infinitely many distinct unions must occur.

### F092

**Proposed construction.**

**Required**  [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Ultranormal](../../../content/properties/ultranormal.md) · [Weakly compact-bounded](../../../content/properties/weakly-compact-bounded.md)

**Excluded**  [Pointwise countable type](../../../content/properties/pointwise-countable-type.md)

Put λ=2^c and let I have size greater than λ and let L be the Stone space of the Boolean algebra of all subsets of 2^I depending on countably many coordinates, with arbitrary dependence allowed. This algebra is closed under countable unions. There is no injective convergent sequence in L: a subsequence would admit pairwise disjoint clopen neighbourhoods by successively shrinking about its limit, and the Boolean union of the even-indexed elements gives a clopen containing the even terms and missing the odd ones.

Thus all convergent sequences are eventually constant. For A⊆I let r_A be the continuous idempotent on L induced by setting coordinates outside A to zero, that is, by the inverse-image Boolean homomorphism for that operation. Its compact image L_A increases with A. Put X=⋃{L_A: |A|≤λ}, dense in L since each nonempty basic clopen has a principal witness of countable support.

Every sequence in X lies in a compact L_A by taking the union of its supports, so choosing one point per open set proves weak compact-boundedness. Suppose disjoint closed F,G in X have a common ambient closure point b. Build increasing coordinate sets A_ξ of size ≤λ through ω₁ stages. For each basic clopen at b depending on countably many coordinates of A_ξ, choose one witness from each of F,G and include their supports at the next stage.

There are at most 2^c possible subsets per countable coordinate set and λ^ω=λ, so the recursion is possible, with unions at limits. For A the final union, every countable subset occurs at a bounded stage. Thus r_A(b) belongs to the closures of both F and G: for any clopen neighbourhood of r_A(b), its preimage under r_A is a clopen at b supported on countably many coordinates of A, and its two chosen witnesses are fixed by r_A.

This contradicts r_A(b)∈X and relative closedness. Hence ambient closures are disjoint and compact zero-dimensionality gives a clopen separator. Finally a nonempty compact C of countable character would be a Gδ in L: lift a countable base of open neighbourhoods to L, and for each point off C choose a neighbourhood with closure disjoint from C.

A lift refining the complement of that closure on X misses this neighbourhood by density. But any nonempty Gδ contains a countable intersection of basic clopens through a point. Their countable coordinate support leaves all outside coordinates free to be 1 simultaneously, by extending the family with these one-coordinate tests using the finite intersection property. The resulting point lies in no L_A of size bound λ, impossible.

### F112

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Weakly compact-bounded](../../../content/properties/weakly-compact-bounded.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

Take disjoint copies Y,D of [0,1]. Start with the countably based topology on X=Y∪D having nonempty opens D∪U for U relatively open in Y, including U empty. Allow deletion of countable sets from these opens. All countable sets are closed, and every countable list of nonempty open sets has a common point in D, so a singleton witnesses weak compact-boundedness.

To verify Lindelöfness of X^N, refine a cover to cylinders using original basic opens minus countable exceptions on a finite coordinate set. Starting with an empty countable list E of exceptions, for every finite coordinate pattern of original basic opens and every partial assignment of those coordinates to elements of E, choose one cylinder of this pattern allowing the assigned values if possible.

Add all exceptions used by these countably many cylinders to E and repeat ω times. Given a point and a cylinder originally covering it, use its pattern and assign the coordinates whose values belong to the final E. This finite assignment is available at some stage, so the corresponding chosen cylinder covers the point, since all other values avoid every chosen exception.

For failure of δ take all D∪U with U open in Y of Lebesgue measure less than 1/2. They form an ω-cover. Sets whose Y-trace is measurable of measure at most 1/2 form a family containing this cover and closed under sequential lower limits by Fatou's lemma, and it omits X.

## Proposed obstructions

### A023

**Proposed obstruction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Paracompact](../../../content/properties/paracompact.md)

**Excluded**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md)

Every subspace is Lindelöf. Otherwise recursively choose ω₁ points outside the earlier chosen covering opens, with an open from the offending subspace cover at each point. Deleting earlier points from its open is allowed since they are countable and closed, making this an uncountable discrete set. Each x has only finitely many other points that cannot be separated from it by disjoint neighborhoods.

Indeed a countably infinite set D of such points would be closed discrete. Refine the cover by X minus D and opens isolating each member in D to a locally finite open cover. Distinct members are required at the points of D, all meeting every neighborhood of x, a contradiction. Now cover the points separable from x by their opens disjoint from corresponding opens at x and take a countable subcover of that subspace.

The corresponding neighborhoods of x together with complements of the finitely many inseparable singletons intersect in {x}. Write these as U_n(x). If the size exceeds continuum, well-order a subset of size c⁺ and color each ordered earlier-later pair x&lt;y by indices (n,m) with y outside U_n(x) and x outside U_m(y). The Erdős–Rado partition theorem (2^ℵ₀)⁺→(ℵ₁)²_{ℵ₀} gives an uncountable homogeneous set, discrete by U_n(x)∩U_m(x) at its points, impossible.

### F047

**Proposed obstruction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [$G_\delta$ space](../../../content/properties/gdelta-space.md)

For a closed F and each x outside F choose an open U_x about x whose closure misses F, using T₁ from countable sets closed and normality from collectionwise normality. If no countable subfamily covers the complement of F, choose x_α for α&lt;ω₁ successively outside all earlier U_x and outside F. Each U_{x_α} minus the countable closed set of earlier points isolates x_α in this uncountable subspace, contradicting countable spread. Hence countably many of the closures cover exactly the complement of F, making F a Gδ.

## Partial results and failed approaches

### A013

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Baire](../../../content/properties/baire.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Cardinality less than $\mathfrak{c}$](../../../content/properties/cardinality-less-than-c.md)

One can choose a single point per fiber of the Stone space of regular opens of the Cantor set over the Cantor set. The resulting dense transversal is extremally disconnected, has a countable π-base from the original clopens and maps continuously and bijectively onto Cantor space. It is Baire because dense opens contain the lifts of dense opens of Cantor space (every nonempty basic Stone clopen contains a full lift of an ordinary nonempty clopen).

Compact sets would embed metrically and must be finite, since disjoint alternating clopen annuli preclude any injective convergent sequence. This gives the size, point and chain conditions. But weak infinite-dimensionality already requires normality by repeating a disjoint closed pair. The choice of representatives can produce a relatively closed discrete set of continuum size, obstructing normality by separability. I do not know how to ensure the partition condition.

### A036

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality equal to $2^{\mathfrak c}$](../../../content/properties/cardinality-2-to-c.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

The ordinary recursion adjoining a cluster point of every sequence in a small dense subset of βN for ω1 stages gives a countably compact Hausdorff space of size at most c with no infinite compact subsets. Here one uses that any infinite compact subset of βN contains a copy of βN by separating a countable discrete sequence with clopens.

Enlarging the recursion to size 2^c loses the cardinality obstruction to infinite compact subsets. More seriously I cannot make the recursion ensure that disjoint closed sets have disjoint neighbourhoods. Compactness of the ambient space does not give normality of its arbitrary subspaces.

### A078

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Separable](../../../content/properties/separable.md)

In the regular Hausdorff case a set relatively compact in the cover sense has compact closure: shrink the members of a cover of the closure locally using regularity, add the complement of the closure and use the finite covering property followed by taking closures. Nonseparability would then require a nonseparable compact hereditarily collectionwise normal space without nontrivial convergent sequences.

Familiar compact spaces without sequences such as βN fail hereditary normality (free ultrafilters on single rows and on transversals of a countable grid cannot be separated). I could neither produce the required compact example nor reduce the stated case without separation axioms to a contradiction.

### A089

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

**Excluded**  [Countable spread](../../../content/properties/countable-spread.md)

T1 follows by taking sections of the diagonal representation. Hence collectionwise normality and ccc give countable extent by expanding any closed discrete set. A conditional approach under CH uses an uncountable dense subset X of the Stone space of regular opens of Cantor space meeting every nowhere dense closed set countably and each nonempty open uncountably.

This can be made by avoiding earlier tasks at each countable stage, since closed nowhere dense sets have a cofinal family coded by unions of a countable π-base. Then X is extremally disconnected, hereditarily Lindelöf by covering densely and handling countable boundaries, and anticompact (compact subspaces have Gδ points and are first countable, but no injective convergent sequence is possible).

Choose disjoint countable dense sets D_n in X, another countable dense set E, and put D=⋃D_n, A=X minus (D∪E). In X×2^A take (a,e_a) for a in A, (x,0) for x in E, and (x,v_n) for x in D_n, with the e_a unit vectors and the v_n dense in the cube (possible by |A|≤c). This is ccc by the countable dense lifted D, anticompact by projection, and Lindelöf since covering the E copy by countably many basic boxes covers all but countably many a by density, the boundary property and finite cube supports.

Hence it is collectionwise normal. The A points are discrete, and one can require X's projection to Cantor space injective at construction by avoiding countably many earlier nowhere dense fibres, giving a Gδ diagonal. I lack an unconditional decision or a model of nonexistence.

### B009

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countably compact](../../../content/properties/countably-compact.md) · [$G_\delta$ space](../../../content/properties/gdelta-space.md)

**Excluded**  [Collectionwise Hausdorff](../../../content/properties/collectionwise-hausdorff.md)

Under CH I can index free ultrafilters u_i on countably infinite bounded subsets of omega_1, one supported by each such subset, at distinct stages i beyond their supports. At a point b use as basic neighbourhoods the subsets of [0,b] containing b and large for every assigned u_i with i&lt;b. This is a base since restriction to [0,a] for a&lt;b preserves all earlier requirements at a.

The topology is T1 and any two sufficiently late points have intersecting neighbourhoods because they share an ultrafilter requirement. Every unbounded open set is cofinite by the enumeration. Countably many bounded opens cannot cover, so countable compactness follows. Every bounded open is countable hence F-sigma.

Any cofinite open contains a closed tail with countable remainder, giving the G-delta condition. Compact subsets are bounded by the initial segment cover, and every infinite bounded set has an infinite subset small for all the countably many relevant ultrafilters, by using an uncountable almost disjoint family on the set. This subset is relatively closed discrete, contradicting compactness. The issue is how to handle more than omega_1 countable subsets without losing the thinning property, or prove a converse consistency statement.

### B045

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Cozero complemented](../../../content/properties/cozero-complemented.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Cardinality less than $2^{\mathfrak c}$](../../../content/properties/cardinality-less-than-2-to-c.md)

Anticompactness makes k-covers precisely ω-covers. A one-point Lindelöf extension of a discrete set of size 2^c, with cocountable neighbourhoods at infinity, has the compactness obstruction and the size but fails countable π-character. Attaching a countable set of isolated points converging by a free ultrafilter to infinity would give countable π-character without a compact sequence.

It destroys cozero complementation. The new isolated points form a cozero set by assigning values decreasing to zero. Any disjoint dense complementing cozero must include all old isolated points and hence infinity as well, since the nonzero set of a continuous function vanishing there contains only countably many old points. This conflicts with accumulation of the new points. I have no construction satisfying both conditions or a cardinal obstruction.

### D021

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Second category](../../../content/properties/second-category.md) · [Has a σ-locally finite $\pi$-base](../../../content/properties/sigma-locally-finite-pi-base.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

A conditional example comes from a dense Luzin subset L of Cantor space under CH, obtained by avoiding the earlier closed nowhere dense sets in an ω₁ listing. At each x use the neighbourhoods consisting of x together with the trace of a neighbourhood of a remote point in β(Cantor space minus {x}), as supplied by van Douwen's theorem.

These refine the usual topology, are regular by shrinking in that compactification, and every nonempty open contains a usual open trace. Refined nowhere dense subsets are therefore ordinarily nowhere dense, countable by Luzin and closed by remoteness. Thus the space is second category, has a countable π-base, and is crowded with no injective convergent sequence since its range without the limit would be nowhere dense and nonclosed.

It is regular Lindelöf by thinning covers to countable dense unions and covering countable remainders, hence collectionwise normal. The injection into Cantor space ensures countably compact subsets are closed by compactness of their metric images. I cannot remove the Luzin assumption or exclude different, possibly nonseparable, examples in an opposite model.

### D030

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Baire](../../../content/properties/baire.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

A promising refinement of Cantor space gives each point neighborhoods consisting of the center and selected shells indexed by first disagreement, with indices in a free ultrafilter depending on the center. The ordinary topology gives a compression, and the ultrafilter kills injective convergent sequences, so compact subsets are finite.

Every new open contains an ordinary open cylinder, preserving Baire and crowdedness. But the shell choices can make thin perfect subsets discrete and prevent hereditary normality. I cannot ensure both hereditary normality and Lindelöfness of the countable power by this construction.

### D046

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Countable type](../../../content/properties/countable-type.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

The uniformity gives a completely regular Hausdorff quotient by indistinguishability, with finite fibres since an infinite fibre produces an injective convergent sequence. The quotient still has countable spread and has no injective convergent sequence, by lifting representatives. A discrete quotient would give countable type by saturating compact sets over their finite images.

Compact extremally disconnected examples offer a way to suppress sequences while retaining a Choquet strategy, but infinite such examples have uncountable spread: use almost disjoint subsequences in disjoint opens and separate their cluster points with open closures. I cannot obtain a non-discrete homogeneous quotient with the requested spread and game condition, or rule one out.

### D049

**Partial result or failed approach.**

**Required**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Has a σ-locally finite $\pi$-base](../../../content/properties/sigma-locally-finite-pi-base.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Scattered](../../../content/properties/scattered.md)

In the crowded open case a winning strategy yields binary trees of disjoint open replies with a point on each branch. This gives uncountably many distinct branch points, but I cannot make a branch's replies a local base at its outcome using a π-base: neighbourhoods may contain small π-basic sets without containing a reply about the outcome.

The absolute of the Cantor set illustrates the issue, being compact extremally disconnected Hausdorff with a countable π-base, no isolated points and no injective convergent sequence, but it is not hereditarily paracompact. Indeed it is separable and has an uncountable discrete subspace by the almost disjoint subsequence argument, violating hereditary collectionwise normality. I cannot use hereditary paracompactness to recover convergence or handle a crowded closed subspace hidden behind isolated points.

### D061

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md)

**Excluded**  [Countably compact](../../../content/properties/countably-compact.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

A metric example cannot work: anticompactness forces discreteness there, and ccc would give countability. A refinement by deleting convergent sequences can force anticompactness, but at a nonisolated point taking sets in successively smaller ordinary balls means any one-per-set choice lies on a deletable sequence, losing strong fan tightness. Refining instead by free ultrafilters on shells needs substantial selection properties of those ultrafilters and independent control of hereditary normality. I have no unconditional example or exclusion.

### D066

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md)

**Excluded**  [Projectively γ](../../../content/properties/projectively-gamma.md)

A shell refinement of Cantor space with a free ultrafilter on the first-difference indices at each point has countable π-weight, hence ccc and countable π-character, and compact subsets are finite by the ordinary compression and the absence of injective convergent sequences. The ordinary continuous image fails γ by the ω-cover of clopens of measure below one half (eventual inclusion of all points would force measures to tend to one).

The unresolved issue is complete normality. With the same ultrafilter everywhere, fixing the digits on an infinite coinfinite filter member gives a continuum-sized discrete subspace, obstructing hereditary normality in this separable example. Varying the filters to guarantee Lindelöfness of the whole space does not by itself control the subspaces.

### D084

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Cardinality less than $\mathfrak{c}$](../../../content/properties/cardinality-less-than-c.md)

Anticompactness makes every indistinguishability class finite, and the separated quotient of a compatible uniformity is Tychonoff. In the P-space case a crowded example is impossible: play disjoint pairs of nonempty clopen first moves inside successive replies of a strong Choquet strategy. The intersection of the finite unions at all levels is closed and split into uncountably many nonempty open branch intersections, violating Lindelöfness.

Without the P-space assumption the branches need not be open, and I do not see how to force an infinite compact subset or a Lindelöf factor witnessing failure of productive Lindelöfness.

### D110

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Strong paracompactness and projective σ-compactness give Lindelöfness: the intersection graph of a star-finite refinement has countable components and their unions give a clopen partition. An uncountable such partition would map continuously onto an uncountable non-σ-compact subset of the line (take a set of size ω₁ without perfect subsets), so only countably many components occur.

If the space were Hausdorff it would now be regular and Lindelöf. A Gδ diagonal then yields a continuous injection f into a separable metric space by taking, at each diagonal neighbourhood, countably many cozero sets covering X whose squares are contained in it. If uncountable, the σ-compact image contains a Cantor set K.

Take a countable dense subset of K and pull it back to D. It is closed discrete by hypothesis and is Gδ by taking locally finite open expansions of its singletons and shrinking each along its Gδ representation. Thus D is the zero set of a continuous g. Projective σ-compactness of (f,g) would imply that K minus its countable dense subset is σ-compact, contrary to Baire category in K. The missing step is Hausdorff separation. Neither the given diagonal nor star-finite refinements alone give it, and the continuous separation argument depends on it.

### D112

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Ultranormal](../../../content/properties/ultranormal.md)

**Excluded**  [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md)

If a space with countable sets closed and countable spread were not hereditarily Lindelöf, a subspace cover without countable subcover would yield a right-separated ω₁ sequence by choosing a new uncovered point and a covering member each time. Removing its countably many predecessors from each such neighbourhood gives an uncountable discrete subspace.

Thus a candidate is hereditarily Lindelöf, and ultranormality with T₁ makes it regular zero-dimensional. The issue is whether enough of this persists in the square. Lindelöfness of the deleted square would give countably many clopen sets separating points by covering the deleted square by rectangles U × (X minus U), but I cannot prove it or construct a non-submetrizable hereditarily Lindelöf example with all countable subsets closed.

### D120

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

I can construct a conditional example under CH. Build rows r_α in the binary cube on ω₁ columns. On each column β, prescribe the entries at rows α≤β so that for any countable initial group of rows and any specified row in it some later column isolates that row among the group (schedule each request in a fresh later column).

The entries of row α on columns below α are chosen to satisfy genericity requirements. Require that on every countable set of columns and for every meagre Borel set in a finite power of that coordinate cube, all tuples of distinct sufficiently late rows avoid the set. There are ω₁ requirements under CH.

Activate each beyond its column bound, together with all the lower-dimensional meagre exceptional sets of one-variable sections given by Kuratowski–Ulam for every order of variables. At a new row choose its earlier-column values outside the countably many active meagre one-variable restrictions, also realizing a scheduled finite pattern.

The sections at this row of the higher-dimensional active restrictions are meagre by those exceptional-set requirements. Carry them forward in the same manner, giving the tuple property by induction. Repeat every finite pattern cofinally, and at each row after ω choose the first ω bits distinct from those of all previous rows, another countable meagre avoidance.

This yields an uncountable dense row space X with no isolated points. Countable subsets are closed discrete by the prescribed columns. Every nowhere dense subset is countable: a dense open avoiding it contains a family of ordinary basic cylinder traces whose ambient union is dense, reducible to countably many by ccc of the cube and hence supported on countably many columns.

The complement then captures only countably many rows. Thus X is Baire, and compact subsets are finite. All finite powers satisfy one-choice selection for ordinary covers. In some innings choose basic boxes inside cover members with union dense in the ambient power. Indeed for each cover a countable subfamily of basic boxes from its refinement has dense ambient union by ccc and density of X.

Take the countable union of all their supports across the sequence, enumerate finite conditions on that support and hit each by a choice in its own inning. The missed tuples now belong to a countably supported nowhere dense set, so have a repeated coordinate or a coordinate among countably many early rows.

Cover these countably many copies of lower powers by induction on separate infinite sets of remaining innings. Applying this on disjoint sets of innings to the covers by n-th powers of k-cover members gives k-Menger. The same ccc argument on any union of open sets yields a countable subfamily with dense union in it, leaving only countably many points by the nowhere dense condition.

Hence X is hereditarily Lindelöf and regular, thus completely normal. Points are Gδ by the first ω columns and countably many extra separations for early rows. Adjoin a disjoint countable summand of isolated integers and an extra point with neighbourhood filter a free ultrafilter on them. This countable regular space has Gδ points, no convergent injection by splitting an infinite subsequence into two, and a countable nonclosed subset.

Finite powers of the sum are countable unions of copies of powers of X, so retain one-choice selection for ordinary covers. Compacta are still finite, giving k-Menger as before. I cannot remove the CH hypothesis or prove a consistency result in the other direction.

Related arguments include [D087](category.md#d087).

### E010

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md)

I obtain an example assuming CH. In ordinary Cantor space C choose a dense Luzin set L of size continuum, meeting each nowhere dense set countably, by enumerating closed nowhere dense sets in length omega-one and at each stage avoiding the countably many earlier sets and points, adding a countable dense set as well.

Use the Stone space K of the complete Boolean algebra of regular open sets of C. Its clopen cylinders record membership of a regular open in the ultrafilter. It is extremally disconnected since the closure of a union of cylinders is the cylinder of the Boolean join. Restriction to ordinary clopens maps K onto C, and a cylinder for U contains all fibres over U and projects into the ordinary closure of U.

Choose one ultrafilter over each x in L, or two as specified below, obtaining a dense subspace X of K. Consequently X is extremally disconnected (disjoint relatively open sets lift to disjoint opens by density) and has a countable pi-base from the ordinary cylinders. Every open set of X contains all the chosen points over some ordinary open O, with all other points of the open set projecting into the boundary of O.

Indeed take O to be the union of the regular opens for its constituent cylinders. For an arbitrary family of opens take the corresponding union of ordinary opens. Countably many cover that ordinary union by second countability, and only countably many points over its boundary remain. Thus X is hereditarily Lindelöf, hence hereditarily paracompact, hereditarily collectionwise normal and perfectly normal by regularity.

Singletons are G-deltas and admit countable closed pseudocharacter. A countably compact subspace is Lindelöf and thus compact, and is metrizable by the compact-to-Hausdorff projection when there is just one lift, or first countable by compactness and G-delta points in general. It is finite since no Hausdorff extremally disconnected regular space has an injective convergent sequence (extract terms in disjoint open annuli about the limit and separate the even and odd unions).

With one lift X is anticompact. There are at most continuum many opens by hereditary Lindelöfness and the clopen base of size at most continuum, hence also at most continuum many G-deltas, fewer than the subsets. I do not know how to eliminate CH or obtain the opposite consistency direction.

Related arguments include [E017](diagonal.md#e017), [E018](diagonal.md#e018), [E024](disconnection.md#e024), [E058](game.md#e058).

### E048

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Dowker space](../../../content/properties/dowker.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md)

Failure of countable dense homogeneity entails separability. The classical Rudin box-product Dowker example has all countable subsets closed, hence is anticompact, but is uncountable and nonseparable. Adding a countable summand does not make the whole space separable. I have no construction of the required separable anticompact Dowker space, nor an argument that separability and anticompactness force countable paracompactness under normality.

### E055

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

A countable product of one-point Lindelöfifications of uncountable discrete spaces is crowded and supports a strong Choquet strategy by playing cylinders. It fails the countable-closed condition because a sequence changing a single coordinate tending off to infinity in the index set converges. Switching to countable-coordinate cylinders on an uncountable binary cube makes countable sets closed but gives an uncountable discrete continuous image on a fixed countable set of coordinates. I do not see how to preserve Lindelöfness of the square under a sufficiently strong refinement.

### E061

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

I get a conditional example assuming CH. In Cantor space K choose a dense set D of ω₁ successive Cohen points along a chain of countable elementary submodels covering all real codes. Include each new point from the next model onward and arrange that the first countably many meet a base. Thus every meagre set of K^k misses all tuples of distinct sufficiently late points, by successive Cohen genericity over the model containing a Borel hull code, for every finite k.

Lift each d to an ultrafilter on the regular open algebra of K extending its clopen neighbourhood filter. Write X for these lifts in the Stone space. The label map is continuous and injective. The lifts are dense, since a regular open B has every label in B represented in its Stone clopen. Thus X is zero-dimensional Hausdorff and extremally disconnected by density in the Stone space of a complete Boolean algebra.

There are no isolated points and no injective convergent sequences, the latter by taking disjoint open annuli for a subsequence and using the disjoint closures of the even and odd unions. Even a countably compact subspace must be finite: the label injection would be a homeomorphism onto a compact metric space, since images of its closed sets are countably compact and hence closed in K.

In each finite power the inverse images of Cantor basic rectangles form a countable π-base. A nowhere dense set projects to a nowhere dense label set: density of labels on an open rectangle would imply density of the lifts on its inverse image by refining any basic Stone box there to an ordinary label rectangle.

In particular all nowhere dense subsets of X are countable, so X is hereditarily Lindelöf (choose countably many open sets dense in the union, and the leftover is nowhere dense). Thus every subspace is regular Lindelöf. Each X^k is Rothberger by induction: on alternate turns cover a countable dense subset.

The remainder is nowhere dense, so by the choice of D is contained in countably many copies of X^(k−1) from early fixed coordinates and coordinate coincidences. Use separate infinite sets of remaining turns on each copy. Thus X is completely normal and its countable dense subset is not closed. The deleted square is Fσ in the Lindelöf square by the label injection, so is Lindelöf too. I do not know how to dispense with the CH assumption or get the opposite consistency result.

Related arguments include [E021](game.md#e021), [E117](symmetry.md#e117).

### E113

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Scattered](../../../content/properties/scattered.md)

I get a substantial obstruction. Such a space would not be Menger. Take a nonempty closed crowded subspace Y by closing a nonempty set without relative isolated points. Against the strong Choquet winning replies play marks in Y. At each turn the previous reply V meets Y in infinitely many points, so the closure of V intersect Y is noncompact by anticompactness.

There is an open cover of X no finite subfamily of which is dense on V intersect Y. Take a cover of that closed subspace without finite subcover, extend with its open complement, and shrink locally using regularity so the closures refine this cover. Offer this as the first player's Menger move. After any finite response one can mark a point in V intersect Y outside all those closures and play an open neighbourhood inside V avoiding them.

The Choquet strategy then supplies a point missed by all Menger responses, so the first player has a winning strategy, contradicting Menger by the Menger game theorem. Thus one needs a productively Lindelöf non-Menger space. The usual implication from productive Lindelöfness to Menger via a Michael space requires a further existence assumption. I cannot prove it here or deal with this case directly.

### F003

**Partial result or failed approach.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Normal](../../../content/properties/normal.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

Countable sets closed makes all compact subsets finite. Refining an ordinary compact metric topology by countable deletions enforces this and preserves Gδ points, but is not regular: closures of punctured open intervals still contain the deleted dense countable set. A more promising left-separated oscillation space on ω₁ can use distinct discrete labels at a coordinate for every earlier point, making countable sets closed, with countable initial projections and a Lindelöf argument in one power.

I cannot extend that argument to simultaneous constraints on tuples in all finite powers or get size c when c exceeds ω₁.

### F060

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Weakly σ-discrete](../../../content/properties/weakly-sigma-discrete.md)

The strong KC condition implies T₁ and excludes any infinite compact subset in the absence of injective convergent sequences. In fact in a compact K every puncture K minus x must be countably compact: otherwise a sequence with no cluster point there would converge to x, since every closed complement of a neighbourhood of x in K is compact.

Such a sequence has an injective subsequence. Strong KC now makes every puncture closed, so K is finite. If the pieces in the σ-relative cover had compact closures this would finish, but relative compactness only controls covers of the ambient space. I cannot obtain that closure conclusion under the given weak separation assumptions.

### O095

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Regular](../../../content/properties/regular.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Scattered](../../../content/properties/scattered.md)

Strong KC gives T1 and regularity then gives Hausdorffness. Anticompactness makes the k-cover test exactly the ω-cover test, hence k-Lindelöf implies Lindelöf by using finite unions of any open cover without a finite subcover. In the metrizable case anticompactness would force discreteness. To use the Choquet strategy in general I considered splitting plays in a crowded part.

Even in the case the whole space is crowded, binary splitting gives many nonempty branch intersections but no guarantee of continuous choices of representatives making an infinite compact subspace. Also a non-scattered space need only have a crowded subspace, which need not inherit the ambient strategy. I did not close those gaps or construct a suitable example.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
