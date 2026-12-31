# Orbits and homeomorphism groups

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

An open orbit can properly contain a connected component. Several constructions instead have clopen summands whose orbits can be read off explicitly.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O063

**Impossibility.** [Lean term for this direction](../terms/o052.md#o063).

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md)

A nonabelian homeomorphism group requires more than one point. Enumerate a countable π-base with repetitions. Each finite initial intersection is nonempty by hyperconnectedness. Choosing a point from each such intersection gives a sequence eventually in every nonempty open set, hence converging to every point. Sequential discreteness would make it eventually equal to each of two distinct points.

**Informal check**

Nonabelianness excludes spaces of size at most one. Finite intersections of the enumerated π-base are nonempty, and choices in the successive intersections eventually belong to every nonempty open. Two distinct limits contradict eventual equality. This is a short deduction from the definitions.

### O090

**Example.** [Lean term for this direction](../terms/o080.md#o090).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [strategically Menger](../../../content/properties/strategically-menger.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

Use the tree of finite words over [0,1], including the empty word. A basic neighbourhood of a word x consists of x together with the full descendant subtrees rooted at its immediate children except those with labels in a set E whose ordinary closure in [0,1] is countable. These sets form a clopen base.

Indeed finite unions of exceptions are allowed and an ancestor can exclude the one child leading toward x. Distinct points are separated in this way. Every infinite set has an infinite closed discrete subset. Starting at the root, if infinitely many child subtrees meet the set, choose points from distinct such subtrees with their labels forming an ordinarily convergent sequence.

The parent can exclude those labels and the chosen points form a closed discrete subset. Otherwise descend into a child where infinitely many remain and repeat. If this continues forever, choose distinct points successively deeper in the nested subtrees. Each word can avoid a tail by excluding the child leading along the branch, or is off the branch and has a subtree missing the tail.

This again yields an infinite closed discrete subset. Hence compact sets are finite. The space is strongly locally homogeneous. In a basic neighbourhood at x any two points can be put into disjoint clopen neighbourhoods of the displayed form inside it by excluding a child when necessary. These rooted pieces are homeomorphic taking root to root.

Indeed the allowed child label sets are isomorphic for the small-set ideal by a bijection equal to the identity outside the union of both exception sets and a further countably infinite convergent sequence of spare labels. This union is small and the two remaining portions inside it are countably infinite.

Use the bijection at the root and keep all subsequent labels unchanged. Swapping the two clopen pieces suffices. The second player can cover the space in the ordinary Menger game. Start with the root and at each turn cover a scheduled node by one member. Only countably many of its child subtrees are not covered whole by that member.

Schedule their roots in a fair queue, for example assigning each newly listed child index j born at turn n the priority n+j, always processing the lowest available priority with ties broken by age. Only finitely many items ever have priority below any given bound. Every point is covered by induction on depth.

This also gives Lindelöfness by repeating a cover. At a point outside a set accumulating there, the labels of children whose subtrees meet the set have uncountable ordinary closure. Select points from countably many such subtrees whose labels are ordinarily dense in that label set. The point still lies in their closure, proving countable tightness. The entire first level is an uncountable discrete subspace, so hereditary separability fails.

**Informal check**

The exception ideal yields the claimed clopen Hausdorff base. The two infinite-subset cases produce closed discrete sets by discarding a convergent family of child labels or by avoiding tails along an infinite branch. The bijection modifying only a small label set and keeping suffixes fixed preserves the neighbourhood rule in both directions, so swapping two clopen pieces works inside each basic open.

Each scheduled node leaves countably many subtrees to process, and the finite number of lower or equal priorities ensures eventual service. Induction on depth gives strategic coverage. At a closure point outside the set, countably many labels with the same ordinary closure suffice to witness tightness. The first level is uncountable discrete. This uses a special ideal and a nontrivial scheduling argument.

Related arguments include [O030](remainders.md#o030).

### O109

**Example.** [Lean term for this direction](../terms/o092.md#o109).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

Use the following construction. Let I be Cantor space with fair product measure. There is a countable dense set D={d_n} in the cube 2^I with no injective sequence converging even in that cube. Enumerate, with infinite repetitions, disjoint pairs of clopen subsets of I of combined measure below 1/16. Let d_n agree with the nth binary digit except for being 0 on the first set and 1 on the second set of the nth pair.

This realizes every finite pattern infinitely often by taking small clopen neighbourhoods. Any two functions differ on a set of measure at least 3/8, excluding pointwise convergence by dominated convergence. Fix an infinite discrete subset E of D, e.g. choose one point in each of countably many disjoint basic open sets.

Use Moore's oscillation theorem from the solution of the L-space problem, in the following special case. There is osc on pairs ξ&lt;β&lt;ω₁ such that for any uncountable pairwise disjoint family of k-element subsets of ω₁ (k positive), any uncountable set of β's and any integer N, some tuple ξ₁&lt;...&lt;ξ_k from the family has N choices β_j above it from that set, j&lt;N, with osc(ξ_i,β_j)=osc(ξ_i,β_0)+j simultaneously for all i.

Choose real numbers t_ξ rationally independent together with 1. Colour the circle by the naturals, each colour containing an open interval. For ξ&lt;β let c(ξ,β) be the colour of osc(ξ,β)t_ξ modulo 1. In any such two uncountable families one can realize any fixed vector of k colours: first thin the family of tuples to one uniform finite bound N for hitting the specified product of intervals from every starting point, which exists for each tuple by Kronecker's theorem and compactness, then use the oscillation theorem.

Represent ordinal β in row ξ of D^ω₁ by d_{c(ξ,β)} if ξ&lt;β, and otherwise by a code in E chosen injectively among the countably many β≤ξ in that row. Include a Cantor-space coordinate r_β chosen injectively in β. The resulting space Z is hereditarily Lindelöf. Otherwise there is a right-separated sequence of length ω₁ (successively take points escaping previous covering sets in a non-Lindelöf subspace).

Pass to strictly increasing ordinals and common basic restrictions on the Cantor coordinate. Thin the finite sets of rows specifying the separating neighbourhoods to a Δ-system and thin to the same actual values in its root, possible by countability of D. Thin also to a fixed vector of actual labels on the ordered petals.

The colouring property sends some later ordinal into the prescribed labels of an earlier petal, since the petals are pairwise disjoint and one can first ensure that their maxima dominate their associated ordinals by adjoining the ordinal to each finite row set before thinning. Empty petals would already contradict right separation.

Thus no such sequence exists. There is no convergent injective sequence, since a row above all its ordinals uses distinct E codes. This is a zero-dimensional Hausdorff space of weight at most c. Embed Z into a cube on at most c coordinates by a clopen basis. Enlarge the cube to 2^I if necessary and place Z at the zero tag in 2^I×2^ℕ.

Add the points (d_n,e_n) with e_n the nth unit vector. They are isolated, countably many and dense because every finite pattern on I recurs arbitrarily late. Call the result W. This remains hereditarily Lindelöf as a countable union of hereditarily Lindelöf subspaces, and has no convergent injective sequences by the projection test on the added points and the test on Z.

It is zero-dimensional Hausdorff and every subspace is regular Lindelöf, hence paracompact and collectionwise normal. Each singleton is Gδ by covering its complement by countably many clopens missing it. Consequently every compact subspace is first countable (in a compact Hausdorff space shrink the countable intersection to nested closed neighbourhoods and use compactness), hence finite.

The added singletons give countable π-weight. There is no countable network, since membership in a countable network would embed the underlying set injectively into Cantor space with inverse continuous on its image. An uncountable such image has a nonisolated point and thus a nontrivial convergent sequence.

Take the product W×B with the countable crowded subgroup B of integer powers z ↦ z^m of the circle under pointwise convergence. Different powers can be made arbitrarily close on any finite list of coordinates by compactness, so this group has no isolated points. After translating the limit to 0 an injective convergent sequence would give powers tending pointwise to 1 with integrals eventually zero, contradicting dominated convergence.

Compact subsets of B are finite by countability and Hausdorffness (a countable compact Hausdorff space is metrizable by separating all pairs with countably many functions). The product is again hereditarily Lindelöf by taking countably many slices, and regular Hausdorff, so hereditarily paracompact and hereditarily collectionwise normal.

Compact subsets are finite by projection and there are no isolated points, hence no compact neighbourhoods. Both factors, and thus the product, are sequentially discrete, by the T₁ property and the injective subsequence test. The added isolated points times B give a countable dense set of points with countable neighbourhoods. Some point has no countable neighbourhood since the space is Lindelöf and uncountable. Separability implies ccc. The orbit of a point without a countable neighbourhood misses the indicated dense set and cannot be open.

**Informal check**

The perturbed digits retain measure separation, and simultaneous oscillations and rotations give the matching petal pattern contradicting right separation. Higher rows exclude injective convergence in the ordinal part, and the measure estimate excludes it in the dense isolated extension. Hereditary Lindelöfness gives Gδ singletons, hence first countability of compact subspaces and their finiteness.

The countable power group is crowded and has no infinite compactum by integration and countable compact Hausdorff metrizability. The uncountable product is regular hereditarily Lindelöf, hence hereditarily collectionwise normal, and has only finite compacta and no isolated points. The given countable dense set implies ccc. Its points have countable neighbourhoods, a property some point lacks by Lindelöfness, so that orbit is nonopen. The oscillation construction is substantial.

Related arguments include [O014](diagonal.md#o014), [O018](diagonal.md#o018), [O042](dense.md#o042), [O081](dense.md#o081).

## Proposed constructions

### A058

**Proposed construction.**

**Required**  [Locally path connected](../../../content/properties/locally-path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has closed retracts](../../../content/properties/closed-retracts.md) · [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md) · [Markov k-Menger](../../../content/properties/markov-k-menger.md)

Choose an ordinal γ with ℵ_γ&gt;c. Partition X into rows R_α of sizes ℵ_{γ+α+1} for α&lt;ω₁ and write κ=ℵ_{γ+ω₁}=|X|. The proper closed sets are all sets meeting each row finitely. This is Toronto. Every subset Y of size κ has rows of sizes unbounded in κ, even after discarding any countably many rows, by cardinal arithmetic and cf κ=ω₁.

Inject X into Y by sending each row into a distinct sufficiently large row (choose successively for ω₁ steps). The reverse injection is inclusion. The Cantor–Bernstein bijection, piecewise the first injection and the inverse of the second, thus sends each row into at most two rows and likewise for its inverse, preserving the ideal both ways.

In each nonempty open set any prescribed endpoints can be connected by mapping interior times injectively to a single row within that open set. Inverse images of proper closed sets are finite, proving continuity. All transpositions are homeomorphisms, so the group is infinite. Removing a point p gives a nonclosed retract by sending p to another point and fixing the rest: inverse images of proper closed sets still meet each row finitely.

Any compact set meets only finitely many rows, since otherwise it contains an infinite closed discrete partial transversal. The unions of finitely many rows form a k-cover with no countable subcover. Repeating it defeats even unrestricted finite selections.

Related arguments include [A012](toronto.md#a012), [A019](homotopy.md#a019).

### A080

**Proposed construction.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Countable spread](../../../content/properties/countable-spread.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

Fix a free ultrafilter p on N. On T=N^{&lt;ω} call a subset open if at each member s it contains the children s⌢i for p-many i. Cones of descendants including their root are clopen. There is a clopen base: inside an open set start at s and recursively retain precisely the children in that open set, obtaining an open subtree whose complement is open since ancestors outside lose at most one immediate child.

This separates points. There are no isolated points. The closure of any open set is open, since at a point outside that set with p-many children outside its closure one can join neighborhoods of those children disjoint from the open set to the point itself, avoiding it. Thus disjoint opens have disjoint clopen closures, themselves zero sets.

All points are in one orbit: for incomparable points interchange their disjoint homeomorphic clopen cones by prefix replacement, and for comparable distinct points use disjoint clopen neighborhoods consisting of the ancestor's cone minus the child cone towards the descendant, and the full descendant cone.

The former is homeomorphic to a full cone: reindex its first children by a bijection N→N minus the omitted index fixing a p-large set (shift along an infinite p-small set containing that index). Swap these neighborhoods, fixing the rest. Take an uncountable topological sum of copies. One point per copy is an uncountable discrete subspace and orbits are open.

The diagonal is Gδ on each countable Hausdorff copy by deleting off-diagonal singletons, and the open sets at each index can be united across the open squares. The zero-set separation above works on the sum. For two disjoint closed sets in a copy enumerate a countable clopen cover refining their complementary opens, choosing one clopen neighborhood per point. Subtract earlier members to make disjoint clopen pieces and group these into two disjoint open sides covering the copy and separating the closed sets. Combining copies gives the empty partition for every pair, hence weak infinite-dimensionality.

### A085

**Proposed construction.**

**Required**  [Baire](../../../content/properties/baire.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Weakly locally compact](../../../content/properties/weakly-locally-compact.md)

On the ordinary circle take as proper closed sets the subsets of finite unions of ordinary convergent sequences with their limits. This is an ideal of countable sets. Nonempty opens are cocountable, so the space is hyperconnected, extremally disconnected and Baire. Rotations give transitivity. Every infinite subset contains an infinite ordinary convergent subsequence whose range is closed discrete in the new topology, since all its subsets belong to the ideal.

Thus compact subsets are finite and there are no compact neighborhoods. In any uncountable subspace take a countable ordinary dense subset. Its ordinary closure is uncountable, so it cannot lie in any member of the ideal, all of which have countable ordinary closure. Hence it is dense also in the new topology. Countable subspaces are separable outright.

### A086

**Proposed construction.**

**Required**  [Hyperconnected](../../../content/properties/hyperconnected.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Second category](../../../content/properties/second-category.md) · [Weakly first countable](../../../content/properties/weakly-first-countable.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Let L be the lexicographically ordered ω1 copies of the rational line, with the topology of strict upper rays. Every countable subset is bounded above and there is a countable coinitial set. Take X to be the sequences in L with a common lower bound, as a subspace of the countable power. This is first countable by density and countable lower character in L.

Any countably many nonempty basic opens meet, by taking a constant sequence above all their lower constraints. This gives hyperconnectedness and second category. For any two sequences choose a common open order interval containing all coordinates of both, with endpoints beyond their common bounds. It is countable dense without endpoints.

Coordinatewise order automorphisms supported inside this interval can send the first sequence to the second while preserving X, giving one orbit. Every compact set projects in each coordinate to a set bounded below, using the cover by upper rays. Thus no compact set contains a nonempty basic open, by varying an unrestricted coordinate, and σ-local compactness fails.

On the other hand X is exhausted by increasing compact upper cones of the constant sequences at a decreasing coinitial sequence. Each cone has a least point so every cover has a one-member subcover. Given an ω-cover, at stage n choose a fresh member containing that least point of cone n, possible by adding to the finite request a missing point of each previously chosen proper member. This gives a groupable subcover with singleton blocks since each selected open contains the whole corresponding cone.

### A110

**Proposed construction.**

**Required**  [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Countably metacompact](../../../content/properties/countably-metacompact.md) · [Torsion homeomorphism group](../../../content/properties/torsion-homeomorphism-group.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. Pick a sequence of points in distinct levels. The complements of its successive tails form a countable open cover with no finite subcover.

In each of countably many refining open covers choose infinitely many distinct nonempty members. Their combined countably many complements have union of size at most ℵ₁, so a single point lies in infinitely many members of every refinement. This excludes even the sequence of refinements allowed in submetacompactness and in particular excludes countable metacompactness. Arbitrary permutations within levels are homeomorphisms. A bilateral shift on a copy of the integers in one level extended by the identity has infinite order.

Related arguments include [A002](homotopy.md#a002), [A011](toronto.md#a011), [A053](homotopy.md#a053), [A071](homotopy.md#a071), [A100](homotopy.md#a100).

### B043

**Proposed construction.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md) · [Hausdorff](../../../content/properties/t2.md)

Let K be the binary cube on continuum many coordinates and S the Stone space of its complete regular open algebra. S is extremally disconnected since the closure of a union of basic clopens corresponds to their join. Choose an ultrafilter u containing the neighbourhoods of the zero vector in the algebra and take X to be its orbit under finite bit flips.

The points are indexed distinctly by finite supports, by testing cylinders. X is homogeneous, Hausdorff and dense in S because every nonempty regular open contains a cylinder. Thus X is extremally disconnected, by lifting disjoint opens to disjoint opens using density. Every regular open in K depends on countably many coordinates.

Indeed the cube is ccc by the finite delta-system lemma, so a maximal disjoint family of cylinders in the open set is countable and regularizing its union uses the same coordinates. Its corresponding clopen on X therefore depends just on the trace of a finite support on countably many indices, since other flips preserve the algebra element.

Every compact subset of X is finite. Otherwise take countably many of its points in disjoint opens by successive Hausdorff splitting. For each ultrafilter on the index set the sequence has a limit along it by compactness, and different ultrafilters give distinct limits by disjointness of closures of disjoint unions of these opens.

This would require 2 to the continuum many points by the standard cardinality of beta-N. In the k-game maintain a growing countable set of known indices. Schedule all finite families of finite subsets of known indices, by enumerating the new requests after each turn and dovetailing. At a turn choose a member containing the scheduled family and add all countably many coordinates of basic clopens witnessing the inclusions.

Begin with the empty support. For any finite target family, restrict each support to the final union of known indices. These restrictions were known at a finite stage and scheduled, and on the coordinates witnessing that response the actual targets agree. Thus all compact subsets are covered as required.

### B059

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Dispersion-free](../../../content/properties/dispersion-free.md) · [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

Let B be the Sorgenfrey plane, with basic rectangles half-open to the right in both coordinates. It is regular and Baire. For the latter, inside any rectangle successively take ordinary closed rectangles of positive interior nested inside the preceding interiors and the next dense open set, possible since every basic rectangle has ordinary interior.

Their intersection witnesses the claim. Let A be the countable dense set of rational pairs. Form a fan with a vertex p and points (b,t) for 0&lt;t≤1, admitting all b at height 1, and otherwise rational heights for b in A and irrational heights for b outside A. Use the product subspace topology off p and all sufficiently low heights together with p as its neighbourhood base.

The space is regular Hausdorff by shrinking height intervals away from the vertex and shrinking the vertex tails. It is separable by rational pairs at positive rational heights, and rational translations of B give infinitely many homeomorphisms. The closed level 1 is nonnormal. Indeed the anti-diagonal is closed discrete of cardinal continuum in the separable plane B, and normality would realize every subset of it by a continuous real function taking prescribed binary values there.

There are at most continuum many continuous functions by separability. To prove connectedness suppose a clopen partition puts p on one side and a point on the other. Some base rectangle W and open height interval below 1 give a nonempty relative product block on the other side. All sufficiently low points lie on the vertex side.

In B times (0,1) take the closures of the traces of the two sides. Along each vertical line over W their union covers the whole height interval by density of its fibre, and the closures intersect along the line by connectedness of (0,1). For b outside A such an intersection can occur only at a rational height.

Thus W minus A is covered by the countably many relatively closed horizontal sections of the intersection at rational heights. Baire and the nowhere dense singletons of A force one section to contain a nonempty open set in W, meeting A. This puts an actual fan point in both closures, impossible. Finally the punctured fan is totally disconnected by projection to the zero-dimensional plane and total disconnectedness of each fibre.

### B079

**Proposed construction.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md)

Use Moore's ZFC L-space theorem in its projectively countable form. There is a nonseparable regular Hausdorff hereditarily Lindelöf space L whose continuous images in separable metric spaces are countable. Equivalently for this application use the standard Moore L-space inside a power of the circle, with countable projections on countably many coordinates.

The latter property suffices by taking countably many basic refinements of covers. In detail L is zero-dimensional, since a continuous separator of a point and a closed set has countable range and one can cut at a missed value. It has Gδ points since each singleton complement is Lindelöf and can be covered by clopens omitting the point.

It is Rothberger. For any sequence of covers take countably many clopen refinements covering L at each turn. Their combined characteristic map to a countable binary product has countable range, so assign turns to its values and cover a whole fibre at the assigned turn. Put Y=Q × L with ordinary rational topology.

This is a countable union of Rothberger spaces, hence Rothberger by partitioning turns, and is totally disconnected with Gδ points. Add p, keeping Y open, with neighbourhood base consisting of p together with (Q minus F) × L for finite F. Every such trace is dense in Y, so no nonempty open subset of Y can be separated from p by a clopen partition.

The space is connected, and in any partition into two connected sets the side missing p has at most one point. The point p is Gδ by enumerating Q. Use one turn for p and the others for Y. There is no countable dense set because Y is open and projects onto L, so countable dense homogeneity holds vacuously. Translation by 1 and multiplication by 2 on the rational coordinate extend fixing p and do not commute.

### B089

**Proposed construction.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Rigid](../../../content/properties/rigid.md)

Use the Stone space of the complete Boolean algebra of regular open subsets of the Cantor set. It is extremally disconnected because the closure of a union of clopens is the clopen corresponding to their supremum. The nonempty binary cylinders give a countable pi-base of clopens, since each nonzero regular open contains a cylinder.

There are no isolated points by atomlessness. Pick a point in each of those clopens, forming a countable dense subspace D which inherits this pi-base and has no isolated points. A Hausdorff extremally disconnected space has no injective convergent sequence. Indeed pass to a subsequence in pairwise disjoint open sets by recursively using disjoint neighbourhoods of a term and the limit and choosing later terms in the shrinking limit neighbourhood.

Even and odd unions would have intersecting closures. Thus sequences in D converging are eventually their limit. A countable compact Hausdorff space is first countable by intersecting countably many closed neighbourhoods excluding all other points and using compactness, so every compact subset of D is finite. D is nowhere locally compact. Every subspace is countable regular Hausdorff, thus paracompact Hausdorff and collectionwise normal. Take two disjoint copies to allow a nonidentity exchange.

### B096

**Proposed construction.**

**Required**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [R₁](../../../content/properties/r1.md)

**Excluded**  [Torsion homeomorphism group](../../../content/properties/torsion-homeomorphism-group.md)

Let D be discrete of cardinal c and take a permutation with a doubly infinite cycle. Extend it to the ultrafilter compactification βD by acting on ultrafilters. Starting at D, at each successor stage adjoin a cluster point in βD for every sequence in the preceding set, together with all integer iterates of these points.

Take unions at limits and stop at ω₁. Each stage and the union X have size ≤c by c^ℵ₀=c. Every sequence occurs by a countable stage, so X is countably compact. X is Hausdorff, hence R₁. An open subset has the same closure as its trace on D, which is clopen since it consists of the ultrafilters in X containing that trace. Thus X is extremally disconnected. There is no countable dense set since D consists of uncountably many isolated points, so countable dense homogeneity holds vacuously. The chosen permutation acts on X by a homeomorphism of infinite order.

### B114

**Proposed construction.**

**Required**  [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

Let V be the vector space of binary sequences over the two-element field, D the finite-support sequences. Use a family of binary linear functionals containing all coordinate maps, linearly independent on restriction to D, such that every independent sequence in V has a functional taking value 1 on infinitely many of its terms.

To build it enumerate all such sequences in c steps, starting with the coordinates. At each step fewer than c restrictions are in the previous span. If the sequence has an infinite subsequence independent modulo D, any new restriction extends with value 1 on that subsequence. Otherwise its image modulo D spans a finite-dimensional space, so pass to a subsequence with constant coset and pair its terms.

Their pairwise sums belong to D and are independent. There are c possible restrictions taking 1 on infinitely many of these sums, by extending choices on an independent set, and any extension has the required property. Give V the topology induced by these functionals into the product of discrete pairs.

This is a Hausdorff group G with countable dense D by independence of the restrictions. No injective sequence converges since after subtracting its limit it has an independent subsequence (finite-dimensional subspaces are finite). The coordinates give a continuous injection onto the Cantor cube, so compact subsets are metrizable and hence finite.

Every subspace is realcompact. Indeed for a Tychonoff space with a continuous injection onto a realcompact space, any point of the closure of the evaluation image projects to an actual point y there. To force all other coordinates to agree at its unique inverse x, use a continuous distance to y pulled back along the injection, vanishing just at x.

If some function h has a wrong limit a different from h(x), then the positive function distance plus |h-a| approaches zero along the evaluation limit while its reciprocal has a finite limit, impossible. This applies to every subspace as its metric image is second countable and thus realcompact. Take the disjoint sum of G and a separate copy of its countable dense subgroup D.

Both summands are homogeneous and clopen, giving open orbits. Both lack injective convergent sequences and the sum is hereditarily realcompact by the same injection argument into two copies of the Cantor cube. The locally countable points are exactly the separate D, since every basic nonempty open of G has finite index and cardinal c.

The subgroup has no isolated point. Countable dense sets including all of the separate D or omitting precisely one of its points there cannot be equivalent. Finally compact sets of the sum are finite. At turn n take the proper open sets consisting of the separate D and the preimages in G of clopens of fair binary product measure below 2^(-n-2). This is a k-cover by arbitrarily small finite cylinder covers of finite sets, but one choice per turn cannot cover G by the total measure bound.

### C029

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Rothberger](../../../content/properties/rothberger.md) · [Second category](../../../content/properties/second-category.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

On R take as proper closed sets all sets whose usual closure is countable. This is an ideal, and all nonempty opens are cocountable, so the space is connected and of second category (every nowhere dense set is countable). A positive set, meaning one outside the ideal, has a countable usually dense subset with the same usual closure, hence a countable positive subset.

Positive sets are dense and ideal members closed, giving countable tightness. For Rothberger choose one member nonempty on the first turn and use the remaining covers to cover the countably many missing points. Each transposition preserves the ideal, so it acts as a homeomorphism supported in any open set containing the two points.

Finally every infinite subset contains an infinite countable set with countable usual closure, by taking a convergent subsequence in the bounded case or a sequence escaping to infinity. This is a closed discrete subspace in our topology, ruling out compactness of the original subset. Therefore X is not σ-compact.

### C107

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Small diagonal](../../../content/properties/small-diagonal.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

Start with C=2^N. For every nonempty perfect F⊂C choose a distinct x_F∈F recursively (continuum many sets of size continuum). With A_n(x) the ordinary clopen annulus of first difference at n, choose free ultrafilters p_x on N, requiring p_{x_F} to contain the infinite set of indices whose annuli at x_F meet F.

Basic neighbourhoods of x are {x} ∪ ⋃_{n∈P} A_n(x), P∈p_x. They are clopen and refine the ordinary topology. The union of ordinary annular parts of a basic cover is covered by countably many such parts, and its complement is countable since otherwise the closed complement contains a perfect F and the basic member at x_F has annular part meeting F.

Thus the space is Lindelöf. Every nonempty open contains an ordinary cylinder, giving separability. An injective sequence cannot converge to x, since its first-difference indices would converge to a free ultrafilter, impossible by omitting a repeated value or splitting distinct values into two infinite sets.

A compact subset maps homeomorphically to its ordinary compact metric image, so must be finite. Take the sum with N∪{p}, isolated integers and a free ultrafilter neighbourhood filter at p. This countable clopen summand likewise has no nontrivial convergent sequence and is anticompact by its continuous injection into a convergent sequence.

The sum is uncountable, separable hence ccc, and Lindelöf with a clopen base, so a countable clopen cover refining any open cover can be disjointed by successive differences to give a point-star refinement, and it is T1. A continuous injection to the disjoint sum of the ordinary metric images gives small diagonal by taking an uncountable subset with image distances bounded below by 1/n. The point p has no transitive basic neighbourhood since every neighbourhood includes isolated points.

### D083

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

On a set of cardinality greater than the continuum let nonempty opens be complements of members of the ideal I generated by finite sets and a maximal almost disjoint family M of countably infinite sets. This T₁ space has no countable network since membership patterns would separate points. All nonempty opens meet, making continuous real functions constant.

Transpositions give the required local homogeneity. Every infinite subset contains an infinite closed discrete countable subset by maximality of M, so all countably compact subsets are finite and closed. For Hurewicz choose one nonempty member per cover, then enumerate the countable union of their complements and also cover its first n points in round n.

This gives eventual membership, with infinitely many distinct unions because none is the whole space. If x is in the closure of A but not A then A is I-positive. Inductively choose distinct members M_j meeting A infinitely, removing the finitely many previous members before applying maximality. In block n take one fresh point from each of the first n+1 intersections with A, avoiding all previous choices.

A neighbourhood omits at most a finite union of M-members plus a finite set. Some M_j is outside that list and meets it only finitely. Its fresh points ensure that all sufficiently late blocks meet the neighbourhood.

### D088

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Projectively Rothberger](../../../content/properties/projectively-rothberger.md)

Fix a free ultrafilter p on ω. On the countable tree T of finite sequences of naturals declare U open if for every s in U the indices of immediate successors in U belong to p. This defines a crowded topology, since p is a free filter. Each cone of descendants including its root is clopen. Different nodes are separated by cones or their complements.

There is a clopen base: at a node in U take all descendants reachable through nodes of U only. This is open and outside it every node has at most one immediate successor in it. The space is extremally disconnected: a set is closed exactly when it contains every node with p-many successors in it. Starting with an open set, repeatedly adjoin all such nodes, taking unions at limits.

Every stage is open and the stabilized set is precisely the closure. Moreover T is homogeneous. To carry a vertex to one of its children, work inside the vertex cone and exchange the child cone with its complement in that cone. Both are isomorphic rooted trees for the topology: at the root of the complement one child index i is missing, so use a bijection from ω onto ω minus i agreeing with the identity on a p-large set (shift along an infinite p-small set containing i).

Elsewhere use identical successor labels. This gives a homeomorphism between the clopen halves carrying the two roots to each other, so swaps along edges suffice. Take the disjoint sum of copies indexed by [0,1]. It is crowded with open orbits, and extremal disconnectedness implies the F-condition. Each component has a Gδ-diagonal by countability and Hausdorffness; union the corresponding nth open sets over components to get one for the sum.

In each countable component disjoint closed sets can be separated by a clopen partition: take a countable clopen cover refining their two open complements, subtract earlier sets from each, and assign the resulting disjoint pieces to sides. This works on the sum, giving empty partitions for every pair and weak infinite dimensionality. Mapping each component to its index gives a continuous surjection to the interval, which fails Rothberger by interval covers with summably small lengths totaling less than one.

### D098

**Proposed construction.**

**Required**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Let D be an uncountable vector space over the two-element field and X its countable direct sum. Take the group topology generated by the discrete coordinate maps and all algebraic linear functionals X→F₂. It is Hausdorff and homogeneous by translations, with no countable neighbourhoods since finitely many linear equations on an unrestricted later coordinate leave uncountably many solutions.

Any injective sequence has a linearly independent subsequence, and an alternating assignment on it extends to a linear functional. Thus it cannot converge. Every convergent sequence is eventually its limit by Hausdorffness and this exclusion. Compact subsets embed by the identity in the metrizable product of discrete D's, so are finite.

The sets of vectors supported in the first n coordinates are closed discrete (fix the first n entries to meet at most one such vector). Their singleton families form a σ-locally finite k-network. Every subspace admits pairwise disjoint clopen refinements of open covers. At each point choose a relative basic clopen neighbourhood refining the cover and prescribing the first n coordinates, with n past its support.

Within any fixed n these are disjoint, with at most one per length-n prefix, and their union is clopen by the clopen partition into prefixes. Subtract all earlier levels from each level's sets. This gives hereditary paracompactness and, for X, a point-star refinement as required for full normality together with T₁.

Finally for countable tightness translate the closure point to zero. For each n let the test parameters be n-tuples of linear functionals. They form a compact space as the linearity equations are closed in a product of finite spaces. For each a of the given subset vanishing in the first n coordinates, the parameters all of whose functionals vanish on a form a clopen set. These cover the parameter space by closure at zero. Retain finitely many such a by compactness and take the countable union over n. This still meets every basic neighbourhood of zero.

Related arguments include [D117](sequences.md#d117).

### E013

**Proposed construction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

Use the following one-column consequence of J. T. Moore’s oscillation theorem. There is c:[ω₁]²→2 such that given uncountably many pairwise disjoint increasing k-tuples a, an uncountable B⊂ω₁, and prescribed bits i_j, some a and β∈B above a satisfy c(a_j,β)=i_j for all j. Indeed use the sign of the real part of z_α raised to osc(α,β)+1, with the z_α rationally independent rotations.

For each tuple of rotations, Kronecker density and compactness of the torus give a finite length hitting the prescribed product of open semicircles from every initial phase. Thin to uncountably many tuples with the same length. Moore’s theorem gives a tuple and that many β in B for which all the oscillation counts advance by one at each step.

This yields the required bits. On X=ω₁ use binary coordinates f_α with f_α(β)=c(α,β) for β&gt;α. Assign the values on β≤α so that for every ξ there are unboundedly many α≥ξ with f_α on [0,α] the indicator of ξ, using disjoint unbounded sets of rows. Give X the topology generated by these coordinates. Every countable set is closed, since a sufficiently late indicator row separates any external point from it.

This also gives a zero-dimensional Hausdorff space. It is hereditarily Lindelöf. Otherwise there is a right-separated ω₁-sequence, with each term having a finite coordinate cylinder excluding all later terms, by choosing successively uncovered points of a subspace cover without countable subcover. Thin the supports to a Δ-system with common bits on the root and a fixed sequence of bits on the ordered petals.

The petals can be assumed nonempty since otherwise the same cylinder recurs. Thin further so each later point index is larger than all earlier supports, and later petals are above all earlier point indices, using disjointness of the petals. The coloring applied to these petals and the point indices of a disjoint uncountable subsequence (take petals only from the other subsequence) puts a later point inside an earlier cylinder, a contradiction.

Take the disjoint sum with the countable space N∪{p} having isolated integers and neighbourhoods of p given by a free ultrafilter on N with p adjoined. This summand is zero-dimensional Hausdorff. An injective sequence converging to p would eventually be in every member of the ultrafilter, impossible by splitting its integer terms into two infinite parts.

On X the countable range together with a limit is discrete. The sum is uncountable and hereditarily Lindelöf, so has countable spread and Gδ points (cover the complement of a point by open sets whose closures miss it). In a zero-dimensional Lindelöf space any open cover has a countable clopen refinement which one disjointifies by subtracting earlier members. Applied to the complements of two disjoint closed sets, this gives a clopen separator, so all the required partitions can be empty. No neighbourhood of p supports transitivity since it contains isolated points and p is nonisolated.

Related arguments include [E022](paths.md#e022), [E043](remainders.md#e043), [E045](compacta.md#e045), [E078](star.md#e078).

## Proposed obstructions

### A113

**Proposed obstruction.**

**Required**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md)

A completely normal Hausdorff space is Tychonoff. An abelian homeomorphism group allows at most two isolated points, since three would permit noncommuting transpositions. If infinite, remove those finitely many points to get a nonempty crowded clopen subspace Y inheriting the F-property (extend functions by zero) and strong fan tightness.

At any x ∈ Y choose countably many other points with x in their closure by the constant-sequence case. A uniformly summable positive weighted sum of continuous [0,1]-valued functions vanishing at x and taking value 1 at the respective points gives f with x in the closure of {f&gt;0} but f(x)=0. Cover the positive range by open bands bounded away from zero, in finitely many colors with disjoint bands within a color, for example overlapping dyadic annuli (2^{-n-2},2^{-n}) colored modulo three, allowing n=-1.

For one color x is in the closure of the union of the corresponding disjoint open inverse images U_i. It remains so for every tail since each closure misses x. Strong fan tightness picks from successive tails a set D accumulating at x with finitely many points per U_i. Removing D from each U_i leaves a dense open part because Y is crowded T₁, so the same argument gives a disjoint set E accumulating at x also finite in each U_i.

In each U_i finitely many distinct points can be put in pairwise disjoint cozero neighborhoods contained in U_i by complete regularity. Taking the countable unions separately for D and E gives disjoint cozero sets (use weighted sums of bounded defining functions) with x in both closures. This contradicts separation by disjoint zero sets. A finite space has no ω-cover and hence satisfies ω-Menger vacuously.

### C032

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md)

Monotone normality gives hereditary normality: for separated sets A,B take unions over their points of μ(x,X minus the closure of the other set). The two unions are disjoint by the defining implication, which also yields Hausdorffness with T1. Any infinite compact subspace would contain an infinite sequence D=(d_n) in disjoint ambient open sets, obtained by splitting off points in successive neighbourhoods of an accumulation point.

The compact closure of D is βN, since complementary subsets of D have disjoint closures by extremal disconnectedness applied to the two corresponding unions of open sets. Thus the extension from βN identifies no two ultrafilters. But βN is not hereditarily normal. Choose continuum many almost disjoint infinite subsets of N (branches coded by finite prefixes) and one free ultrafilter on each.

In the subspace of N together with these ultrafilters they form a closed discrete set E, isolated relatively by the respective clopen sets. If normal, each subset of E and its complement in E have disjoint open neighbourhoods. The trace of the first neighbourhood on N determines the subset by taking closure and intersecting E, requiring 2^c distinct subsets of N.

Thus all compact sets are finite. Code each compact cover member K of a Lindelöf Σ representation by the network members containing it. These codes are distinct by T1 and the outer network property. A sequence of distinct codes converging to another code would give a compact infinite union of the corresponding K and the limit member: any open set containing the latter contains all but finitely many of the former. This is impossible, so the codes form a discrete subset of a second countable space and X is countable. An infinite homeomorphism group forces countably infinite X.

### C089

**Proposed obstruction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Regular](../../../content/properties/regular.md) · [Selectively pseudocompact](../../../content/properties/selectively-pseudocompact.md)

**Excluded**  [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

If there are infinitely many distinguishability classes, their quotient is infinite regular Hausdorff by regularity. In it choose countably many pairwise disjoint nonempty opens by repeatedly splitting an infinite open into a nonempty piece and an infinite open remainder (use a nonisolated point if necessary).

Pull back to U_n. For each of continuum many almost disjoint infinite A⊂N (use initial segments of binary branches), selective pseudocompactness gives a cluster point p_A of points picked in the U_n for n in A. The closure of their union of opens is open by extremal disconnectedness and misses every p_B for B distinct from A, since after discarding finitely many terms the B-sequence lies in a disjoint open with disjoint closure.

Thus the p_A form an uncountable discrete subspace. With finitely many classes the Hausdorff quotient is discrete. The open classes form a base and within each all permutations extended by the identity are homeomorphisms, proving strong local homogeneity.

### D012

**Proposed obstruction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Urysohn](../../../content/properties/urysohn.md)

**Excluded**  [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

An infinite Hausdorff countably compact space has a nonisolated point p. Successively split off nonempty open sets U_n from a shrinking open neighbourhood of p by Hausdorff separation, keeping a neighbourhood of p disjoint from each discarded U_n. Choose x_n in U_n. For each of uncountably many infinite almost disjoint subsets A of N (take the sets of finite prefixes of distinct binary branches), choose a cluster point p_A of the corresponding subsequence.

It belongs to the closure of the union of U_n for n in A, which is open by extremal disconnectedness. For B different from A, p_B lies in the closure of the union indexed by B minus A since only finitely many terms were omitted. These two open unions have disjoint closures. Thus the points p_A are distinct and form an uncountable discrete subspace. Countable spread forces finiteness, and every finite Hausdorff space is discrete and strongly locally homogeneous.

## Partial results and failed approaches

### A017

**Partial result or failed approach.**

**Required**  [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Markov k-Menger](../../../content/properties/markov-k-menger.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Rigid](../../../content/properties/rigid.md)

The Reznichenko condition forces T₁ by testing a singleton at a different point of its closure. A finite example would thus be discrete, and the nonrigid ones admit derangements. It would suffice to find an infinite crowded compact Reznichenko space with no injective convergent sequence. Adjoining just one isolated point would force a fixed point, and one could take two disjoint copies of the crowded part to ensure nonrigidity, with the k-game vacuous by compactness.

But βℕ fails Reznichenko at free ultrafilters over the naturals, since the ultrafilter picks one side of an alternating partition of the disjoint finite blocks (assign unused numbers to one side). On the other hand the natural metric compacta all admit convergent sequences. I do not have such a compact example or an alternative strategy on a noncompact space.

### A039

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

Any infinite compactum or injective convergent sequence is forbidden. Countable compactness still requires each countably infinite set to have cluster points, and countable tightness has to realize all closures via countable sets. In a first countable Hausdorff space a cluster point gives an injective convergent subsequence, but countable tightness does not justify thinning in this way.

The usual spaces of ultrafilters avoid convergent sequences but present an uncontrolled tightness problem. I cannot construct the required countably compact anticompact countably tight space with the orbit condition or prove the conditions inconsistent.

### A067

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Normal](../../../content/properties/normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread.

Add as a clopen summand the natural numbers with one free ultrafilter point, the usual subspace of βN. This retains extremal disconnectedness, hereditary Lindelöfness and regular Hausdorffness, hence normality. The new nonisolated point has isolated points in every neighbourhood, so no supported homeomorphisms can act transitively there. The size is uncountable. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A030](game.md#a030), [A031](selection.md#a031), [A051](diagonal.md#a051), [A079](selection.md#a079), [A099](disconnection.md#a099).

### A095

**Partial result or failed approach.**

**Required**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Nontrivial point stabilizers](../../../content/properties/nontrivial-point-stabilizers.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

In a T₁ example every countable space is D, by successively selecting the first uncovered point in an enumeration. In fact if some assigned neighborhood has countable complement the same construction there and addition of its center give a closed discrete kernel, using that the complement is closed. This eliminates the usual cofinite and cocountable cases, which also have many stabilizers.

For the rigid Toronto topologies of ordinal segments, initial segments on ω admit no injective convergent sequence, and on larger cardinals they fail hereditary Lindelöfness by restricting to ω₁. The final-segment topology has a least point whose only neighborhood is the whole space, and that singleton is closed, giving D. I do not have a classification that excludes other possibilities.

### B007

**Partial result or failed approach.**

**Required**  [$k_3$-space](../../../content/properties/k3-space.md) · [Path connected](../../../content/properties/path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Rigid](../../../content/properties/rigid.md)

The compact Hausdorff tests force T₁ by applying them to singletons. A nonrigid connected example thus has no isolated points and is infinite, of size κ say. In a Toronto space with no isolated points every nonempty open has complement of size below κ, since otherwise adjoining one point of that open to its complement gives a κ-sized subspace with an isolated point.

Also there is no infinite cofinite subspace. Such a subspace meets each compact Hausdorff test set only finitely, so all its subsets would be closed. In particular κ cannot be countable. I cannot rule out the remaining hyperconnected case where small compact Hausdorff subspaces detect the topology and all κ-sized subsets remain path connected.

### B036

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Shrinking](../../../content/properties/shrinking.md) · [Totally separated](../../../content/properties/totally-separated.md)

**Excluded**  [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

Inside beta-N start with the naturals, close at each successor step by adding a cluster point for every sequence so far, and take the union through omega_1. There are at most continuum many points and every sequence is handled at a bounded step, so the result is countably compact. Every infinite compact subspace of beta-N has at least 2 to the continuum many points, by taking points in disjoint open sets and using extremal disconnectedness to separate the limits for distinct ultrafilters.

This gives anticompactness. The natural points are dense isolated points and there are also nonisolated points. It is totally separated, and no neighbourhood of a nonisolated point can be homogeneous because it contains isolated points. I have no proof that arbitrary covers of this subspace admit the required simultaneous shrinking. Clopen refinements alone need not have closures subordinate after grouping them by original cover member.

Related arguments include [B070](symmetry.md#b070).

### B070

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Ultranormal](../../../content/properties/ultranormal.md)

**Excluded**  [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md)

Inside beta-N start with the naturals, close at each successor step by adding a cluster point for every sequence so far, and take the union through omega_1. There are at most continuum many points and every sequence is handled at a bounded step, so the result is countably compact. Every infinite compact subspace of beta-N has at least 2 to the continuum many points, by taking points in disjoint open sets and using extremal disconnectedness to separate the limits for distinct ultrafilters.

This gives anticompactness. The natural points are dense isolated points and there are also nonisolated points. Finite permutations of the isolated points act by homeomorphisms, giving infinitely many. What is missing is clopen separation of disjoint closed subsets of this noncompact subspace. The ambient Stone space separates their closures only if they stay disjoint there, which the countable closure process does not ensure.

Related arguments include [B036](symmetry.md#b036).

### B077

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Normal](../../../content/properties/normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

Sequential discreteness implies T₁, hence the normal space would be regular. Nowhere local compactness forbids isolated points. Any nonempty countable open part would therefore be meagre, prohibited by Baire. Countable tree spaces with tall filters on the successors give regular examples without convergent sequences but are themselves meagre.

Refinements at individual points of the real line allowing sparse deletions can destroy convergence, yet an uncountable thin perfect set can become discrete, so countable spread is a substantial additional issue. I cannot ensure countable spread and the Baire property simultaneously with the orbit obstruction.

### B101

**Partial result or failed approach.**

**Required**  [Abelian homeomorphism group](../../../content/properties/abelian-homeomorphism-group.md) · [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [R₀](../../../content/properties/r0.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

There is a CH construction, but I cannot justify a ZFC verdict or an opposite consistency result. In the Stone space K of the regular open algebra of the binary cube on ω₁, choose ω₁ points p_α meeting each basic clopen ω₁ often. K is extremally disconnected and ccc by completeness and the dense cylinder basis in the algebra.

Aim to have every nowhere dense subset of K meet the sample countably and, for every closed nowhere dense F in K², no pair of distinct sample points with both indices sufficiently large belong to F. Under CH it suffices to handle ω₁ constraints: both K and its square have a dense family of basic cylinders or rectangles under inclusion of open sets, are ccc by the Δ-system lemma, and every dense open contains a dense countable union of these.

Each such requirement uses countably many coordinates. For a dense open union of rectangles in the square, in its countable-coordinate Stone factor require later points to have dense open vertical and horizontal sections. This is achieved by countably many dense opens, projecting its intersection with the second or first factor restricted to each element of a countable π-base (the finite cylinders).

Pullbacks of these projection conditions are dense since the factor projection on Stone spaces is open, equivalently the smaller regular open algebra is a complete subalgebra. At stage α impose the earlier requirements and the dense open sections determined by all earlier points chosen after the corresponding requirements were listed.

These are countably many dense opens, so can be met in the target clopen by compact Baire category. Prescribe in addition the tail coordinates above the countable support used at this stage to be 1 exactly on the α-th part of a partition of ω₁ into ω₁ unbounded sets. This is compatible by independence of coordinates and ultrafilter extension.

Consequently all countable subsets of the sample X are closed discrete, by going beyond the relevant cutoffs to separate points. All nowhere dense subsets of X are countable. X is dense and hence extremally disconnected. It is rigid since a homeomorphism moving a nonempty clopen to a disjoint one would have a graph there with nowhere dense closure in K², violating the pair property.

To see hereditary normality, for separated subsets A,B first take the disjoint clopen closures of the interiors of their closures. Each avoids the opposite set. In the remaining clopen part both traces are nowhere dense, hence countable closed discrete. For two such traces choose clopen neighbourhoods of the first set's points avoiding the second.

Their union has only countably many boundary points and any points of the second trace there can be avoided by shrinking. Specifically choose clopens around each point of the second trace missing the entire first trace, and subtract the first n such clopens from the n-th neighbourhood in the first family.

The new union has closure missing the second trace since each of its points is protected from the tail and from finitely many earlier clopens. This separates the traces. Every discrete subspace is nowhere dense in crowded X, hence countable, so normality of every subspace gives collectionwise normality by successively separating each member of a discrete family from all the others and subtracting finitely many earlier closures. The space is Hausdorff, ccc by density in K, and nowhere locally countable. I lack a way to get the countability and pair requirements without CH.

### C015

**Partial result or failed approach.**

**Required**  [Lindelöf](../../../content/properties/lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md) · [Metacompact](../../../content/properties/metacompact.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

On the singular ordinal κ=aleph_ω, the initial-segment topology is Toronto since every full-sized subset has the same order type. Countable cofinality gives Lindelöfness, point-finite covers are finite, and the closed discrete kernel requirement fails for the cover assignment by bounded principal initial segments.

But the specialization order makes all homeomorphisms trivial. Allowing deletion of finite sets from basic opens adds permutations but permits a cofinal sequence as a closed discrete kernel with its remaining uncovered points: every bounded prefix misses only finitely many points of the selected union. I cannot obtain both the infinite group and failure of the kernel condition.

### C062

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Quasi-H-closed](../../../content/properties/quasi-h-closed.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

If the space is countable, countable dense homogeneity forces discreteness by comparing X to X minus a nonisolated point. In the T1 case hereditary collectionwise normality gives regularity, so quasi-H-closedness gives compactness. Infinite compact metrizable examples have convergent sequences, while βN avoids those sequences but is not hereditarily normal. I cannot obtain an uncountable example avoiding the sequence obstruction and retaining hereditary normality, nor exclude the non-T1 case.

### C100

**Partial result or failed approach.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Countably compact](../../../content/properties/countably-compact.md) · [Subparacompact](../../../content/properties/subparacompact.md)

A nondiscrete candidate with open orbits and Toronto cannot have isolated points, since both the isolated part and its complement are open and one has full cardinality. Every nonempty open then has complement of smaller cardinality. Coideal topologies on ω₁ with the ideal of sets of order type below ω² have this symmetry, an infinite closed discrete set and failure of subparacompactness, but finite choices on successive disjoint blocks of type ω² never give a positive set.

A maximal almost disjoint family ideal can fix the selection problem, yet I do not know how to ensure that restrictions to all uncountable subsets are isomorphic.

### C119

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Rigid](../../../content/properties/rigid.md)

The initial-segment topology on ω₁ is a rigid example meeting the other conditions. In fact a nonrigid example would have to be T1. It would be noncompact of infinite cardinal κ. If there were a greatest point in the specialization order after identifying indistinguishable points, its class could not have full size by noncompactness.

First, X is T₀: a full transversal suffices, and if there are fewer than κ classes each of size below κ, deleting every class of one fixed occurring size removes fewer than κ points but eliminates that size, impossible. If any point has κ predecessors including itself, Toronto transfers a greatest point from that downset.

Repeatedly removing the greatest point for κ steps then produces a full reverse well-order, forcing rigidity. Each point also has fewer than κ successors, since its upward cone is compact. For regular κ choose a full antichain recursively, avoiding earlier comparabilities. For singular κ fix an infinite cardinal λ&lt;κ bounding one point's comparabilities.

By Toronto recursively choose κ points each comparable to at most λ later choices, using the full remaining subspace. The set mapping sending each chosen point to its later comparable choices has values of size below λ⁺&lt;κ, so the Hajnal free set theorem again gives a full antichain. Toronto now yields T1. I cannot deal with a T1 topology having only large nonempty opens and small path images while still being locally path connected and failing Lindelöf Σ.

### D008

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [Nodec](../../../content/properties/nodec.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Separable](../../../content/properties/separable.md)

A k-Menger space is Lindelöf by applying the constant sequence to the k-cover of finite unions from any cover without a finite subcover. Nodec then forces every nowhere dense subset to be countable, since it is closed discrete. The open orbits are clopen and countably many, so a nonseparable orbit would have to be crowded.

In a crowded T₁ orbit even a disjoint open family is countable, by taking a nowhere dense transversal. The homogeneous tree of finite strings with uncountable branching and neighbourhoods taking all but countably many whole successor cones does have a simple covering strategy (pass to the countably many omitted cones recursively), but a transversal of those cones is nowhere dense and accumulates at the root. I cannot combine the required smallness of nowhere dense sets with a homogeneous nonseparable covering example or prove it impossible.

### D054

**Partial result or failed approach.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Normal](../../../content/properties/normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Rigid](../../../content/properties/rigid.md)

The ordinary density topology on the line comes close. It refines a metric topology, is homogeneous by translations, crowded and sequentially discrete since countable sets are closed. Compact ordinary subsets inside a density-open neighbourhood can be chosen to have density one at the marked point by inner regular approximation on annuli with summably small relative errors.

Taking the density interior gives replies whose ordinary compact closures nest, so the strategy wins. But null sets are closed discrete, including the Cantor set, and normal separation would require more than continuum many continuous functions. In fact such functions are determined by their measurable classes modulo null sets, since every nonempty open has positive measure. I do not know a normal refinement or alternative strategy preserving sequential discreteness.

### E067

**Partial result or failed approach.**

**Required**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md) · [Rigid](../../../content/properties/rigid.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

If X is uncountable and has an isolated point, recursively removing isolated points while the remainder has full size gives an ω₁-long right-separated sequence, contradicting hereditary Lindelöfness. With no isolated points each nonempty open set has smaller complement by Toronto. For T₁ spaces of size ℵ₁ this gives the D-property: for an assignment take x and its countable missed set, which need not be discrete, but any countable T₁ subspace is D by greedily taking the first uncovered point in an enumeration.

The resulting set is closed discrete in the missed closed set because every point is eventually covered and sees only finitely many selected points in a covering neighbourhood. Adjoin x. The cocountable topology hence fails as an example. I cannot extend this to arbitrary smaller closed sets or handle all non-T₁ specializations. The countable initial-segment topology on ω fails metacompactness but is rigid.

### E075

**Partial result or failed approach.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

Such an X must be uncountable. Its isolated points form a countable clopen set by spread and open orbits. Deleting it leaves a full-sized open subspace with no isolated points, hence Toronto implies X had none. Therefore every nonempty open set has smaller complement, or adjoining one point to that complement would give an isolated point in a full-sized subspace.

In particular open orbits force homogeneity. The cocountable topology has the symmetry and spread but fails countable tightness, which follows from fan tightness on a constant family. I could not show that fan tightness forces σ-compactness for all such homogeneous Toronto spaces.

### E086

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

A countable free-ultrafilter extension of a discrete set is sequentially discrete with Gδ points and is not strongly locally homogeneous because its unique nonisolated point has singleton orbit. Finite examples are discrete since Gδ points imply T₁, so an uncountable example is needed. A one-point Lindelöfification gives excellent cover control but its added point fails to be Gδ. I cannot obtain an uncountable hereditarily normal replacement satisfying Hurewicz in every finite power.

### E117

**Partial result or failed approach.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

I get a conditional example assuming CH. In Cantor space K choose a dense set D of ω₁ successive Cohen points along a chain of countable elementary submodels covering all real codes. Include each new point from the next model onward and arrange that the first countably many meet a base. Thus every meagre set of K^k misses all tuples of distinct sufficiently late points, by successive Cohen genericity over the model containing a Borel hull code, for every finite k.

Lift each d to an ultrafilter on the regular open algebra of K extending its clopen neighbourhood filter. Write X for these lifts in the Stone space. The label map is continuous and injective. The lifts are dense, since a regular open B has every label in B represented in its Stone clopen. Thus X is zero-dimensional Hausdorff and extremally disconnected by density in the Stone space of a complete Boolean algebra.

There are no isolated points and no injective convergent sequences, the latter by taking disjoint open annuli for a subsequence and using the disjoint closures of the even and odd unions. Even a countably compact subspace must be finite: the label injection would be a homeomorphism onto a compact metric space, since images of its closed sets are countably compact and hence closed in K.

In each finite power the inverse images of Cantor basic rectangles form a countable π-base. A nowhere dense set projects to a nowhere dense label set: density of labels on an open rectangle would imply density of the lifts on its inverse image by refining any basic Stone box there to an ordinary label rectangle.

In particular all nowhere dense subsets of X are countable, so X is hereditarily Lindelöf (choose countably many open sets dense in the union, and the leftover is nowhere dense). Thus every subspace is regular Lindelöf. Each X^k is Rothberger by induction: on alternate turns cover a countable dense subset.

The remainder is nowhere dense, so by the choice of D is contained in countably many copies of X^(k−1) from early fixed coordinates and coordinate coincidences. Use separate infinite sets of remaining turns on each copy. Append as a clopen summand the countable space of isolated integers with one free-ultrafilter limit point.

No injective sequence can converge to that point by splitting its integer terms into two infinite sets, and there is no infinite compact subset there since such a countable compact Hausdorff subspace would be metrizable. Every neighbourhood of the extra point contains isolated points so strong local homogeneity fails.

All points are Gδ by the label map or countability. Every subspace is regular Lindelöf, hence collectionwise normal. The sum still has Rothberger finite powers by splitting into countably many copies of powers of X using fixed coordinates in the countable summand. Allocating turns to each finite power yields k-Menger, since compact sets are finite. I do not have an unconditional construction or consistency of nonexistence.

Related arguments include [E021](game.md#e021), [E061](compacta.md#e061).

### F036

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [Countable homeomorphism group](../../../content/properties/countable-homeomorphism-group.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

Under anticompactness the k-covers are the ω-covers. The finite selection demand entails Lindelöfness in all finite powers via covers of finite sets by open sets whose nth powers admit finite subcovers from a given cover of the nth power. An uncountable Lindelöf space with Gδ points and no infinite compacta is therefore not enough by itself.

My attempt using an oscillation construction with a Bohr topology to eliminate sequences gives one-power control but I cannot justify the required product covering argument. Different components of a tuple can impose incompatible demands on the same oscillation coordinate. The homeomorphism requirement alone could be arranged by adjoining a countably infinite discrete summand.

### F055

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Every countable set is closed discrete; the partition property gives normality. An open orbit is clopen and homogeneous, and only countably many such orbits are possible by weak Lindelöfness. The discrete orbits together can have only countably many points, so a crowded homogeneous example is needed.

In the stronger P-space case a clopen binary tree following a strong Choquet strategy would give a contradiction: split each clopen response region into two nonempty clopen pieces, let the first player pick one and make the reply region smaller and clopen, keeping the discarded clopen pieces as terminal cells. Every infinite branch has a nonempty open intersection by the strategy and P-property. The cells form an uncountable disjoint open cover. With just countable sets closed the branch intersections need not be open, and I cannot force this cover.

### F056

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Regular](../../../content/properties/regular.md) · [Totally countably compact](../../../content/properties/totally-countably-compact.md)

**Excluded**  [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

With complete regularity added I get a contradiction. An infinite compact subset of the Hausdorff reflection would supply infinitely many disjoint cozero sets meeting it. Every two complementary groups of these have disjoint closures by basic disconnectedness, since countable unions are cozero. Accumulation points from an uncountable almost disjoint family of groups give an uncountable discrete subspace in the compact subset (each point lies in the clopen closure of its own group and avoids the others after dropping finitely many terms).

Thus compact subsets of the reflection are finite; total countable compactness makes the reflection finite, giving open orbits by permutations of indistinguishable classes. I cannot justify the required availability of ambient cozero sets assuming only regularity.

### F100

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

Sequential discreteness gives T₁ and the hereditary collectionwise condition gives normal Hausdorffness. The groupable selection implies Lindelöfness by considering finite unions from a cover without a finite subcover. There are therefore countably many clopen orbits, one of which must be non-σ-compact, hence crowded by homogeneity.

A natural homogeneous sequentially discrete model uses finite supports and neighbourhoods requiring agreement on countable sets of coordinates. It fails the strong Choquet condition since the first player can insist on a fresh nonzero coordinate at every turn. More generally in a crowded Lindelöf regular P-space a strong winning strategy gives disjoint binary clopen splits with every branch intersection nonempty and open. Their union is closed by the finite levels, contradicting Lindelöfness. I cannot get this P-space behaviour from sequential discreteness or construct a non-P example.

### O026

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Cofinite topology](../../../content/properties/has-cofinite-topology.md)

Open orbits and the equal-cardinality inheritance rule out strict specialization. Indeed if x &lt; y in specialization, discarding all strict predecessors of x leaves x minimal and y not minimal. If the remaining cardinality were unchanged it would still have open orbits, so the comparable pair would have to be in the same orbit, impossible.

Similarly discard all strict successors of y. The discarded sets are disjoint, so both remainders cannot be smaller. Thus the space is R0. Finite spaces of that kind are Gδ spaces. For infinite size κ any proper closed set of size κ yields an isolated point in an equal-size subspace by adding one outside point.

Then X has an isolated point. The isolated and nonisolated parts are open by the orbit condition, so the latter must have size below κ by Toronto, forcing discreteness. Otherwise all proper closed sets are small, implying hyperconnectedness and hence homogeneity. Unless indiscrete, trimming one indistinguishability class to a singleton preserves cardinality and homogeneity, forcing T1 by Toronto.

The countable T1 case is Gδ. I did not rule out an uncountable homogeneous T1 countable-network example with small but possibly infinite proper closed sets. A countable network alone need not give Gδ closed sets in this separation range.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
