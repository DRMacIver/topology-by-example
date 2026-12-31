# The Toronto property

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

These arguments compare a space with its subspaces of the same cardinality. A homogeneous example alone need not satisfy the required self-similarity.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O115

**Impossibility.** [Lean term for this direction](../terms/o110.md#o115).

**Required**  [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Simply connected](../../../content/properties/simply-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

The space must be connected and nonempty. A finite Gδ space has all closed sets open, so connectedness makes it indiscrete and thus strongly 2-homogeneous. Suppose its cardinality κ is infinite. Since closed sets are intersections of opens they are saturated for the specialization order, so comparable points are indistinguishable.

If an indistinguishability class has size κ the Toronto property makes the space indiscrete. Otherwise if there are κ classes a transversal makes it T₁ by Toronto. If there are fewer classes, deleting all other points of a chosen class still leaves κ points and creates a singleton class, so X must have one.

But deleting all singleton classes then leaves κ points with none, impossible. Thus in the only remaining case X is T₁. Every proper closed set has size less than κ, since otherwise adjoining a point outside it produces a κ-sized subspace with an isolated point, contradicting connectedness and Toronto.

Yet X is a countable union of proper closed sets, by writing the complement of a singleton as an Fσ and adding that singleton. Hence κ has countable cofinality. Take cardinal bounds λ_n&lt;κ cofinal in κ. Having chosen finitely many disjoint proper closed sets, their union still has size below κ. Its complement has size κ and is a countable union of proper closed sets, by the Fσ property and intersecting with the preceding fixed countable closed cover of X.

One of those sets must have size greater than λ_n (using infinite bounds, since a countably infinite T₁ space cannot be nontrivially path connected by Sierpiński's theorem on countable closed partitions of an interval). Choose it as the next set. The resulting disjoint union has size κ and thus must be path connected. A path between different pieces would partition the unit interval into countably many disjoint closed preimages with at least two nonempty, again impossible by Sierpiński's theorem.

**Informal check**

Saturation of closed sets identifies all comparable points up to indistinguishability. The full-size class and transversal cases work, and with fewer than κ small classes one can force a singleton class and then remove all such classes without changing cardinality, contradicting Toronto. In the infinite T₁ case each proper closed set is small by connectedness after adjoining a point.

The Gδ-space condition gives a countable cover by small closed sets. The countable case is excluded by Sierpiński's closed partition theorem. In the uncountable case the successive complements have size κ and are covered by countably many small closed sets, one larger than each prescribed infinite bound. Their disjoint chosen union has full size but fails path connectedness by the same theorem. This is non-immediate.

## Proposed constructions

### A011

**Proposed construction.**

**Required**  [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [ω-Menger](../../../content/properties/omega-menger.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. For any point x and countable list of nonempty opens, choose one point other than x in each listed set, using pairwise distinct levels.

This is possible because every nonempty open misses only finitely many points per level. The chosen points form a closed set missing x. Its complement defeats the putative local π-base, so even countable π-character fails. A transversal picking one point per level is uncountable closed discrete, since all its subsets are closed.

This excludes Lindelöfness (use the complement and opens isolating each transversal point), hence also σ-compactness. The cover witnessing failure of Lindelöfness has no countable subcover even after closure under finite unions. Those unions form an ω-cover whose constant repetition defeats ω-Menger.

Related arguments include [A002](homotopy.md#a002), [A053](homotopy.md#a053), [A071](homotopy.md#a071), [A100](homotopy.md#a100), [A110](symmetry.md#a110).

### A012

**Proposed construction.**

**Required**  [Toronto](../../../content/properties/toronto.md) · [Unique path class](../../../content/properties/unique-path-class.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md) · [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

Choose an ordinal γ with ℵ_γ&gt;c. Partition X into rows R_α of sizes ℵ_{γ+α+1} for α&lt;ω₁ and write κ=ℵ_{γ+ω₁}=|X|. The proper closed sets are the sets meeting countably many rows and each in finitely many points. This is Toronto. Every subset Y of size κ has rows of sizes unbounded in κ, even after discarding any countably many rows, by cardinal arithmetic and cf κ=ω₁.

Inject X into Y by sending each row into a distinct sufficiently large row (choose successively for ω₁ steps). The reverse injection is inclusion. The Cantor–Bernstein bijection, piecewise the first injection and the inverse of the second, thus sends each row into at most two rows and likewise for its inverse, preserving the ideal both ways.

A transversal has the uncountable cocountable topology, so it is nonseparable. This rules out a countable network since network traces would give a countable network there and picking one point per nonempty member would give a countable dense set. Every point outside that transversal is in its closure, but any countable union of its finite subsets is closed, precluding the Reznichenko condition.

Partitioning each row into pairs and interchanging partners gives a fixed-point-free homeomorphism. In a row of size at least continuum choose an injection j:(0,1)→R_α. The homotopy H(x,0)=x, H(x,t)=j(t) for 0&lt;t&lt;1, H(x,1)=q for a fixed q is continuous: for every nonempty open set the interior parameters meeting its complement are finite, and at an endpoint use the identity or constant preimage with a short time interval avoiding those finitely many parameters. Thus X is contractible and has a unique path class.

Related arguments include [A019](homotopy.md#a019), [A058](symmetry.md#a058).

### A027

**Proposed construction.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

On ω₁ take the proper closed sets of ordinal order type below ω². This is an ideal: each such set splits into finitely many pieces of type at most ω, and a finite union of those cannot cover ω consecutive infinite blocks (each piece can meet at most one block infinitely, while each block needs such a piece).

Every uncountable subset has type ω₁, so order isomorphisms give the Toronto property. Transpositions preserve the ideal, giving bihomogeneity. Every uncountable subspace has a dense subset of type ω², proving hereditary separability. A countable network would have a point x outside the union of its countable members.

From the uncountable members containing x choose a strictly increasing sequence of representatives, one from each, avoiding x. This set, finite or of type ω, is closed and its complement contradicts the network condition at x. Every infinite set contains a closed discrete subset of type ω, so compacts are finite. All sets are saturated by T1. A filtered family of finite sets has its intersection as a member by taking a member of least size and using filteredness, proving well-filteredness.

### A093

**Proposed construction.**

**Required**  [Acyclic](../../../content/properties/acyclic.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md)

Partition X into levels L_n of strictly increasing infinite cardinalities κ_n all greater than the continuum and put κ = sup κ_n. Make the proper closed sets precisely those finite on each level. A transversal witnesses failure of the cofinite topology. For a subset Y of size κ its level sizes must be cofinal in κ.

Alternating between X and Y, inject all remaining points of the first unfinished level into a single still unused sufficiently large level of the other space. This constructs a bijection in which every level meets only finitely many partner levels in either direction, hence a homeomorphism. A point outside A is in its closure exactly when some level contains infinitely many members of A.

Tails of a countably infinite subset there give the required Pytkeev family. Every compact subset meets finitely many levels since a transversal through infinitely many would be closed discrete. Consequently each positive-degree singular cycle has its support S in finitely many levels, of size at most the continuum.

The inclusion of S is homotopic to a constant. Use the inclusion at time zero, a fresh point at time one and an injection of S times (0,1) into a fresh level avoiding that point at intermediate times. Into this finite union of levels with its cofinite topology the map is continuous since point inverses are closed. Thus the cycle represents zero. Any two distinct points are joined by an injective interval taking values in finitely many levels, so the nonempty space is acyclic.

### B117

**Proposed construction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Nontrivial point stabilizers](../../../content/properties/nontrivial-point-stabilizers.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Markov k-Menger](../../../content/properties/markov-k-menger.md)

Partition X into blocks B_i of strictly increasing cardinalities k_i above continuum, for i below omega_1. Its size is k=sup k_i. Let proper closed sets be the countable sets meeting each block finitely. Every uncountable subspace has only co-countable nonempty open sets and cannot be discrete. Every finite permutation is a homeomorphism, giving nontrivial stabilizers.

Every nonempty open set is path connected. For two distinct endpoints choose an injection of the interior of the unit interval into a single block in that open set avoiding the endpoints, and append the endpoints. Preimages of proper closed sets are finite. For any Y of size k the sizes of Y intersected with blocks are unbounded in k.

Recursively inject each whole B_i into a distinct sufficiently large Y-block. Cantor–Bernstein with inclusion yields a bijection agreeing piecewise with this injection or the identity. It sends each block into finitely many blocks in both directions, preserving the closed-set ideal and proving Toronto.

A compact subset meets only finitely many blocks since a countable infinite transversal is closed discrete. At turn n call a point forced if every k-cover gives a selected union containing it. The forced set must be supported on finitely many blocks, since otherwise take a countable infinite transversal D in it and use the k-cover of complements of D minus finite subsets. Each compact set meets D finitely, but finitely many responses miss some of D. Countably many forced sets cannot cover X, and an unforced point at all turns can be missed by choosing the corresponding covers independently.

### C074

**Proposed construction.**

**Required**  [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Selectively sequentially pseudocompact](../../../content/properties/selectively-sequentially-pseudocompact.md)

Use the initial ordinal κ = ℵ_ω with basis all tails [α,κ) minus a countable subset. Every κ-sized subset has order type κ. The relative basis is exactly tails in that order minus countable sets, giving Toronto. Every nonempty open has size κ and the topology refines the cocountable topology, so no infinite subset is compact.

Indeed a countably infinite subset is closed discrete, also inside any space containing it. This proves nowhere local compactness. In a product with a Lindelöf Y, refine a given cover by rectangles. Countably many suffice on {0} × Y, and their first factors omit only countably many points each. Hence outside countably many vertical slices the product is already covered.

Each remaining slice needs only countably many further rectangles. Finally choose open tails with starting ordinals increasing cofinally to κ. Every selection from these tails eventually exceeds any fixed ordinal, and for any candidate limit a cocountable neighbourhood can omit all selected values distinct from that limit. No subsequence converges.

### D002

**Proposed construction.**

**Required**  [Locally path connected](../../../content/properties/locally-path-connected.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md)

Let κ be the supremum of a strictly increasing ω₁-sequence of infinite cardinals all larger than the continuum. Take disjoint blocks of these sizes. Nonempty opens are complements of countable sets finite on each block. Any full-sized subset Y has block intersections of sizes cofinal in κ, since ω₁ times a fixed smaller infinite cardinal is still smaller than κ.

The induced topology has the same rule on the nonempty intersections. In each direction between X and Y inject the blocks into distinct blocks of at least their size by recursion of length ω₁, and inject each block pointwise accordingly. The Cantor–Bernstein bijection then sends each block into at most two blocks and has the same property inversely, so preserves the defining ideal in both directions.

In any nonempty open set any two distinct points can be joined by an injective path using further points of one large block. The union of finitely many blocks carries the cofinite topology so this map is continuous. For a basic-box cover of X^ω, build a countable nonempty D by closing under the following operation.

For every finite word in D for which a box using only those initial coordinates contains the word, choose such a box and include the complements of its finitely many factor opens in D. Iterating countably suffices. The countably many chosen boxes cover, since replacing all coordinates outside D of any point by a fixed element of D yields a point covered by an original box, and the chosen box for that prefix contains the original point as well.

Finally every compact set meets just finitely many blocks, since otherwise it contains a countably infinite transversal which is closed discrete. If a countable family served the Σ condition, all its members meeting finitely many blocks together would miss an entire block. Take a covering compact K through a point there. For every family member containing K choose a point outside the blocks met by K, in a fresh block each time. Deleting these chosen points gives an open neighbourhood of K with no required intermediary.

### D056

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Use ω₁ with basic opens [α,ω₁) minus sets of order type below ω². Such sets form an ideal, since any finite colouring of a copy of ω² has a monochromatic copy of ω² by choosing infinitely many points of the same colour in infinitely many successive ω-blocks. All full-sized subsets have order type ω₁ and restriction preserves both the final-segment base and the order-type ideal, giving Toronto.

Every infinite set contains a subset of type ω, closed discrete since all its subsets may be deleted. Thus compact sets are finite. For x outside A to be in its closure means A above x has type at least ω², witnessed by a countable initial part. Countable sets are bounded and hence never dense, so countable dense homogeneity holds vacuously.

The space is not cosmic, since a countable network implies separability. Nonempty opens are co-countable. In any basic cover of the square the complement of a single nonempty rectangle lies on countably many horizontal and vertical lines, each Lindelöf by the same co-countability. Thus the square is Lindelöf.

## Proposed obstructions

### C037

**Proposed obstruction.**

**Required**  [Countable type](../../../content/properties/countable-type.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Second category](../../../content/properties/second-category.md) · [Toronto](../../../content/properties/toronto.md)

Second category gives a nonempty X and nowhere local compactness excludes isolated points. Put κ=|X|, necessarily infinite. Every nonempty open U has complement of size less than κ, since otherwise adding one point of U to that complement gives a full-sized subspace with an isolated point, contrary to Toronto.

Take a nonempty compact K with a countable outer base U_n using countable type on a singleton. Its saturation S=⋂U_n is compact: a finite selection covering K from a cover of S by ambient opens has union containing some U_n and hence S. Thus |S|&lt;κ, since a full-sized compact subspace would make X compact. The full-sized subspace X minus S is covered by the countably many relatively closed sets X minus U_n, each of size less than κ. These have empty relative interior since every nonempty relatively open set in this subspace has size κ. It is meagre, contradicting Toronto and second category.

### D074

**Proposed obstruction.**

**Required**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Has a σ-point-finite base](../../../content/properties/sigma-point-finite-base.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-discrete](../../../content/properties/sigma-discrete.md)

Write κ=|X|, necessarily uncountable. No indistinguishability class has three points, as its permutations would give noncommuting homeomorphisms. A transversal thus has size κ, so Toronto implies T₀. If X has an isolated point then by successively deleting isolated points from the remaining full-sized subspaces we obtain a right-separated sequence of length κ.

Such a sequence with a σ-point-finite base is σ-discrete. Indeed choose a basic set at each term missing all later terms, hence distinct sets. Group terms by base level and an upper bound n on how many of this level's sets contain the term. Within a group join two terms if either is in the other's chosen set.

Any finite subgraph on m vertices has at most nm edges by counting at each term, so is (2n+1)-colourable by repeatedly removing a vertex of degree at most 2n. Compactness gives that colouring of the whole graph, with discrete colour classes. This contradicts Toronto. Hence X has no isolated point. For any nonempty open U its complement has size below κ, since otherwise adjoining one point of U to that complement gives a full-sized subspace with an isolated point.

The base is now countable. In any one point-finite level, infinitely many complements bounded by one cardinal below κ are impossible, since a countable such union misses a point. If cf(κ)&gt;ω any countable family has such a bound, and if cf(κ)=ω each level is a countable union of finite families. Write ↑x for the intersection of all neighbourhoods of x.

If some ↑x has size κ it has a least point in specialization order, so by Toronto every full-sized subspace does. Repeated deletion of least points gives a strictly increasing chain of length κ, impossible because a basic open distinguishing each successor from its predecessor must be different for each step. Thus all ↑x are small. Also cl{x} has size below κ except for at most one generic point, since an open missing x misses its closure and the space is T₀. Select three nongeneric pairwise incomparable points S by avoiding these small upper and lower sets.

Their common incomparable remainder R has size κ. Fix z in S. Countably many basic neighbourhoods of z have complements covering R, so cf(κ)=ω. Enumerate the whole base and choose uncountable regular cardinals λ_n below κ cofinal in it. Inside R intersected with the first n nonempty basic opens, still of size κ, choose Y_n of size λ_n missed by one neighbourhood of each z in S.

This works by covering that intersection with the countably many intersections of three basic complements, one per z. Put Y=S union all Y_n. Every open neighbourhood of a point in S contains all but finitely many whole chunks Y_n. Conversely each point in S can avoid any finite list of chunks and the other two special points by a neighbourhood. Points outside S can avoid S, by incomparability. Therefore all permutations of S fixing the rest of Y are homeomorphisms. This contradicts the abelian group required on the full-sized subspace Y.

## Partial results and failed approaches

### A007

**Partial result or failed approach.**

**Required**  [Has a countable $k$-network](../../../content/properties/countable-k-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

A countable k-network gives a countable network and hence hereditary separability and hereditary Lindelöfness by taking its traces. If an uncountable Toronto space with this property has any isolated points, they form a countable set. Their closure cannot have full cardinality unless they are already dense in the whole space by Toronto, in which case they give countable π-weight.

If the closure is smaller its open complement has full cardinality and no isolated points, also impossible. Thus one must consider a crowded space. Each nonempty open then has small complement, since otherwise adjoining just one point of that open to its complement gives an equicardinal subspace with an isolated point. The uncountable cofinite example has no countable k-network because each one-point complement is open compact and would have to be a finite union of network elements. I cannot show the same obstruction when proper closed sets need not be finite.

### A021

**Partial result or failed approach.**

**Required**  [Markov k-Menger](../../../content/properties/markov-k-menger.md) · [Toronto](../../../content/properties/toronto.md) · [Totally disconnected](../../../content/properties/totally-disconnected.md)

**Excluded**  [$k_3$-space](../../../content/properties/k3-space.md)

Total disconnectedness implies T1. If the space is infinite it must be disconnected, so one side of a clopen partition has full cardinality. Adjoining a single point of the other side exhibits a full-size subspace with an isolated point. Hence the space has isolated points by Toronto, and they must have smaller cardinality since a discrete space is k3.

The same argument yields an isolated point in every full-size subspace and thus a right-separated sequence of full length by recursion. The game condition implies Lindelöfness by using finite unions from a cover without a finite subcover. Applied to the right-separated sequence as a subspace, this forces countable cofinality of the cardinal by the cover of proper initial segments. I could not handle singular cardinals of countable cofinality or turn the Markov condition into the required compact Hausdorff tests there.

### A022

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

I tried singular-cardinal examples with levels of strictly increasing infinite sizes cofinal in the cardinal and proper closed sets finite on each level. These are hereditarily separable: any subspace either is countable or meets a level infinitely and then has a countable dense set there. They are Toronto by alternately matching each unfinished level into a sufficiently large fresh level on the other side.

No compact subset meets infinitely many levels, by a closed discrete transversal, so nowhere local compactness holds. But the finite initial unions of levels are compact and cofinal among compact sets, giving even a Markov one-choice win by requesting them successively. I could not destroy this cofinality while retaining the full-size subspace property.

### A037

**Partial result or failed approach.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Countable spread](../../../content/properties/countable-spread.md) · [KC](../../../content/properties/kc-space.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

For an almost-working example on ω₁ take as proper closed sets those of order type below ω². Finite unions stay in this ideal since a finite union of pieces of type at most ω cannot cover ω successive infinite blocks. The topology is Toronto by increasing enumerations and every infinite set contains an infinite closed discrete subset of type ω, giving KC.

Every uncountable set is dense and remains so after one deletion, giving countable spread. Countably many nonempty opens can be pierced by an increasing sequence of representatives whose complement is open, excluding a countable π-base. But fan tightness fails using successive disjoint blocks of type ω², all dense, from each of which taking finitely many produces only a closed set of type at most ω. I do not have a tall ideal with the required self-similarity and simultaneous finite selections, or a general obstruction beyond this ideal model.

### A055

**Partial result or failed approach.**

**Required**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

For T1 examples with every proper closed set countable the D condition is automatic: start with any one assigned neighbourhood and solve the remaining countable closed subspace greedily, choosing the first uncovered point in an enumeration at each step. The selected set is closed discrete because each point has an assigned covering neighbourhood meeting only finitely many selected points, and T1 lets one remove the unwanted finite set.

Adjoining the first point preserves this. Thus ordinary uncountable cocountable Toronto examples fail. On the other hand the initial-segment topology on the natural numbers has no closed points but is contractible and rigid. I could not simultaneously force the required homology failure, infinite symmetry and failure of D in a hereditarily Lindelöf Toronto space.

### A065

**Partial result or failed approach.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

Gδ singletons imply T1. Non-hereditary separability makes the space uncountable, and path connectedness rules out isolated points. Every proper closed set must therefore have smaller cardinality, since adjoining one outside point to a full-size proper closed set violates Toronto. The complement of a point is a countable union of such sets, forcing countable cofinality of the cardinal κ.

Moreover under GCH this is impossible: κ would be strong limit. For any infinite λ &lt; κ, colour each unordered pair by the first pair of indices of singleton-defining opens about its two members excluding the other, oriented by a fixed well-order. Erdős–Rado on (2^λ)^+ points gives a discrete set of size λ^+ using the intersection of the two fixed-index neighbourhoods.

A countable union of such discrete sets of cofinal sizes is a full-size subspace with no nonconstant paths: the image of a path has a countable network, hence meets each discrete set countably, and a countable T1 path image is a point by Sierpiński's theorem on closed partitions of the interval. I cannot exclude cardinals where the sizes of these discrete subsets are bounded below κ, and have no consistency construction there.

### A075

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

If there is an isolated point, all isolated points form a countable set I by ccc. Its closure cannot have full uncountable cardinality, since then it would itself be countable dense homogeneous by Toronto, and its dense set I could not be carried to I plus a nonisolated point. But if its closure is small the open complement has full cardinality and has no isolated point, again impossible.

Thus any example is crowded and all nonempty opens have small complements by taking the complement together with one isolated extra point. The cofinite topology fails well-filteredness by taking the decreasing compact saturated tails of a countably infinite set and the empty open. The cocountable topology instead fails countable fan tightness, since a countable selection cannot accumulate outside itself. I cannot exclude intermediate topologies satisfying both restrictions.

### A096

**Partial result or failed approach.**

**Required**  [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Has a closed point](../../../content/properties/has-closed-point.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Totally path disconnected](../../../content/properties/totally-path-disconnected.md)

Homogeneity and a closed point give T1, so the Gδ-space condition yields Gδ points. A nonconstant path and homogeneity forbid isolated points. Hence no proper closed subset has full size κ, since adding just one outside point would violate Toronto. The countable closed cover of a point complement forces cf κ = ω, and a countable T1 space has no nonconstant paths by the closed partition theorem for the interval.

If κ is strong limit, Erdős–Rado applied to the countable pair colouring by indices of mutually excluding singleton neighbourhoods gives discrete sets of unbounded sizes below κ. Their countable union of full size has no nonconstant path because path images have countable networks, meet discrete sets countably, and are T1. This rules out the example under GCH. I have no proof in the remaining cardinal arithmetic case, nor a consistency example giving the opposite direction.

### A107

**Partial result or failed approach.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Acyclic](../../../content/properties/acyclic.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

An infinite Toronto space with finitely many path components is path connected, because one component has the cardinality of the whole space. Finite generation of H₀ forces finitely many path components. The space cannot be compact since then the k-selection property is vacuous. In the obvious Toronto examples with a continuum-sized subset meeting every proper closed set finitely, any map on a sphere extends over the disk by sending its interior injectively into that subset.

The inverse image of a proper closed set is a closed part of the boundary plus finitely many points. This gives vanishing of the homotopy groups and acyclicity by Hurewicz. I do not know whether the Toronto condition plus path connectedness forces such acyclicity or can permit nonzero finitely generated higher homology.

### A114

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

Hereditary separability rules out uncountably many disjoint opens. A crowded Toronto space has every proper closed set of smaller cardinality, since a full-size complement of an open can be enlarged by a single point of the open to obtain an isolated point. Thus it is hyperconnected, and open orbits then imply transitivity.

If there are isolated points they form an open orbit, also closed by openness of all orbits. That orbit is countable, and its complement in any uncountable example contradicts Toronto since it is open with no isolated points. So only the crowded homogeneous case remains. The cofinite example on more than continuum many points satisfies the size and hereditary separability constraints but is not well-filtered, witnessed by the compact saturated tails of an infinite sequence. The cocountable case lacks separability. I cannot show all crowded homogeneous Toronto examples reduce to these alternatives.

### B006

**Partial result or failed approach.**

**Required**  [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

There can be no compact example since it would have no k-cover. Let κ be the size of a candidate. In a small open set (size below κ) every subset inherits local injective path connectivity by adjoining the complement and using Toronto. Thus every countable subspace of that open set is discrete, since it admits no nonconstant injective interval.

A nontrivial injective path itself would contain a countable nondiscrete subspace by taking images of a convergent sequence, so the small open set is discrete. All isolated points together have size below κ by path connectivity and Toronto. Removing them cannot create new isolated points by the small-open observation, so there were none.

Every nonempty open has size κ, and every proper closed set is small since otherwise adjoining one point to it gives a κ-subspace with an isolated point. Nontrivial local paths have compact image of size continuum, forcing κ strictly larger than continuum. I cannot rule out the resulting hyperconnected case in which paths occupy only small subspaces, or construct a Toronto topology of this sort with the required failure of the game property.

### B014

**Partial result or failed approach.**

**Required**  [ω-Lindelöf](../../../content/properties/omega-lindelof.md) · [Toronto](../../../content/properties/toronto.md) · [Weakly first countable](../../../content/properties/weakly-first-countable.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

The ω-cover condition implies Lindelöfness by taking finite unions of open cover members when there is no finite subcover. The non-T₁ case seems excluded as follows. For a Toronto space of infinite size κ consider the graph joining distinct comparable points of the specialization preorder. If it has an edge every vertex has degree κ, since a smaller degree allows isolating that vertex in an induced κ-copy, while deleting all isolated vertices then gives a κ-copy with none (or the isolates alone give an edgeless κ-copy).

Thus some point has κ predecessors or successors, giving a greatest or least point in a copy and hence in X. Applying the same observation to incomparability shows the preorder is total. For a total preorder Lindelöfness gives countably many compact pieces covering X. With a least point X is compact.

Otherwise the open complements of the closures of singletons cover, and each such open is contained in an upward cone with minimum, which is compact. A countable compact cover gives a K-analytic family by using the first digit. I do not know how to obtain a compact parametrization in the T₁ case. The decreasing weak bases need not be neighbourhoods, so deleting their small traces does not generally isolate a point in a subspace.

### B023

**Partial result or failed approach.**

**Required**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Acyclic](../../../content/properties/acyclic.md) · [Metacompact](../../../content/properties/metacompact.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

The finite case is metacompact. In an infinite Toronto space if the specialization comparability graph has an edge, each point must have full-cardinality degree. Otherwise it can be made isolated in a full-sized induced copy by deleting its neighbours. But the original isolated vertices either give a full-sized independent set or can all be removed leaving no isolates.

A full-sized cone then gives a copy with a greatest or least point. Such a point makes the identity comparable pointwise to a constant map, giving a contraction by a single jump at the appropriate endpoint of the homotopy interval. This contradicts failure of acyclicity. A countable T₁ space is D by enumerating points and picking each not already covered.

Every point is covered after finitely many steps by a chosen neighbourhood missing all subsequent choices, so the chosen set is closed discrete. In the uncountable crowded case every nonempty open has smaller complement by Toronto. This also gives D when the cardinal is ω₁, by starting with one assigned open then applying the countable argument on its closed complement. I cannot handle arbitrarily large closed complements or general scattered T₁ copies.

### B025

**Partial result or failed approach.**

**Required**  [Acyclic](../../../content/properties/acyclic.md) · [Toronto](../../../content/properties/toronto.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Failure of k-Rothberger requires noncompactness and hence infinitude. A closed discrete kernel in a D-space contains only closed points, since its singletons are closed in a closed set. In a non-T₁ Toronto space the graph of distinct comparable points has an edge and every vertex has full-cardinality degree.

If not, deleting its neighbours isolates a point in a full-sized copy, whereas the isolates of the original graph either form a full-sized independent set or can be deleted to obtain a full-sized copy without isolates. Thus any closed point has a full-sized upward cone, which is compact because its bottom point is covered, forcing X compact.

In the remaining T₁ case path connectedness excludes isolated points, so every nonempty open has smaller complement by adjoining one point to the complement. In particular countable X would be cofinite and compact. I cannot turn the D-kernels in the uncountable case into selections covering all compact subsets.

### B049

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

I get existence if the continuum is at least aleph-omega. Use countably many disjoint blocks of strictly increasing infinite sizes with supremum aleph-omega and take as proper closed sets those finite in each block. Every infinite sequence of distinct points in one block converges to every point. Each block with its cofinite topology has countable network via injection into the real line, and the union of these networks works.

Any full-size subset has unbounded block sizes. Inject each block into a distinct sufficiently large target block, then use Cantor–Bernstein with inclusion. Images and preimages of blocks meet finitely many blocks, so the resulting bijection is a homeomorphism. The complements of tails of a transversal cover without a finite subcover, and any infinite open refinement fails point finiteness since countably many nonempty opens intersect in an uncountable block.

This construction depends on having an uncountable cardinal of countable cofinality no larger than continuum. I have no exclusion or replacement under CH.

### B055

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [k-Menger](../../../content/properties/k-menger.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Countable spaces do not work. In a countably infinite space pass to an infinite homogeneous subsequence for the finite colouring of pairs by the two specialization comparisons, using Ramsey's theorem. The indistinguishable case is compact and the two chain cases give initial or final segment topologies, both σ-locally compact.

The incomparable case is T₁. If it has a noncompact subspace an open cover without finite subcover gives an infinite right-separated sequence, discrete by T₁. Otherwise it is hereditarily compact and a minimal infinite closed subspace exists by the descending chain condition on closed sets, giving an infinite cofinite subspace.

Thus in all cases Toronto forces σ-local compactness. In the uncountable case k-Menger at least gives Lindelöfness by repeating the k-cover of finite unions from an open cover with no finite subcover. I cannot upgrade that and hereditary separability to the required compact neighbourhood exhaustion, nor extend the countable Ramsey argument at the full cardinality.

### B081

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [$k_2$-space](../../../content/properties/k2-space.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Separable](../../../content/properties/separable.md)

Write κ for the uncountable size. No κ-sized discrete or indiscrete subset is possible. X is T₀: otherwise if there are κ indistinguishability classes take representatives, and if fewer, singleton classes together have size below κ. Deleting them all produces a large subset without singleton classes, whereas thinning just one nonsingleton class to a singleton also leaves size κ and produces one.

There are only countably many orbits since they are open and choosing one point in each produces a discrete subspace. If one orbit has size κ then X is homogeneous by Toronto, and has no isolated point by the spread bound. In this case every nonempty open set has size κ, since thinning a small open set to a singleton produces an isolated point in a large subspace.

X must then be T₁: for any point, if its specialization upper set is large one gets a least point in a κ-subspace, impossible by homogeneity and T₀. Otherwise deleting its strict upper set gives a κ-subspace with a maximal point, so every point of X is maximal. Every proper closed set in this case is small, since adjoining an outside point to a large closed set would isolate it.

Countable closures are therefore small by nonseparability. I do not see how compact generation by maps from compact Hausdorff spaces forces a countable dense set in this hyperconnected case, since the images need not be closed or Hausdorff. There is also the possible singular cardinal case when all orbits are small.

### B082

**Partial result or failed approach.**

**Required**  [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md)

Failure of countable dense homogeneity implies separability, and a locally countable open family in a separable space has only countably many nonempty members by counting those containing points of a countable dense set. Thus para-Lindelöf gives Lindelöf. If specialization comparability has an edge, the Toronto condition forces every graph vertex to have full-cardinality degree.

Otherwise a full-sized induced copy can isolate that vertex by deleting neighbours, but the original isolates alone or their complement give an incompatible full-sized copy. A full-sized cone therefore gives a greatest or least point, and applying the graph observation to incomparability shows specialization is total.

In a total preorder without a least point the open complements of singleton closures cover, so countably many suffice by Lindelöfness. Every compact subset is in one of these countably many opens by nesting, hence bounded inside one of the corresponding compact upward cones. This gives a countable k-subcover from any k-cover. A least point gives compactness outright. For T₁ copies the cofinite countable topology is also compact and the countable discrete case is countable dense homogeneous. I lack a reduction of the uncountable T₁ case to countably many compact bounds.

### B091

**Partial result or failed approach.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Totally disconnected](../../../content/properties/totally-disconnected.md)

A hyperconnected Toronto candidate on omega_1 takes the sets of order type less than omega squared as the proper closed sets. This ideal is invariant under increasing enumeration of a full-size subset, and every infinite set contains a closed discrete subset of type omega, giving strong KC. But taking successive disjoint blocks each of type omega squared, each dense, all one-per-block selections have type omega and are closed.

At the opposite extreme the cofinite topology permits selections but infinite proper subspaces are countably compact and not closed. The missing step is a selection-friendly ideal with no infinite cofinite restriction which is still isomorphic on every full-cardinality subset, or a proof ruling out such a space.

### B099

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [k-Menger](../../../content/properties/k-menger.md) · [Subparacompact](../../../content/properties/subparacompact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Second countable](../../../content/properties/second-countable.md)

A swap of two comparable points reverses their comparison, so the specialization preorder is an equivalence relation. If there are κ=|X| many classes choose a transversal to force T₁ by Toronto. If there are fewer, bihomogeneity makes the classes equicardinal, so one has size κ for infinite X, forcing the indiscrete topology.

Finite and indiscrete spaces are second countable. In the T₁ case k-Menger implies Lindelöfness by applying the selection to the repeated finite unions of any cover without a finite subcover. Discrete X would then be countable. Homogeneity now excludes isolated points, so every nonempty open has complement smaller than κ by applying Toronto to that complement plus one point.

For a proper open cover take the stipulated sequence of refinements. At each level take a countable subcover. Every uniquely covered point is in the complement of the union of all members except one of that subcover. These are countably many proper closed sets per level. Hence κ has countable cofinality and X is uncountable. I cannot exclude a singular cardinal example with all those smaller pieces.

### B105

**Partial result or failed approach.**

**Required**  [$LC$](../../../content/properties/lc.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Hemicompact](../../../content/properties/hemicompact.md)

In the T₁ case any open smaller than the full infinite cardinal has all its subsets locally contractible, by adjoining the complement and applying Toronto. Its countable subspaces would then be discrete, as a path in a countable T₁ space is constant by the theorem on countable closed partitions of an interval.

Thus all its paths are constant by separability of path images, so it too must be discrete. This restricts the possible local behaviour considerably. The familiar ordinal initial-segment examples are Lindelöf only when some countable family of bounded segments covers or a maximum is present, giving a compact exhaustion cofinal for compacta. I cannot reduce arbitrary Toronto topologies to these cases or force hemicompactness from the potentially large path-connected neighbourhoods, especially without T₁.

### B109

**Partial result or failed approach.**

**Required**  [strategically Menger](../../../content/properties/strategically-menger.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md) · [Subparacompact](../../../content/properties/subparacompact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Strategic Menger implies Lindelöf by repeating a cover. In an infinite Toronto space a specialization comparison of distinct points forces a full-sized cone. Indeed in the comparability graph a vertex of smaller degree could be isolated by deleting its neighbours, but either the isolates alone or all nonisolates give an incompatible full-sized induced copy.

A full-sized cone gives a greatest or least point in X, hence comparability is total by the same graph argument for incomparability. A greatest point has its principal class open if the class is the orbit of the greatest point, as happens here by strong local homogeneity since all points of that class are indistinguishable.

That class then refines every nonempty open. A least point instead has the whole space as its only neighbourhood, forcing homogeneity by strong local homogeneity and hence indiscreteness. For T₁ spaces a scattered candidate cannot have any nonisolated point, since its open orbit is homogeneous and scattered and thus discrete.

If an isolated point exists at all, iterative Cantor–Bendixson removal leaves either a full-sized dense-in-itself copy, impossible, or a full-sized scattered part, forcing scatteredness. Thus in a candidate no point is isolated. All nonempty opens have smaller complements, by adjoining a point to the complement and using Toronto.

As in any Lindelöf space the unique membership loci of the refining covers are each countable unions of closed pieces, by taking a countable subcover and allowing as unique member just one of these at a time. Using a proper open cover this makes X a countable union of smaller closed sets. I cannot settle the remaining uncountable singular cardinal case.

### C003

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Countable type](../../../content/properties/countable-type.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

I can narrow a counterexample to a first countable homogeneous T₁ space of uncountable singular size κ of countable cofinality. Indeed countable or compact examples are excluded. There are countably many orbits by countable spread, since they are open. If one has size κ then Toronto gives homogeneity.

Otherwise there are no isolated points after discarding all singleton-open points, a countable set, so by Toronto there are none to start with. But retaining one point of one orbit and discarding the rest of that orbit would then create an isolate in a κ-sized subspace. Thus homogeneity holds. In the specialization preorder no point can have κ many successors, as they form a compact space with a point whose only neighbourhood is the whole.

Nor can it have κ many predecessors, since those have a dense singleton, forcing the homogeneous Toronto space to be indiscrete. Homogeneity thus bounds the number comparable to any point by a single cardinal below κ, so greedily selecting κ incomparable points gives T₁ by Toronto. The absence of isolates now implies every proper closed set has size below κ, by adjoining a single outside point.

For a compact countable-character L containing x, remove all of L except x. The remaining κ-sized subspace has a first countable point, giving first countability everywhere. The complements of a countable local base cover the punctured space, forcing countable cofinality. I cannot exclude the singular case or construct such a Toronto topology there.

### C026

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable spread](../../../content/properties/countable-spread.md) · [$k_1$-space](../../../content/properties/k1-space.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

The initial-segment topology on ω₁ gives Toronto and compact coherence (every point has a least compact open neighbourhood), countable spread and failure of Lindelöfness, hence failure of K-analyticity. But the singleton minimum is dense, precluding countable dense homogeneity. With the cocountable topology nonseparability fixes that issue but compact coherence fails since compact subsets are finite.

More generally an uncountable example cannot have isolated points. Their set is countable by spread, its closure cannot have full cardinality because Toronto would then give dense isolated points contrary to countable dense homogeneity, and the remaining full-size open subspace would have no isolated points. So every proper closed subset must have smaller cardinality, since adjoining one outside point to a large closed subset would create an isolate. I cannot reconcile this concentration with compact coherence and the dense-set condition.

### C033

**Partial result or failed approach.**

**Required**  [Selectively pseudocompact](../../../content/properties/selectively-pseudocompact.md) · [Semilocally contractible](../../../content/properties/semilocally-contractible.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [No infinite discrete subspace](../../../content/properties/no-infinite-discrete-subspace.md)

For countable cardinality Toronto would transfer discreteness from the given infinite discrete subset, contradicting selective pseudocompactness. Semilocal contractibility forces all path components to be open, since the whole contracting neighbourhood lies in one path component. The uncountable cocountable topology has the discrete subsets and the selection property but every path has finite image by anticompactness and is constant. I do not know how to force that obstruction for all uncountable Toronto spaces.

### C047

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md) · [$W$-space](../../../content/properties/w-space.md)

**Excluded**  [Symmetrizable](../../../content/properties/symmetrizable.md)

A crowded Toronto space must have small complement for every nonempty open set: otherwise add a single point of that open to the full-sized complement to make an isolated point. Uncountable cocountable spaces are natural Toronto examples with open orbits but the first player cannot force convergence there, since fresh distinct responses never converge.

Cofinite spaces allow the first player to forbid previous responses, but they are symmetrizable. On each infinite cardinal κ there is a family of at most κ maps into N such that on every infinite set one of them is unbounded. Prove this inductively by including families on all smaller initial segments extended by zero, and a cofinal rank map if κ has countable cofinality, since it suffices to test countably infinite subsets.

Assign each map h to distinct points y for each integer n, setting h_y=h and n_y=n (use arbitrary defaults elsewhere). For x≠y take distance 1/(1+max(h_y(x),h_x(y),n_x,n_y)). A set closed by the ball test containing an infinite A must contain all representatives of a map unbounded on A, and their unbounded n_y force the whole space. Finite sets pass the test. This rules out the natural alternative and I have no other construction or general impossibility proof.

### C048

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [$k_1$-space](../../../content/properties/k1-space.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Homogeneity and failure of σ-relative compactness with countable spread rule out isolated points, so every nonempty open has complement of smaller cardinality by restricting to the complement together with one point. The cocountable topology on an uncountable set has the size, homogeneity and Toronto behaviour, but all its compact subsets are finite, so the compact-intersection criterion would incorrectly make every set closed. The cofinite topology instead is compact. I cannot interpolate while keeping the full-cardinality subspace condition.

### C057

**Partial result or failed approach.**

**Required**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md)

A candidate is noncompact with no isolated points, so every nonempty open has small complement: otherwise one point adjoined to that complement gives an isolated point in a full-sized subspace. If all compacta were finite the Lindelöf Σ network would force countability, since infinite successive intersections about a finite compactum allow choosing a sequence of distinct points eventually in every open superset, making an infinite compactum.

In the countable case every nonempty open would be cofinite, giving compactness. In the general case an infinite compactum may have empty interior and the network need not consist of neighbourhoods. I cannot exclude those possibilities or construct a Toronto example.

### C068

**Partial result or failed approach.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

Open orbits and Toronto force a nondiscrete candidate to have no isolated points: the isolated orbit and its complement are open, and one of them has full size. Thus all nonempty opens have small complement by adjoining a single point to the complement, so the action must be transitive. The uncountable cocountable topology has the required failure of hereditary separability but a point outside an uncountable set is in its closure without any countable witness.

Using instead the ideal of subsets of ω₁ of order type below ω² gives a Toronto topology of countable tightness, but successive disjoint blocks of length ω² defeat finite fan selections. I cannot reconcile fan tightness with this kind of self-similarity.

### D005

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

On ω₁ the topology whose proper closed sets have order type below ω² gives an anticompact Toronto space: all full-sized suborders are isomorphic and every infinite set contains a closed discrete set of type ω. It has no countable π-base since one can pick an increasing ω-sequence meeting every member of any proposed countable family of nonempty opens and take its open complement.

For each ω-cover choose successively distinct members including increasing finite portions of the countable omissions of all previous choices, eventually including each omitted point forever. This is possible since any finite set is included in infinitely many members, and gives grouping into singleton blocks.

But fan tightness fails at a point outside ω³ by taking successive disjoint blocks of type ω² within ω³. Each is dense while any finite selections together have type at most ω. I have no ideal giving both the required finite selections and invariance on all full-sized restrictions, or proof excluding other topologies.

### D019

**Partial result or failed approach.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [Toronto](../../../content/properties/toronto.md) · [Unique sequential limits](../../../content/properties/unique-sequential-limits.md)

There is a near-example on a set of size continuum using complements of the ideal generated by finite sets and a maximal almost disjoint family of countable infinite sets. Every infinite set meets a generator infinitely, so compact sets are finite and convergent sequences eventually constant at their limits.

A sequence of positive sets admits a positive selection by splitting the indices into infinitely many infinite blocks. In each choose distinct points avoiding finitely many previously recorded generators, then record a new generator met infinitely often. Nonempty opens have countable complements, so requiring the next selected k-cover member to cover longer and longer initial parts of all earlier lists of missed points wins strategically on finite subsets.

I cannot ensure the ideal is isomorphic to its restriction to every continuum-sized subset. Replacing it by the permutation-invariant ideal of all countable sets destroys even countable tightness.

### D027

**Partial result or failed approach.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Small diagonal](../../../content/properties/small-diagonal.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Countably many open sets](../../../content/properties/countably-many-open-sets.md)

In the countably infinite case, Ramsey gives an infinite subspace whose specialization pattern in enumeration order is constant on ordered pairs. If the points are indistinguishable, or form a chain, there are only countably many opens. If incomparable they are T₁. No nonempty open can then have infinite complement, as retaining only one point of the open would give an infinite subspace with an isolated point, impossible by Toronto and anti-Urysohn.

Hence only countably many opens occur. In the uncountable case small diagonal forces only countably many distinct specialization pairs, since the closure of each such pair contains a diagonal point. Remove their endpoints and use Toronto to obtain T₁. Every nonempty open has complement of size less than |X|, since otherwise keeping just one of its points along with its complement makes a full-size subspace with an isolated point, impossible by T₁ and anti-Urysohn.

This rules out cardinality ω₁ since then any uncountable collection of disjoint pairs accumulates at every diagonal point. At larger cardinalities I cannot force an uncountable collection of pairs with the same effect when proper closed sets may themselves be uncountable.

### D039

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Pointwise countable type](../../../content/properties/pointwise-countable-type.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Well-filteredness excludes an infinite T₁ cofinite subspace, by using the filtered family of its tails, which are compact and saturated in the T₁ case. More generally a compact T₁ Toronto space of infinite size would make all full-sized tails compact, contradicting well-filteredness. In a non-discrete T₁ Toronto space there are no isolated points, since one can pass to all isolated points or remove them while retaining cardinality.

Each nonempty open then has complement of smaller cardinality by adjoining one isolated witness to that complement. If the cardinal has uncountable cofinality, an intersection of countably many such opens still has full cardinality. A compact set of countable outer character would be such an intersection by T₁, giving the compactness contradiction. This leaves countable cofinality and the absence of T₁, where the saturation and cardinal steps do not suffice.

### D073

**Partial result or failed approach.**

**Required**  [Path connected](../../../content/properties/path-connected.md) · [Toronto](../../../content/properties/toronto.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

The D property forces some closed point: any member of a nonempty closed discrete kernel has closed singleton. All full-sized subspaces have the property by Toronto, so the nonclosed points cannot have full size. Restricting to the closed points shows X itself is T₁. Path connectedness and Toronto then force every nonempty open to have complement of smaller size, since a full-sized complement plus one point from the open would have an isolated point.

No compact subset can have full size, or all full-sized subsets would be compact and tails of a well-order would violate well-filteredness. Path images are compact, so must be small. I do not see how to remove all nontrivial small path images in a single full-sized subspace. Well-filteredness alone does not give ordinary Hausdorff uniqueness of paths from their values on a dense set.

### D078

**Partial result or failed approach.**

**Required**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Hurewicz](../../../content/properties/hurewicz.md)

A large singleton closure would give, by Toronto, a dense singleton in X. Repeatedly choosing dense singletons in the full-sized remainders then gives a full-sized subspace linearly ordered by specialization, so by Toronto the opens are nested. Para-Lindelöfness gives Lindelöfness for nested opens, and finite selections along countably increasing subcovers give Hurewicz there.

If all singleton closures are small, any point with a small neighborhood can be made clopen in a full-sized subspace by deleting the rest of that neighborhood and its singleton closure. Toronto would allow three successive clopen singletons and noncommuting permutations. This leaves the possibility that every nonempty open has small complement (otherwise retain a single point of it). I cannot settle the non-Hurewicz and automorphism constraints in this remaining hyperconnected case.

### D097

**Partial result or failed approach.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [$k_2$-Hausdorff](../../../content/properties/k2-hausdorff.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

On ω₁ the topology of final segments minus sets of order type below ω² has a strong hereditary symmetry, since every full-sized suborder has the same type. It is hereditarily Lindelöf by co-countability, and anticompact since every infinite set contains a closed discrete subset of order type ω. Thus maps from compact Hausdorff domains have finite discrete image, giving k₂-Hausdorffness.

An uncountable T₁ space cannot have a Markov win, since at a fixed inning at most one point belongs to every possible response (there are covers separating any two), so a point outside the countable list can be missed throughout. However strong fan tightness fails at 0 using successive disjoint intervals of type ω². Each is positive and any transversal has type ω. Maximal almost disjoint ideals can repair the selection property but I have no corresponding Toronto argument.

### D105

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Locally σ-compact](../../../content/properties/locally-sigma-compact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

A compact subset of full cardinality would make X compact by Toronto, contrary to the negative condition. If there is a relatively clopen singleton in a full-size subspace, Toronto allows choosing successively such points in the remainders for |X| steps. Their subspace is T₁ scattered, hence X is too.

Then all compact sets are finite: by induction on compact scattered height the last nonempty derivative is finite and every neighborhood of it leaves a compact set of smaller height, hence finitely many points. An injective sequence would have a subsequence tending to one of the last points (otherwise thin successively to avoid one neighborhood at each). This reduces that case to a locally countable scattered Toronto space. Countable spread obstructs large discrete subsets but I cannot rule out uncountably many scattered levels or finish the case lacking clopen singletons.

### D111

**Partial result or failed approach.**

**Required**  [Lindelöf square](../../../content/properties/lindelof-square.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Compact](../../../content/properties/compact.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

The natural countable example with finite initial segments as proper opens is Toronto and fails the D-condition but has trivial homeomorphism group. More generally, if some singleton has a full-size closure, Toronto gives a dense singleton. Choosing dense singletons in successive remainders for |X| steps produces a full-size chain of specialization with earlier points dense in the tails.

Toronto and noncompactness exclude an indiscrete class of full size, but controlling indistinguishable classes and the general case of small closures is harder. I cannot combine noncommuting homeomorphisms with failure of the D-condition under the square constraint.

### E011

**Partial result or failed approach.**

**Required**  [k-Rothberger](../../../content/properties/k-rothberger.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Completely Baire](../../../content/properties/completely-baire.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

A simple Toronto test case is the topology of complements of sets of size below a singular cardinal kappa of countable cofinality on a set of that size. It is non-Baire and permits no convergent injection, but a proper closed set of uncountable smaller size is discrete, obstructing Lindelöfness. The latter is required by k-Rothberger: if an open cover has no finite subcover, take its finite unions as a k-cover and repeat.

In contrast on omega-one the cocountable topology leaves all proper closed subsets discrete and is Baire itself, hence completely Baire. I have no way of introducing a non-Baire closed subspace while preserving the full-cardinality homogeneity and the covering constraint.

### E025

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Fréchet–Urysohn](../../../content/properties/frechet-urysohn.md)

For an infinite X of cardinal κ, if a nonempty open set has complement of size κ then adjoining just one of its points to the complement gives a κ-sized subspace with an isolated point. By Toronto every κ-sized subspace then has an isolated point. A countable network rules this out for uncountable κ by deleting successive isolated points for ω₁ steps and assigning each a distinct isolating network member.

Thus in the uncountable case all nonempty opens have small complement. Cofinite topology works for this restriction but is Fréchet, while the cocountable topology on an uncountable set fails the network condition since no countable set is dense. I did not classify the possible intermediate topologies.

### E033

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

In an infinite nondiscrete example any open set with complement of full cardinality must consist of isolated points. Indeed its two-point subsets can be made open in full-size subspaces by adjoining the complement, and local injective path connectedness makes a two-point open set discrete. Removing all isolated points, if fewer than the full cardinal, cannot create new ones by the same observation.

Toronto therefore gives either discreteness or no isolated points. In the latter case a nonconstant injective path is necessary, and if the cardinality is continuum then its compact image is homeomorphic to the whole space, making the k-game vacuous. I could not handle larger spaces with only small complements of nonempty opens and without T1 or Hausdorff assumptions.

### E054

**Partial result or failed approach.**

**Required**  [k-Menger](../../../content/properties/k-menger.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

k-Menger implies Lindelöf by applying the constant sequence of the k-cover of finite unions from a cover with no finite subcover. Any compact subspace of full cardinality would make X compact by Toronto, so in particular every path has smaller image. If X has no isolated points, every nonempty open set must have complement of smaller size, since otherwise adjoining just one point to that complement gives a full-sized subspace with an isolated point.

In that case the space is hyperconnected, hence path connected by local path connectedness. I cannot reduce the resulting union of small compact path images to countably many, or construct a Toronto example where this fails.

### E064

**Partial result or failed approach.**

**Required**  [Small diagonal](../../../content/properties/small-diagonal.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md) · [Totally path disconnected](../../../content/properties/totally-path-disconnected.md)

The failure of ω-Menger implies uncountability. There can be only countably many off-diagonal comparable pairs in the specialization order, since the closure of each such pair meets the diagonal. Removing their endpoints and applying Toronto therefore gives T₁. If there is an isolated point, recursively isolating points in the remaining full-sized subspaces constructs a full-sized scattered subspace, so X would be scattered and have no nonconstant paths.

Otherwise every nonempty open set has smaller complement, by adjoining one point to the complement. At size ℵ₁ this contradicts small diagonal using ℵ₁ disjoint pairs, but for larger size smaller complements need not be countable. I cannot eliminate that case.

### E070

**Partial result or failed approach.**

**Required**  [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Path connected](../../../content/properties/path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

If a nonempty open set has size below the infinite size kappa of X, remove all but one point of it and use the Toronto property. There is then an isolated point, impossible for connected T1 examples. In the non-T1 case its closure must have full size, since otherwise removing the other points of that closure gives a disconnected full-sized subspace.

On a full-sized point closure there is a generic point in every nonempty open set, so the original space then has such a point and para-Lindelöfness implies Lindelöfness. The obvious Toronto examples from initial segments of kappa have this issue. For uncountable cofinality they fail para-Lindelöfness via the bounded initial segments, and at countable cofinality their compact bounded closed initial segments are cofinal among compact sets, giving k-Rothberger. I cannot rule out more general co-small open topologies or build a suitable one.

### E077

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

In the T₁ case an infinite cofinite subspace is impossible: a countable subset of it has decreasing nonempty compact saturated tails with empty intersection. Also, in a hereditarily separable space there is no left-separated sequence of type ω₁. This puts conflicting constraints on an uncountable Toronto example but does not rule out all such spaces. In the non-T₁ case initial-segment topologies have a singleton π-base, and final-segment topologies on ordinals of uncountable cofinality are not separable. I have no classification ruling out other specialization orders.

### E079

**Partial result or failed approach.**

**Required**  [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [σ-connected](../../../content/properties/sigma-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

If there are no isolated points, every nonempty open set has smaller complement by Toronto. Then any locally countable family of nonempty open sets is countable by hyperconnectedness, so para-Lindelöf implies Lindelöf. The uncountable cocountable topology is σ-connected and Toronto but is k-Menger: compacta are finite, and one can recursively reduce a sequence of ω-covers to choices covering all finite subsets.

At each stage target a finite subset of the countable union of previously missed sets, scheduling all such finite subsets by dovetailing. Every finite set eventually has its missed points targeted together. I cannot force failure of this argument in a larger Toronto topology while keeping para-Lindelöfness and σ-connectedness.

### E083

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [$k_2$-space](../../../content/properties/k2-space.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

A possible example has uncountable size κ because a countable space is σ-compact. Every nonempty open set must have complement of size less than κ. Otherwise adjoining one point to the complement gives an isolated point in a full-size subspace, so Toronto yields one in X. Its orbit is countable by spread, and removing all isolated points leaves a full-size open subspace since the orbits are open, a contradiction.

Thus there is only one orbit. In the T0 case the space must be T1: remove the proper specialization predecessors of a point whose closure is proper, leaving a full-size subspace with a closed singleton, and use homogeneity and Toronto. A homogeneous T0 space with more than one point cannot have all singleton closures equal to X. The uncountable cocountable topology has much of this behaviour but every compact image is finite there, so the k2 test fails. I could not classify homogeneous Toronto topologies allowing infinite compact images but no countable compact cover.

### E090

**Partial result or failed approach.**

**Required**  [k-Menger](../../../content/properties/k-menger.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

If there is an isolated point then every full-sized subspace has one. Removing isolated points recursively for kappa steps gives a scattered subspace of full size kappa, hence X itself is scattered. The continuous image of a nonconstant injective interval path has no isolated point by injectivity, so local injective path connectedness then makes X discrete.

An uncountable discrete space is not k-Menger by repeating the cover of all finite sets. Otherwise a nontrivial injective interval path must exist and kappa is at least continuum. Equality cannot occur because its image has a countable network by taking images of a countable interval base, hence is hereditarily separable and would be homeomorphic to X. For larger kappa every proper closed subset must be smaller than kappa, since adjoining one exterior point would otherwise give an isolated point in a full-sized subspace. I cannot exclude such large spaces with small path images.

### F023

**Partial result or failed approach.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Path connected](../../../content/properties/path-connected.md) · [Small diagonal](../../../content/properties/small-diagonal.md) · [Toronto](../../../content/properties/toronto.md)

The small diagonal makes the collection of distinct comparable pairs countable, since each such pair already has a diagonal point in its closure. Deleting their endpoints gives a full-size T₁ subspace, hence the space itself is T₁. It has no isolated point by path connectedness, so Toronto forces the complement of every nonempty open set to have size less than c: otherwise adjoin one point of the open set to that complement.

This contradicts small diagonal if c=ω₁, by considering ω₁ pairs with distinct first and distinct second coordinates, as every neighbourhood square would catch some pair of every uncountable subfamily. For larger c the small complements need not be countable and I could not show that paths or Toronto still yield this contradiction.

### F028

**Partial result or failed approach.**

**Required**  [Countably pracompact](../../../content/properties/countably-pracompact.md) · [Has a point-countable base](../../../content/properties/point-countable-base.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

An uncountable candidate of size κ with a proper closed subset of size κ has an isolated point by adjoining an outside point and using Toronto. Iteratively deleting isolated points gives a right-separated sequence of length κ. A point-countable base allows one to pick infinitely many of these isolated in a subspace of size κ: choose successive isolating basic sets missing all earlier selected points by skipping countably many indices, and retain the entire tail beyond the choices when possible.

If cf κ is uncountable this gives the full-size tail. Such isolated points must have a cluster in every full-size subspace retaining them, so their cluster set has size κ. It is in the closure of a countable set and hence second countable by the point-countable base. This reduces that case to second countability.

If every nonempty open has complement of size &lt;κ and κ is regular uncountable, recursively choose κ points with every neighborhood of each containing all later choices, using the countable local bases. The resulting subspace is Rothberger, a contradiction. I could not eliminate the remaining second countable and singular cases.

### F037

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Countably metacompact](../../../content/properties/countably-metacompact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

For an uncountable crowded T₁ Toronto space of size κ, every nonempty open has complement of size below κ, or one can make an isolated point in a full-size subspace. When cf κ is uncountable this makes every countable family of nonempty opens intersect, so countable metacompactness gives countable compactness.

Every proper closed F then has all subspaces countably compact by adjoining X minus F and applying Toronto. Without injective convergent sequences, every infinite T₁ subspace contains a countably infinite discrete subset: recursively choose one point and an infinite remainder avoiding one of its neighbourhoods, then use T₁ to exclude earlier points. Thus all proper closed sets would be finite, giving convergent sequences. I cannot treat the remaining cases, especially singular cardinality of countable cofinality or a scattered space. The co-countable topology itself fails countable metacompactness.

### F050

**Partial result or failed approach.**

**Required**  [Hurewicz](../../../content/properties/hurewicz.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Countable](../../../content/properties/countable.md)

Reznichenko implies T₁ by considering singleton sets. Hurewicz implies Lindelöf by constant sequences of covers. Thus the local k-networks yield a global countable network using a countable neighborhood subcover and the singleton test. The space cannot have an isolated point: otherwise Toronto lets one remove isolated points successively for ω₁ steps, requiring distinct network members at each step.

Nor can any proper closed set have full size, since adjoining just one point would isolate it. In particular every nonempty open is co-small. I cannot convert the disjoint finite blocks from Reznichenko into compact subsets that would contradict the k-network condition. In particular a network for singletons need not be a base.

### F053

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

The square assumption gives Lindelöfness. If all countable sets are closed and the space is uncountable with all nonempty opens co-countable, one assigned neighborhood leaves a countable remainder, and its center together with the remainder is a closed discrete kernel. This disposes of the co-countable topology, which is Toronto and vacuously countable dense homogeneous.

For a cofinite topology finite kernels suffice. I cannot show that Toronto together with the dense-set symmetry forces either such small remainders or a discrete kernel for an arbitrary assignment. In particular the symmetry imposes no restriction on a nonseparable candidate.

### F091

**Partial result or failed approach.**

**Required**  [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Strongly star-compact](../../../content/properties/strongly-star-compact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Strong star-compactness and para-Lindelöfness imply Lindelöfness: in a locally countable open refinement, the members containing one of the finitely many star centers form a countable cover. A co-countable example would be ω-Rothberger. After choosing each member, enumerate its countable complement and require each new member to contain longer finite prefixes of earlier lists.

Then each point is eventually in all selections. A compact Toronto space with a generic point likewise causes trouble if it has a point whose only neighborhood is X, since there are no ω-covers. I cannot show that the Lindelöf Toronto hypothesis always reduces the ω-cover problem to these cases.

### F099

**Partial result or failed approach.**

**Required**  [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Strongly star-compact](../../../content/properties/strongly-star-compact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

A non-powerfully-Lindelöf example cannot be compact or countable (a countable space has a countable network, as does its countable power). If uncountable of size κ and containing an isolated point, Toronto lets one recursively remove isolated points through ω₁ stages, each isolated in the remainder. Each removed point has a countable open neighbourhood in X, so by local injective path connectedness it is already isolated in X.

Take a countably infinite set D of these isolated points. The outside accumulation set cl D minus D must have size κ, since otherwise removing it leaves a full-size subspace with an infinite clopen discrete set, contradicting strong star compactness via the singleton cover and the complement. Then cl D itself would be homeomorphic to X, making X separable despite uncountably many isolated points.

Thus no isolated points are possible, and every proper closed set has size below κ, since otherwise adjoining one outside point isolates it in a full-size subspace. Any nontrivial injective path has compact image of continuum size, so κ must exceed continuum by Toronto. I could not handle such larger cardinals. Co-small complement topologies offer strong stars but the versions closing all countable sets exclude these compact path images.

### F101

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

A countable space has δ by successive choices covering the first n points. In an uncountable Toronto space with countable network there cannot be an isolated point, since removing isolated points successively through ω₁ stages would produce a right-separated sequence, impossible with a countable network (each separating neighbourhood requires a different network member).

Thus each proper closed set has size strictly less than X, since adjoining a point outside a full-sized closed set would produce an isolated point. For size ℵ₁ this suffices: all proper closed sets are countable. Starting with a nonempty ω-cover member, choose subsequent nonempty members covering ever longer finite initial portions of enumerations of all previous complements, by a diagonal schedule.

Every point is then eventually covered, giving δ. Countable network together with T₀ bounds the size by continuum since point membership patterns in the network distinguish the points. In the absence of T₀ the same bound holds unless indiscrete. Indeed if there are as many indistinguishability classes as points take a full transversal, and if there are fewer, either a class has full size or deleting all classes of the minimum size preserves full cardinality but changes that minimum. I cannot show the needed control on proper closed sets at cardinals above ℵ₁ or give a counterexample there.

### F102

**Partial result or failed approach.**

**Required**  [Lindelöf square](../../../content/properties/lindelof-square.md) · [Open path components](../../../content/properties/open-path-components.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

The square condition implies Lindelöfness, and open path components give a countable decomposition. If the cardinal has uncountable cofinality, one component has full size, so by Toronto the whole space would be path connected. A nontrivial connected T₁ example would have to have every nonempty open set with small complement, since otherwise a full-size subspace could acquire an isolated point.

Co-countable topologies provide Lindelöf behaviour but their paths are constant: the image lies in the closure of a countable dense image and countable subspaces are discrete. Initial-segment ordinal examples can be joined by specialization paths, but a countable cofinal sequence giving Lindelöfness also gives a countable cover by compact segments. I could not settle the remaining Toronto possibilities.

### O012

**Partial result or failed approach.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Countable and σ-compact spaces are K-analytic by taking compact values depending only on the first index coordinate. Also k-Lindelöf implies Lindelöf by using finite unions of an open cover with no finite subcover. For an infinite Toronto space of cardinal κ, either an indistinguishability class has size κ, making the space indiscrete, or the space is T₀.

Indeed with κ classes take a transversal, and with fewer smaller classes one can create a singleton class by deleting the rest of one class, whereas deleting all singleton classes leaves κ points with none. In the T₀ noncompact case every principal upper cone in the specialization order has size below κ, since it is compact.

If any lower cone has size κ, the space has a greatest point by Toronto. Then every κ-sized subspace has a greatest point. Two incomparable points would contradict this by deleting their upper cones except for the two points themselves. Hence the order is linear. Otherwise all comparability neighbourhoods have size below κ.

One can isolate a point from all comparabilities in a κ-sized subspace, so X has such a point. If the points with a distinct comparable partner numbered κ, they alone would give a full subspace with no such isolated point. Thus deleting them gives a full antichain, implying T₁. In the linear case a Lindelöf space is σ-compact.

Without a least point the proper open complements of the principal lower cones cover, and from a countable subcover the corresponding compact upper cones also cover. In the remaining T₁ case the co-countable topology on an uncountable set is Toronto and k-Lindelöf (compact sets are finite and finite powers are Lindelöf by successive treatment of the countably many excluded coordinate slices), but it fails even countable tightness.

Allowing complements of subsets of ω₁ of order type below ω² instead allows countable witnesses, yet still fails fan tightness by taking successive disjoint blocks of type ω²: finitely many selections in each have type at most ω. I cannot settle the T₁ case with the required fan selection.

Related arguments include [O011](star.md#o011), [O099](toronto.md#o099), [O117](toronto.md#o117).

### O029

**Partial result or failed approach.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

For an infinite Toronto space of cardinal k the specialization preorder reduces the alternatives considerably. If some indistinguishability class has size k the space is indiscrete. If there are k classes take a transversal, forcing T0. Otherwise the union of nonsingleton classes has size k even after omitting one such class.

This gives a full-size subspace with no singleton class, but putting one point of the omitted class back gives the opposite, impossible. In the T0 case if the order is not equality, points comparable only to themselves cannot have full cardinality. Removing all of them gives a full-size subspace with none, so no point can be made order-isolated by deleting fewer than k other points.

Hence each point has k comparable points, giving a full-size upper or lower cone and therefore a least or greatest element by Toronto. Every full-size subset has the same endpoint property. Successively taking minima (or maxima) through the initial ordinal k produces a full-size linear suborder of that type or its reverse, so the space would be rigid.

In the linear-order case a minimum gives compactness, and in reverse uncountable ordinal order a locally finite network layer has finite trace on each bounded initial segment, since all neighbourhoods of its final point contain that segment. The first uncountable ordinal itself cannot have such a network: each countable initial segment meets only finitely many members per layer, hence even the whole first uncountable ordinal meets only finitely many per layer, while each successor requires a different member with that successor as maximum.

A countable space is K-analytic. Thus it remains to understand the uncountable T1 case. Finite generation of H_0 forces finitely many path components, hence one has full size, and Toronto gives path connectedness. Proper closed sets are small by adjoining an outside point. If k has uncountable cofinality, taking a neighbourhood meeting only finitely many members of each respective layer leaves an intersection of full size with countable network.

Then points are G-delta by T1 and hereditary Lindelöfness, impossible since countably many small closed sets cannot cover all but one point. I cannot exclude singular k of countable cofinality. Unbounded compact sizes there would give a full-size countable union of compacta and K-analyticity, but a uniform smaller bound on compact sizes is not yet a contradiction.

Related arguments include [O058](toronto.md#o058), [O100](toronto.md#o100).

### O032

**Partial result or failed approach.**

**Required**  [Rothberger](../../../content/properties/rothberger.md) · [Symmetrizable](../../../content/properties/symmetrizable.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Symmetrizability gives T₁ and Rothberger gives Lindelöfness. A noncompact Lindelöf T₁ space contains a countably infinite closed discrete set by picking points escaping longer finite prefixes of a countable cover without finite subcover. Hence a countably infinite candidate would be discrete by Toronto and then σ-locally compact.

In an uncountable nondiscrete symmetrizable space some injective sequence converges, by using the balls at a nonisolated point. The set of points lying in a nontrivial convergent sequence is large by Toronto, but this alone does not make every point a limit, since the sequence witnesses may use points which are not limits themselves.

If a candidate has all points as such limits and has unique sequential limits, this is impossible: every full-sized subset must send a sequence to each outside point by adjoining that point. In a symmetrizable space with unique sequential limits these sequences are distance-convergent, since a subsequence staying a positive distance away would have closed range by the ball test (no other outside point can be a subsequence limit).

Thus each positive ball has small complement, giving a sequence simultaneously distance-converging to two points by intersecting shrinking balls. The obstacle is extending this argument to general symmetrizable spaces with possible multiple limits or exceptional points.

### O041

**Partial result or failed approach.**

**Required**  [Arc connected](../../../content/properties/arc-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Para-Lindelöf](../../../content/properties/para-lindelof.md)

Arcs force T₁ and cardinality at least c in any nonsingleton candidate. At size c an arc would be a full-sized subspace, so the space would be a compact interval by Toronto, contradicting the negative condition. More generally any nonempty open must have complement of size below the whole cardinality, since otherwise keeping only one of its points along with that complement would yield a full subspace with an isolated point.

Thus the space is hyperconnected, so para-Lindelöf would be equivalent here to Lindelöf (a locally countable family of nonempty opens is countable). At sizes above c the embedded arcs are small, and disjoint open sets in an arc need not be disjoint as ambient open sets. I cannot exclude such a large hyperconnected space with arcs in every full-sized subspace or build a Toronto topology realizing this.

### O047

**Partial result or failed approach.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Menger](../../../content/properties/menger.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Finite generation in degree zero gives finitely many path components. The space would have to be uncountable, since σ-compactness gives K-analyticity using compact values indexed by the first Baire coordinate. One component therefore has full cardinality, and Toronto forces path connectivity of the entire space and every full-cardinality subspace.

Conversely every compact set must have smaller cardinality or Toronto would make the whole space compact. I could not show that Menger plus this large-subspace path connectivity yields an upper semicontinuous compact parametrization. The usual ordinal-chain examples have a countable cofinal compact covering as soon as they are Lindelöf.

### O058

**Partial result or failed approach.**

**Required**  [Nontrivial point stabilizers](../../../content/properties/nontrivial-point-stabilizers.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Artinian](../../../content/properties/artinian.md)

For an infinite Toronto space of cardinal k the specialization preorder reduces the alternatives considerably. If some indistinguishability class has size k the space is indiscrete. If there are k classes take a transversal, forcing T0. Otherwise the union of nonsingleton classes has size k even after omitting one such class.

This gives a full-size subspace with no singleton class, but putting one point of the omitted class back gives the opposite, impossible. In the T0 case if the order is not equality, points comparable only to themselves cannot have full cardinality. Removing all of them gives a full-size subspace with none, so no point can be made order-isolated by deleting fewer than k other points.

Hence each point has k comparable points, giving a full-size upper or lower cone and therefore a least or greatest element by Toronto. Every full-size subset has the same endpoint property. Successively taking minima (or maxima) through the initial ordinal k produces a full-size linear suborder of that type or its reverse, so the space would be rigid.

The indiscrete case is Artinian and the rigid case fails the stabilizer condition. In the T1 case a countable path-connected space is trivial by the closed-partition theorem for the interval. Every proper closed set has size below k since otherwise adjoining one point gives a full-size space with an isolated point.

If k has uncountable cofinality, for each network layer take an open neighbourhood meeting only finitely many members. Their intersection has full size, hence gives the whole space a countable network by Toronto. Then points are G-delta by T1 and hereditary Lindelöfness, contradicting uncountable cofinality.

A compact example would make every locally finite layer finite but this alone does not settle the countable-cofinality case. I cannot finish the analysis of uncountable T1 spaces of countable cofinality. The cofinite candidate fails because every complement of a singleton is compact and would be a finite union from a countable k-network.

Related arguments include [O029](toronto.md#o029), [O100](toronto.md#o100).

### O060

**Partial result or failed approach.**

**Required**  [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Reznichenko forces T1 by testing the closure of a singleton. In an infinite connected T1 Toronto space every proper closed subset has smaller cardinality, since otherwise adjoining a point gives a full-size subspace with an isolated point. On an uncountable initial ordinal the topology whose proper closed sets have order type below omega squared gives finite-block convergence by choosing the nth finite block across the first n successive omega blocks of a positive set.

It is Toronto, but every infinite subset has an infinite closed discrete subsequence, so it cannot contain a nonconstant path. I cannot preserve the T1 path-connected requirement while breaking sigma-relative compactness.

### O061

**Partial result or failed approach.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

A finite space has countable π-character, so finite generation of H₀ gives a full-cardinality path component and Toronto implies path connectivity. A compact subset of full size is impossible because compact spaces are vacuously k-Rothberger. The ordinal initial-segment topology gives Toronto examples failing k-Rothberger for uncountable cofinality and has a dense open singleton, hence countable π-character. Reversing the orientation can increase π-character but makes the whole ordinal compact. I could not reconcile the two failures while retaining the requirement on every subspace of full cardinality.

### O099

**Partial result or failed approach.**

**Required**  [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Pointed contractions at every point](../../../content/properties/pointed-contractions.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

A compact space is strategically Menger. For an infinite Toronto space of cardinal κ, either an indistinguishability class has size κ, making the space indiscrete, or the space is T₀. Indeed with κ classes take a transversal, and with fewer smaller classes one can create a singleton class by deleting the rest of one class, whereas deleting all singleton classes leaves κ points with none.

In the T₀ noncompact case every principal upper cone in the specialization order has size below κ, since it is compact. If any lower cone has size κ, the space has a greatest point by Toronto. Then every κ-sized subspace has a greatest point. Two incomparable points would contradict this by deleting their upper cones except for the two points themselves.

Hence the order is linear. Otherwise all comparability neighbourhoods have size below κ. One can isolate a point from all comparabilities in a κ-sized subspace, so X has such a point. If the points with a distinct comparable partner numbered κ, they alone would give a full subspace with no such isolated point.

Thus deleting them gives a full antichain, implying T₁. In the linear case every point a admits a pointed contraction. The pointwise maximum of the identity and the constant a is continuous since all opens are upper sets, and it dominates both maps while fixing a. Using this maximum at all intermediate times with the two maps at the endpoints gives the homotopy.

In the T₁ case rational acyclicity requires path connectedness, which rules out nontrivial countable spaces by Sierpiński's theorem on closed partitions of an interval. In an uncountable connected Toronto space every nonempty open has small complement since keeping just one point of it could otherwise create an isolated point in a full-sized subspace. I cannot settle whether paths and rational acyclicity force pointed contractions or a winning covering strategy in that remaining case.

Related arguments include [O011](star.md#o011), [O012](toronto.md#o012), [O117](toronto.md#o117).

### O100

**Partial result or failed approach.**

**Required**  [Acyclic](../../../content/properties/acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Metacompact](../../../content/properties/metacompact.md)

For an infinite Toronto space of cardinal k the specialization preorder reduces the alternatives considerably. If some indistinguishability class has size k the space is indiscrete. If there are k classes take a transversal, forcing T0. Otherwise the union of nonsingleton classes has size k even after omitting one such class.

This gives a full-size subspace with no singleton class, but putting one point of the omitted class back gives the opposite, impossible. In the T0 case if the order is not equality, points comparable only to themselves cannot have full cardinality. Removing all of them gives a full-size subspace with none, so no point can be made order-isolated by deleting fewer than k other points.

Hence each point has k comparable points, giving a full-size upper or lower cone and therefore a least or greatest element by Toronto. Every full-size subset has the same endpoint property. Successively taking minima (or maxima) through the initial ordinal k produces a full-size linear suborder of that type or its reverse, so the space would be rigid.

The indiscrete case is metacompact and the rigid case has abelian homeomorphism group. In the T1 case path connectedness implies each proper closed set has size below k by adjoining one outside point. The cofinite topology has noncommuting homeomorphisms but is compact, while replacing finite exceptions by sets of order type below omega squared permits arbitrary finite permutations and nonmetacompactness but leaves every compact subset finite. I cannot rule out a more general T1 Toronto topology retaining paths.

Related arguments include [O029](toronto.md#o029), [O058](toronto.md#o058).

### O111

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Toronto](../../../content/properties/toronto.md) · [Unique sequential limits](../../../content/properties/unique-sequential-limits.md)

**Excluded**  [Countable-dimensional](../../../content/properties/countable-dimensional.md)

Unique sequential limits implies T1. A countable network gives a finer second countable metric topology by taking network members and their complements as a subbase, but its clopen base need not work in the original topology. In an uncountable Toronto example there can be no isolated point. Otherwise repeatedly selecting a relatively isolated point in the remainder for omega_1 steps would contradict the countable network, since isolating network members must be distinct.

Thus every proper closed set has smaller cardinality or adjoining one outside point gives a full-size subset with an isolated point. Each singleton is G-delta by T1 and hereditary Lindelöfness from the network, so the whole cardinal must have countable cofinality. This leaves a possible uncountable singular cardinal below continuum, where I cannot prove countable-dimensionality or rule out the example.

### O117

**Partial result or failed approach.**

**Required**  [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Menger](../../../content/properties/menger.md) · [Punctiform](../../../content/properties/punctiform.md)

A σ-compact space is Menger. For an infinite Toronto space of cardinal κ, either an indistinguishability class has size κ, making the space indiscrete, or the space is T₀. Indeed with κ classes take a transversal, and with fewer smaller classes one can create a singleton class by deleting the rest of one class, whereas deleting all singleton classes leaves κ points with none.

In the T₀ noncompact case every principal upper cone in the specialization order has size below κ, since it is compact. If any lower cone has size κ, the space has a greatest point by Toronto. Then every κ-sized subspace has a greatest point. Two incomparable points would contradict this by deleting their upper cones except for the two points themselves.

Hence the order is linear. Otherwise all comparability neighbourhoods have size below κ. One can isolate a point from all comparabilities in a κ-sized subspace, so X has such a point. If the points with a distinct comparable partner numbered κ, they alone would give a full subspace with no such isolated point.

Thus deleting them gives a full antichain, implying T₁. In the linear case any two nonempty opens meet, so para-Lindelöf implies Lindelöf. In the linear case a Lindelöf space is σ-compact. Without a least point the proper open complements of the principal lower cones cover, and from a countable subcover the corresponding compact upper cones also cover.

In the T₁ case consider the points belonging to a nontrivial compact connected subspace. If they number less than κ their complement gives a full punctiform subspace. Otherwise their union of witnesses is full and has no isolated points. By Toronto there are thus no isolated points in X. Every nonempty open then has complement of size below κ, since one could otherwise isolate a point in a full subspace.

This again gives Lindelöfness from para-Lindelöfness. For κ≤ℵ₁, the first choice from a cover leaves only countably many points, giving Menger. For greater cardinals I cannot show that the small closed remainders are Menger or construct a Toronto counterexample with continua.

Related arguments include [O011](star.md#o011), [O012](toronto.md#o012), [O099](toronto.md#o099).

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
