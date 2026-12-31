# Dense sets and homogeneity

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Check separability first. The quantifier over countable dense sets can be vacuous.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O022

**Example.** [Lean term for this direction](../terms/o016.md#o022).

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Bihomogeneous](../../../content/properties/bihomogeneous.md)

Let K be the Stone space of the complete Boolean algebra of regular open sets of Cantor space. This algebra is atomless and has the countable family of cylinder sets order dense, so K is crowded with countable pi-base. Closures of open unions of basic clopens are the clopens of their Boolean joins, so K is extremally disconnected.

Take a countable dense subspace D by choosing a point in each pi-base member. D remains crowded, extremally disconnected (disjoint opens lift to disjoint opens by density) and of countable pi-weight. There is no injective convergent sequence in K, since one could thin it to points in disjoint clopen shells about the limit and the even and odd shells would have intersecting closures.

In particular D is sequentially discrete. Wedge two copies of D at one point. The result is countable regular Hausdorff by clopen bases, hence hereditarily normal by regularity and hereditary Lindelöfness. The pi-bases off the wedge point suffice. Convergence is still trivial by passing to one branch, and every compact subset is finite since an infinite countable compact Hausdorff space has a nontrivial convergent sequence (each point has a countable base by compactness).

There are no isolated points, so compact sets have empty interior. Only the wedge point lies in the closures of two disjoint opens, namely the punctured branches, as each other point has an open extremally disconnected neighbourhood. It is fixed by all homeomorphisms.

**Informal check**

The complete regular open algebra gives an extremally disconnected crowded Stone space with a countable order-dense family. Density passes these features to the chosen countable subspace. The clopen shell argument rules out injective convergent sequences, sufficient in a T1 space. In the wedge each branch is closed, so a convergent injective sequence would yield one in a branch.

Clopen bases give hereditary regularity and countability gives hereditary Lindelöfness, hence complete normality with Hausdorffness. Off-centre pi-bases suffice since the centre is nonisolated. An infinite compact subspace would have a nonisolated point with a countable base by countability and compact Hausdorffness. Finite subsets have empty interior. Only the centre is adherent to two disjoint opens, preventing swaps. This requires a specialized Stone space and wedge.

### O042

**Example.** [Lean term for this direction](../terms/o034.md#o042). **The argument below has a gap.**

**Required**  [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Ultraparacompact](../../../content/properties/ultraparacompact.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md)

**How the checked proof supplies the missing refinement.** The later construction obtains a zero-dimensional product. In particular the regular locally countable factors have clopen bases. For any open cover of a zero-dimensional Lindelöf space, take a clopen refinement and then a countable subcover $(V_n)$. The sets $V_n\setminus\bigcup_{j<n}V_j$ are open, pairwise disjoint and still refine the cover. The proof term uses this implication through the lemma **ultra_of_zero_lindelof**.

**Earlier argument**

Use the following construction. Let I be Cantor space with fair product measure. There is a countable dense set D={d_n} in the cube 2^I with no injective sequence converging even in that cube. Enumerate, with infinite repetitions, disjoint pairs of clopen subsets of I of combined measure below 1/16. Let d_n agree with the nth binary digit except for being 0 on the first set and 1 on the second set of the nth pair.

This realizes every finite pattern infinitely often by taking small clopen neighbourhoods. Any two functions differ on a set of measure at least 3/8, excluding pointwise convergence by dominated convergence. Fix an infinite discrete subset E of D, e.g. choose one point in each of countably many disjoint basic open sets.

Use Moore's oscillation theorem from the solution of the L-space problem, in the following special case. There is osc on pairs ξ&lt;β&lt;ω₁ such that for any uncountable pairwise disjoint family of k-element subsets of ω₁ (k positive), any uncountable set of β's and any integer N, some tuple ξ₁&lt;...&lt;ξ_k from the family has N choices β_j above it from that set, j&lt;N, with osc(ξ_i,β_j)=osc(ξ_i,β_0)+j simultaneously for all i.

Choose real numbers t_ξ rationally independent together with 1. Colour the circle by the naturals, each colour containing an open interval. For ξ&lt;β let c(ξ,β) be the colour of osc(ξ,β)t_ξ modulo 1. In any such two uncountable families one can realize any fixed vector of k colours: first thin the family of tuples to one uniform finite bound N for hitting the specified product of intervals from every starting point, which exists for each tuple by Kronecker's theorem and compactness, then use the oscillation theorem.

Represent ordinal β in row ξ of D^ω₁ by d_{c(ξ,β)} if ξ&lt;β, and otherwise by a code in E chosen injectively among the countably many β≤ξ in that row. Include a Cantor-space coordinate r_β chosen injectively in β. Make two versions Z₀ and Z₁, using the same r_β and tail labels for ξ&lt;β but disjoint sets of E codes for the two versions in each row ξ≥β.

Each resulting space is hereditarily Lindelöf. Otherwise there is a right-separated sequence of length ω₁ (successively take points escaping previous covering sets in a non-Lindelöf subspace). Pass to strictly increasing ordinals and common basic restrictions on the Cantor coordinate. Thin the finite sets of rows specifying the separating neighbourhoods to a Δ-system and thin to the same actual values in its root, possible by countability of D.

Thin also to a fixed vector of actual labels on the ordered petals. The colouring property sends some later ordinal into the prescribed labels of an earlier petal, since the petals are pairwise disjoint and one can first ensure that their maxima dominate their associated ordinals by adjoining the ordinal to each finite row set before thinning.

Empty petals would already contradict right separation. Thus no such sequence exists. There is no convergent injective sequence, since a row above all its ordinals uses distinct E codes. Their disjoint sum Z is a zero-dimensional Hausdorff space of weight at most c. Embed Z into a cube on at most c coordinates by a clopen basis.

Enlarge the cube to 2^I if necessary and place Z at the zero tag in 2^I×2^ℕ. Add the points (d_n,e_n) with e_n the nth unit vector. They are isolated, countably many and dense because every finite pattern on I recurs arbitrarily late. Call the result W. This remains hereditarily Lindelöf as a countable union of hereditarily Lindelöf subspaces, and has no convergent injective sequences by the projection test on the added points and the test on Z.

It is zero-dimensional Hausdorff and every subspace is regular Lindelöf, hence paracompact and collectionwise normal. Each singleton is Gδ by covering its complement by countably many clopens missing it. Consequently every compact subspace is first countable (in a compact Hausdorff space shrink the countable intersection to nested closed neighbourhoods and use compactness), hence finite.

The added singletons give countable π-weight. There is no countable network, since membership in a countable network would embed the underlying set injectively into Cantor space with inverse continuous on its image. An uncountable such image has a nonisolated point and thus a nontrivial convergent sequence.

Take the product W×B with the countable crowded subgroup B of integer powers z ↦ z^m of the circle under pointwise convergence. Different powers can be made arbitrarily close on any finite list of coordinates by compactness, so this group has no isolated points. After translating the limit to 0 an injective convergent sequence would give powers tending pointwise to 1 with integrals eventually zero, contradicting dominated convergence.

Compact subsets of B are finite by countability and Hausdorffness (a countable compact Hausdorff space is metrizable by separating all pairs with countably many functions). The product is again hereditarily Lindelöf by taking countably many slices, and regular Hausdorff, so hereditarily paracompact and hereditarily collectionwise normal.

Compact subsets are finite by projection and there are no isolated points, hence no compact neighbourhoods. Both factors, and thus the product, are sequentially discrete, by the T₁ property and the injective subsequence test. The added isolated points times B give a countable dense set of points with countable neighbourhoods.

Some point has no countable neighbourhood since the space is Lindelöf and uncountable. Adjoining a point without a countable neighbourhood to the indicated countable dense set prevents any homeomorphism between the two dense sets. The product square is not Lindelöf. Indeed Z is closed in W and B is T₁, so the square contains a closed copy of Z₀×Z₁.

In this copy the pairs with matching β are closed by equality of the Cantor coordinates. Each pair is isolated among them using row β. Choose disjoint neighbourhoods of the two codes, each isolating its member within E. Larger ordinals have identical row labels on the two sides and smaller ones have distinct E codes from those prescribed.

This uncountable closed discrete set prevents Lindelöfness. If a space is ω-Rothberger its square is Lindelöf. Given a cover of the square with no finite subcover, every finite set of points has an open neighbourhood whose square is covered by finitely many members, by taking rectangles around all finitely many pairs and intersecting their corresponding sides at each point. Such neighbourhoods form an ω-cover. Repeating it gives countably many whose squares cover the square, a contradiction.

**Gap in the argument**

The oscillation and digit constructions support the two hereditarily Lindelöf spaces without injective convergent sequences. The common tail labels and separate initial codes make the matching pairs closed discrete, which obstructs ω-Rothberger by the square-cover argument. The power group and product checks support sequential discreteness, absence of compact neighbourhoods and failure of dense homogeneity.

The response never checks ultraparacompactness. It concludes hereditary paracompactness and collectionwise normality for the product, which do not by themselves give disjoint open refinements. One would still have to establish a clopen base for the product, in particular for the power group, and use it to obtain the disjoint refinements. I have treated this missing sign as a gap in the submitted argument.

Related arguments include [O014](diagonal.md#o014), [O018](diagonal.md#o018), [O081](dense.md#o081), [O109](symmetry.md#o109).

### O081

**Example.** [Lean term for this direction](../terms/o080.md#o081).

**Required**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

Use the following construction. Let I be Cantor space with fair product measure. There is a countable dense set D={d_n} in the cube 2^I with no injective sequence converging even in that cube. Enumerate, with infinite repetitions, disjoint pairs of clopen subsets of I of combined measure below 1/16. Let d_n agree with the nth binary digit except for being 0 on the first set and 1 on the second set of the nth pair.

This realizes every finite pattern infinitely often by taking small clopen neighbourhoods. Any two functions differ on a set of measure at least 3/8, excluding pointwise convergence by dominated convergence. Fix an infinite discrete subset E of D, e.g. choose one point in each of countably many disjoint basic open sets.

Use Moore's oscillation theorem from the solution of the L-space problem, in the following special case. There is osc on pairs ξ&lt;β&lt;ω₁ such that for any uncountable pairwise disjoint family of k-element subsets of ω₁ (k positive), any uncountable set of β's and any integer N, some tuple ξ₁&lt;...&lt;ξ_k from the family has N choices β_j above it from that set, j&lt;N, with osc(ξ_i,β_j)=osc(ξ_i,β_0)+j simultaneously for all i.

Choose real numbers t_ξ rationally independent together with 1. Colour the circle by the naturals, each colour containing an open interval. For ξ&lt;β let c(ξ,β) be the colour of osc(ξ,β)t_ξ modulo 1. In any such two uncountable families one can realize any fixed vector of k colours: first thin the family of tuples to one uniform finite bound N for hitting the specified product of intervals from every starting point, which exists for each tuple by Kronecker's theorem and compactness, then use the oscillation theorem.

Represent two points (β,0),(β,1) for every ordinal β in row ξ of D^ω₁ by d_{c(ξ,β)} if ξ&lt;β, and otherwise by a code in E chosen injectively among the countably many pairs with β≤ξ in that row. Include a Cantor-space coordinate r_β chosen injectively in β, using the same r_β for the two points. The resulting space Z is hereditarily Lindelöf.

Otherwise there is a right-separated sequence of length ω₁ (successively take points escaping previous covering sets in a non-Lindelöf subspace). Pass to strictly increasing ordinals and common basic restrictions on the Cantor coordinate. Thin the finite sets of rows specifying the separating neighbourhoods to a Δ-system and thin to the same actual values in its root, possible by countability of D.

Thin also to a fixed vector of actual labels on the ordered petals. The colouring property sends some later ordinal into the prescribed labels of an earlier petal, since the petals are pairwise disjoint and one can first ensure that their maxima dominate their associated ordinals by adjoining the ordinal to each finite row set before thinning.

Empty petals would already contradict right separation. Thus no such sequence exists. There is no convergent injective sequence, since a row above all its ordinals uses distinct E codes. This is a zero-dimensional Hausdorff space of weight at most c. Embed Z into a cube on at most c coordinates by a clopen basis.

Enlarge the cube to 2^I if necessary and place Z at the zero tag in 2^I×2^ℕ. Add the points (d_n,e_n) with e_n the nth unit vector. They are isolated, countably many and dense because every finite pattern on I recurs arbitrarily late. Call the result W. This remains hereditarily Lindelöf as a countable union of hereditarily Lindelöf subspaces, and has no convergent injective sequences by the projection test on the added points and the test on Z.

It is zero-dimensional Hausdorff and every subspace is regular Lindelöf, hence paracompact and collectionwise normal. Each singleton is Gδ by covering its complement by countably many clopens missing it. Consequently every compact subspace is first countable (in a compact Hausdorff space shrink the countable intersection to nested closed neighbourhoods and use compactness), hence finite.

The added singletons give countable π-weight. There is no countable network, since membership in a countable network would embed the underlying set injectively into Cantor space with inverse continuous on its image. An uncountable such image has a nonisolated point and thus a nontrivial convergent sequence.

The two points over any β agree on all rows below β and on r_β. Thus Z has no Gδ diagonal. Indeed each open neighbourhood of the diagonal would give a cover by basic open sets whose squares are contained in it. Choose countably many by Lindelöfness. For countably many diagonal neighbourhoods, only countably many rows are used altogether.

A pair over β above those rows lies in every one of the neighbourhoods. A Gδ diagonal on W would restrict to one on Z. Finally the isolated points of W form a countable dense set which no homeomorphism can carry to its union with a nonisolated point. W is sequentially discrete by T₁ and the injective subsequence criterion.

**Informal check**

Moore's oscillation result plus simultaneous rotations gives the finite patterns required after Δ-system thinning. The extra index on each petal ensures the witness is later, and the two points per ordinal cause no obstruction to thinning. Higher rows rule out injective convergence, as does the measure separation for the added dense isolated points.

Thus the Hausdorff space is sequentially discrete. Hereditary Lindelöfness and regularity imply hereditary paracompactness. Countable square refinements along the diagonal would use only boundedly many rows, leaving the two points over a larger ordinal together, so the diagonal cannot be Gδ. The countable dense isolated set is invariant and can be enlarged by a nonisolated point. The oscillation construction is non-immediate.

Related arguments include [O014](diagonal.md#o014), [O018](diagonal.md#o018), [O042](dense.md#o042), [O109](symmetry.md#o109).

### O104

**Example.** [Lean term for this direction](../terms/o092.md#o104).

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md) · [P-space](../../../content/properties/p-space.md) · [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Use an unrooted tree with uncountably many neighbours at each vertex, the same cardinal at every vertex. Distinguish countably infinitely many incident directions at each vertex, carrying a copy of the same free ultrafilter on the integers. A basic neighbourhood of a vertex consists of it together with the entire components in a set of directions whose complement is countable and whose distinguished part belongs to that ultrafilter.

These give a topology since any included component is open (at each of its points omit at most the direction leading back). It is T1 and cutting an edge gives clopen parts. Any two vertices can be interchanged by reflecting their joining path and extending recursively on outgoing branches by bijections preserving the distinguished, ultrafilter and remaining directions up to finite changes.

Finitely many prescribed images in a bijection of neighbour sets can be imposed by a finite permutation. Root the tree temporarily. For a point and open set take a basic neighbourhood inside it omitting the parent direction. If two such neighbourhoods intersect, their roots are comparable and the lower root belongs to the upper root's open set, giving monotone normality.

Distinguished neighbours accumulate at their vertex, so the T1 space is not a P-space. One level is uncountable discrete, ruling out a countable network. Every compact set is finite. At any node, if infinitely many child cones meet a compact set, choose a countably infinite subcollection of those children omittable by the filter (split a countably infinite collection into two infinite parts).

The corresponding cones and their open complement contradict compactness. The subtree of prefixes meeting the set below is thus finitely branching. If infinite, it has an infinite branch. The branch vertices together with their respective off-branch components, grouped one set per vertex, partition the space into opens by cutting the one or two path directions there.

Infinitely many pieces must meet the compact set, another contradiction. There are no isolated points, hence no compact neighbourhoods. For the k-game, start with the root known. At each turn take one member containing a scheduled finite set of known vertices, and for each of those vertices record as known all its children whose entire cone is not contained in that member.

This adds only countably many vertices. Dovetail over enumerations of these additions so every finite set of ever known vertices is eventually scheduled together. For any finite target, take for each target point the deepest ever known ancestor including itself. When all these ancestors are scheduled together the target is covered, since a missing target would cause the next child on its path to be recorded. This full-history strategy even uses single choices.

**Informal check**

Branch bijections can impose the two path directions by finite corrections without changing the free ultrafilter. The rooted descendant neighbourhoods meet only when comparable, then contain the lower centre in the upper one, proving the T1 monotone condition. The countable distinguished neighbours accumulate, and an uncountable discrete level rules out a countable network.

The omitted-child cover limits compacta to finitely branching prefix trees. An infinite branch would yield the stated open partition with infinitely many pieces met, so compacta are finite and cannot be neighbourhoods. Dovetailing works because each addition is countable and any finite target has finite ancestral paths, making the deepest recorded ancestors a sufficient scheduled set for k-coverage. This is a specialized tree and strategy.

### O116

**Example.** [Lean term for this direction](../terms/o110.md#o116).

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

Let D be countably infinite with a free ultrafilter u and C the Cantor space. On D ⊔ C take as nonempty opens A ∪ B with A in u and B open in C, possibly empty. Nonempty opens intersect, so their closures are the whole space, giving extremal disconnectedness. D is a countable dispersion set. For each n remove the first n elements of D to get a tail T_n.

Cover by the sets T_n ∪ {d} for d in D and T_n ∪ B for binary cylinders B of length n in C. Unions of squares of cover elements are open, and their intersection is precisely the diagonal by inspection of the two parts and cross pairs. The space is uncountable and D and D plus one Cantor point are countable dense sets which cannot be carried to each other, since precisely the points of D have countable open neighbourhoods.

Finally K_n = C plus the first n points of D is compact. From any ω-cover select successively disjoint finite nonempty blocks covering K_n^n by nth powers, for n ≥ 1. Removing finitely many old members still leaves an ω-cover since one can enlarge any test set by a point missed by each removed member. Compactness supplies the finite blocks and every finite subset is contained in one member of each sufficiently late block.

**Informal check**

The ultrafilter enforces hyperconnectedness and thus extremal disconnectedness. The uncountable Cantor remainder is totally disconnected. Distinct discrete labels eventually fall outside the common tails, cross pairs separate once their label falls outside the tail, and different Cantor points split by finite prefixes.

This verifies the diagonal formula. Countable open neighbourhoods distinguish the dense countable part from the Cantor points, disproving dense homogeneity. Each compact stage is a finite union of compact subspaces. After finitely many removals the enlarged test sets preserve the ω-cover, so finite-power compactness gives pairwise disjoint blocks covering every fixed finite set eventually. The topology and block argument are nonroutine.

## Proposed constructions

### B094

**Proposed construction.**

**Required**  [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Has a cut point](../../../content/properties/has-cut-point.md)

Let Z be the countable direct sum of countably many binary fields with the topology induced by all binary linear functionals, viewed inside a binary cube with index set J. It is zero-dimensional Hausdorff and crowded. It has no countable π-base. Given countably many nonempty opens take a basic cylinder in each.

A functional outside the span of all the countably many restrictions used to define these cylinders exists because the dual is uncountable. Its kernel contains none of those cylinders, by linear independence from each finite defining family. Also every compact subset of Z is finite. An infinite countable compact Hausdorff space contains an injective convergent sequence, whereas differences from a putative sequence limit in Z have an independent subsequence on which some linear functional is constantly 1.

In the cube [0,1]² × [0,1]^J take the points (b,t,tz) for b,t in [0,1] and z in Z. These are square pages joined along their common edge t=0. The positive-height part is a product with Z, so a countable π-base would give one in Z by projection. This regular Hausdorff space is hereditarily Lindelöf as a countable union of second countable subspaces.

Every subspace is therefore normal and collectionwise normal, since discrete closed families have only countably many nonempty members by Lindelöfness, and one can first expand each away from all other closed members with closure still missing them and then remove finitely many earlier closures. Removing one point leaves connected pages with a common nonempty part of the edge.

The edge points are exactly the points with a base of connected neighbourhoods. At the edge use small rectangles in b,t across every page, which form a base since all remaining coordinates are bounded by t. Elsewhere connected sets within the positive-height part project to a singleton in crowded Z. There is a countable dense set avoiding the edge by using positive-height rational grids, and adding an edge point gives an inequivalent one.

Finally suppose a continuous f has no fixed point. Write b,t also for the coordinate functions. On the common edge take the compact set of x where b(f(x))=b(x). Its images have strictly positive height so their page labels form a compact and therefore finite subset F of Z. Enlarge F to be nonempty if needed.

In each page i in F consider the compact set of x where both b and t are unchanged by f. Such x lie off the edge and their image labels form a compact subset of Z missing i. Choose pairwise disjoint clopen neighbourhoods V_i of i avoiding the respective sets of labels. Retract to the finite book by taking each label in V_i to i with b,t unchanged and collapsing the other pages vertically to the edge.

This is continuous, including at the edge since height never increases. The composite with f restricted to the finite book has a fixed point by the Lefschetz fixed point theorem for a compact contractible polyhedron. It cannot lie on the edge by the choice of F, nor off it by the choice of V_i, a contradiction.

### C007

**Proposed construction.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Submetrizable](../../../content/properties/submetrizable.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Fix a free ultrafilter p on N. Use the tree of finite sequences from E = N^N, with an open set required to contain, along with any node, all its children indexed by some box ∏ P_i with P_i in p. This defines a topology since two boxes have a common subbox. All descendant cones are clopen, and neighbourhoods can be shrunk to rooted subtrees retaining a box of children at each node.

Such a subtree contains every intermediate node on a path from its root to any member. Thus two such neighbourhoods which intersect have one root in the other neighbourhood. This separates any separated sets by taking the unions of rooted neighbourhoods of their points avoiding the opposite set. No neighbourhood is countable since a box has cardinal c.

For incomparable nodes one can swap their clopen cones by prefix substitution. For comparable distinct nodes remove from the ancestor cone the child cone containing the descendant, obtaining two disjoint clopen rooted spaces again homeomorphic by prefix substitution with a relabelling at the first step.

Indeed there is a bijection E onto E minus one label preserving the box filter both ways, by shifting an infinite list starting with that label and lying outside a fixed box, fixing the box pointwise. This gives bihomogeneity. No sequence converging to x can have infinitely many terms strictly below it in its cone.

For their first child labels look at the first numerical coordinate. Some p-set misses infinitely many of these values counted with multiplicity, by deleting a repeated value or partitioning infinitely many distinct values into two infinite parts. The corresponding box neighbourhood contradicts convergence.

Finally each coordinate projection to the ordinary countably branching finite-sequence tree with p-successor topology is continuous. This latter tree has countably many clopen cones separating its points. These tests over all coordinates give a continuous injection into a countable Cantor cube, hence submetrizability.

### C088

**Proposed construction.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Projectively γ](../../../content/properties/projectively-gamma.md)

Use a countable tree T in which each vertex has one parent, countably many numbered children, and all parent rays eventually merge. For example use a doubly infinite spine with the next spine vertex child 0 and attach ordinary countably branching descendant trees at all other slots. Fix a free ultrafilter p on N.

A set is open if at each of its points the indices of children in the set belong to p. Descendant cones including their roots are clopen (omitting one child is harmless), separate points and give Hausdorffness. Within a neighbourhood keep only the descendants reached from its point along paths entirely inside that neighbourhood.

This is open by the child rule and closed since every omitted descendant has a cone missing the retained set and the original cone is clopen. Hence T has a clopen base, is crowded and has Gδ points by countability. A point outside an open O belongs to cl O exactly when p-many children belong to cl O: if p-many children avoid the closure, combine open neighbourhoods of them missing O with the point itself.

For the converse every neighbourhood meets such a child's neighbourhood. Thus closures of opens are open. The space is homogeneous: match the parent rays from any two vertices, at each ancestor using a finite permutation of child slots to match the next vertex, and extend by matching numbered descendant trees on unused slots.

These permutations preserve p. Take the disjoint sum of c copies of T, still homogeneous, crowded, with Gδ points and open closures of opens. Disjoint opens have disjoint clopen closures, which are zero sets. Every open cover admits a partition by clopen sets refining it: in each copy take a countable clopen subcover refining the cover and subtract from each member all predecessors.

For each closed pair use the partition refining the cover by the two complements to obtain disjoint opens covering the space and containing the respective closed sets. The partitions between closed sets can therefore all be empty. Map the copies constantly onto distinct points of [0,1], surjectively and continuously. The open sets of relative Lebesgue measure below 1/2 form an omega-cover of the interval with no gamma subcover: any sequence of distinct members of a gamma subcover would have indicators tending pointwise to 1, contradicting bounded convergence.

Related arguments include [C072](selection.md#c072), [C091](game.md#c091), [C115](dense.md#c115).

### C115

**Proposed construction.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Rothberger](../../../content/properties/rothberger.md)

Use a countable tree T in which each vertex has one parent, countably many numbered children, and all parent rays eventually merge. For example use a doubly infinite spine with the next spine vertex child 0 and attach ordinary countably branching descendant trees at all other slots. Fix a free ultrafilter p on N.

A set is open if at each of its points the indices of children in the set belong to p. Descendant cones including their roots are clopen (omitting one child is harmless), separate points and give Hausdorffness. Within a neighbourhood keep only the descendants reached from its point along paths entirely inside that neighbourhood.

This is open by the child rule and closed since every omitted descendant has a cone missing the retained set and the original cone is clopen. Hence T has a clopen base, is crowded and has Gδ points by countability. A point outside an open O belongs to cl O exactly when p-many children belong to cl O: if p-many children avoid the closure, combine open neighbourhoods of them missing O with the point itself.

For the converse every neighbourhood meets such a child's neighbourhood. Thus closures of opens are open. The space is homogeneous: match the parent rays from any two vertices, at each ancestor using a finite permutation of child slots to match the next vertex, and extend by matching numbered descendant trees on unused slots.

These permutations preserve p. Take the disjoint sum of c copies of T, still homogeneous, crowded, with Gδ points and open closures of opens. Disjoint opens have disjoint clopen closures, which are zero sets. Every open cover admits a partition by clopen sets refining it: in each copy take a countable clopen subcover refining the cover and subtract from each member all predecessors.

Given a neighbourhood R of the diagonal, cover by opens whose squares lie in R and refine to such a partition. The union S of the partition squares is an open equivalence relation, so S composed with itself is S⊆R. Repeating the cover by copies witnesses failure of Rothberger.

Related arguments include [C072](selection.md#c072), [C088](dense.md#c088), [C091](game.md#c091).

### D029

**Proposed construction.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Homogeneous](../../../content/properties/homogeneous.md)

Let Y be the countable product of countably infinite cofinite spaces. It is second countable, has Gδ points, and any two nonempty basic open sets meet in uncountably many points. Fix p. Keep the old neighbourhood base at p and allow deletion of arbitrary countable sets away from p, using as additional basic opens O minus (D union {p}) for old open O and countable D.

Any two nonempty opens still meet, hence the space is superconnected. In a basic cover, countably many underlying old opens cover Y, leaving only countably many deletions to cover. No countable subset is dense, so countable dense homogeneity is vacuous. The original Gδ representations persist. Only p can be the limit of an injective sequence, since every other point can exclude the range apart from itself. At p the sequence of constant vectors with successively distinct coordinate values converges. This excludes homogeneity.

## Partial results and failed approaches

### A068

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [ω-bounded](../../../content/properties/omega-bounded.md)

**Excluded**  [Radial](../../../content/properties/radial.md)

Bihomogeneity precludes strict specialization by interchanging the two comparable points. The quotient identifying indistinguishable points is thus T1, retains hereditary collectionwise normality (pull back a discrete family, then use saturation of opens), and is Hausdorff, bihomogeneous and ω-bounded.

Radiality passes both ways through this quotient by lifting representative choices. A large Cantor cube gives the desired failure of radiality at the all-ones point from finite supports but fails hereditary normality. Restricting to countable support gives a Fréchet space by successively approximating on more of the coordinates already used. I lack a hereditarily collectionwise normal replacement or an argument forcing radiality in this class.

### A090

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Normal](../../../content/properties/normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md)

Pair interchange eliminates strict specialization. After identifying indistinguishable points the quotient is T1 and normal, still bihomogeneous, k-Lindelöf and an F-space. Indeed opens are saturated, compact subsets lift to compact inverse images, and real functions descend. ω-Menger is unchanged. The quotient is Lindelöf by using finite unions from an arbitrary cover.

If it is a P-space it is ω-Menger: Lindelöf P-spaces have Lindelöf finite powers by countably covering each vertical fibre by boxes and intersecting countably many horizontal neighborhoods. Thus each ω-cover reduces countably, and countably intersecting one member per cover about each finite subset gives another ω-cover reducible countably; one can then assign the countably many intersections to successive innings. I cannot handle non-P F-spaces with these homogeneity and covering properties.

### C052

**Partial result or failed approach.**

**Required**  [Fully normal](../../../content/properties/fully-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

I can build an example assuming CH, with no argument yet for ZFC or consistency of nonexistence. Work in C = 2^N as a Boolean group and take its absolute K, the Stone space of the complete regular-open algebra. This is extremally disconnected by the join formula for clopen closures. The map π onto C is restriction to the ordinary clopens.

Every regular-open basic clopen [U] contains π⁻¹(U) and is contained in π⁻¹(cl U). Translations lift to K. Pick an ultrafilter u over zero. For a dense subgroup G of C take S = {x+u : x in G}. It is homogeneous by translations, indeed bihomogeneous since these have order two. S is dense in K, hence extremally disconnected and has disjoint clopen closures for disjoint cozeros.

The projection is a continuous injection and preimages of ordinary basic opens form a countable π-base. Under CH build G as an uncountable Luzin subgroup (countable intersection with each meagre set), starting with the finite-support group. At each countable stage adjoin generators avoiding the first countably many meagre requirements under all nonzero finite linear combinations and all translations by the old group.

These are countably many dense Gδ requirements after enlarging the meagre sets to meagre Fσ sets. For S, every open subspace is Lindelöf. Refine an open cover there to traces of [U]. Countably many ordinary U have the same union as all of them. Points missed project into the nowhere dense boundary of that union, leaving countably many by the Luzin property.

Thus S is perfectly normal and paracompact Hausdorff, with no isolated points and Gδ points. Additionally maintain that every finite subset of G has infinitely many common zero coordinates. For a new generator this is a countable list of dense Gδ conditions asking for infinitely many zeros among the common zeros of each old finite subset.

Then the clopens of points having zero at coordinate n form an ω-cover. The family of all subsets either meagre in the ambient Cantor space after projection or contained modulo such a meagre set in one of those clopens is closed under liminf. Indeed a meagre bound recurring infinitely often or a single coordinate bound recurring infinitely often suffices, and infinitely many distinct coordinate bounds give a meagre liminf by independence of the bits in the category sense.

The family omits S since the Luzin group is nonmeagre in each ordinary open it meets (each such trace is uncountable by density and group translations). This refutes δ.

Related arguments include [C031](compact-covers.md#c031), [C053](countability.md#c053).

### C056

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Under CH I get the following conditional construction. In Cantor space let I be the ideal of subsets S of N with finite sum of 1/(n+1) over S. Refine the topology at each x by allowing all first-difference levels in N∖S together with x itself, for arbitrary S∈I. These are clopen basic sets since membership off x is ordinary locally constant.

Every nonempty open contains an ordinary cylinder, translations by binary addition act as homeomorphisms, and no injective sequence converges: along a converging sequence first-difference levels tend to infinity and an infinite sparse subsequence has summable levels. Enumerate the ordinary closed sets and the even-coordinate strings separately in type ω1.

Starting with the countable finite-support subgroup, at stage α adjoin a generator with the α-th even string, ensuring its translates by the current countable subgroup avoid all earlier closed sets' relative boundaries in the respective fixed-even-string fibres. This is possible by Baire in the free odd coordinates and CH.

In the resulting dense subgroup H every point of any ordinary closed F isolated in the refined topology relative to F must be in the boundary of F in its even-string fibre, since the odd levels have divergent harmonic sum. Thus only countably many points of H are so isolated in F. Every relatively open U of H is a countable union of clopens: remove the ordinary relative interior, and for remaining points take F the ordinary closure of H∖U.

Each such point lies in F but has a basic neighbourhood avoiding H∖U, so is isolated in F since away from its centre that neighbourhood is ordinarily open. Cover the countable remainder individually by basic sets inside U. Hence H is hereditarily Lindelöf, with a clopen base, and perfectly normal (disjoint clopen refinement by subtracting predecessors in a countable clopen refining cover).

The even projection maps continuously onto Cantor space, preventing Rothberger and even omega-Rothberger by using covers by opens of measure less than 2^(-n-2) at inning n, which include neighbourhoods of every finite set. Adjoin as a disjoint sum a copy of the countable finite-support subgroup with the same refinement.

Countable clopen refining covers yield disjoint refinements, so discrete closed families have disjoint neighbourhoods by refining the cover of sets meeting at most one member. An ordinary continuous injection into a metric sum gives a regular Gδ-diagonal. The added component consists precisely of the points with countable neighbourhoods, since ordinary cylinders in H have finite-index translates covering H.

Countable dense sets containing the entire added summand or omitting one of its nonisolated points cannot correspond under a homeomorphism. The even projection extends constantly over that summand, and sequential discreteness persists. I lack the unconditional result and an opposing consistency argument.

Related arguments include [C020](selection.md#c020), [C023](selection.md#c023), [C110](countability.md#c110).

### C065

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

Under CH a conditional construction is available. Start with a Lindelöf zero-dimensional Hausdorff extremally disconnected weak P-space S of size ω₁ with Gδ points and no isolated points. One way uses the Stone space of the probability algebra of ω₁ fair bits. At each countable stage choose an ultrafilter on the coordinates available so far, meeting a prescribed positive element and respecting all earlier listed countable join identities supported there.

This is possible by the Baire theorem since failures are nowhere dense. By CH schedule all positive elements and join identities after their countable supports are available, repeating each positive requirement unboundedly often. Use the first ω bits to give all points distinct projections, avoiding countably many values.

Allocate distinct fresh bits for each initial segment and each point in that segment, requiring that point alone to have bit one among that segment, possible by finite independence from the coordinates available at the respective choices. Thus countable subsets are closed discrete. The points are dense, and ccc gives a countable subfamily attaining the join of any clopen cover, missing only countably many points by the scheduled join identities.

This gives S. Take the Alexandroff duplicate D of S, with one isolated copy per point and at each base point both copies of a neighbourhood except its own isolated twin. This remains Lindelöf (a cover on the base leaves countably many twins), zero-dimensional with Gδ points and with all countable subsets closed discrete.

It is an F-space. Indeed a continuous real function differs on twins by at least a given positive ε at only countably many pairs, by covering the base by countably many neighbourhoods of oscillation below ε. Thus off countably many pairs each cozero agrees with the full lift of its base trace. The exceptional pairs form a closed discrete set, so no new common boundary point of disjoint cozeros arises.

Embed D into βN minus N by constructing a surjection of Boolean algebras from P(N) modulo finite to the clopens of D. Under CH enumerate both algebras in length ω₁ (clopens are countable unions of basic sets). Extend a partial homomorphism with countable domain to any further subset by separating the images of the two countable ideals it forces below it and below its complement.

Their unions are disjoint cozeros with disjoint closures, separable by a clopen by zero-dimensional Lindelöfness. To put a target clopen in the range, split every nonzero old domain element into two infinite parts simultaneously by diagonalization, allowing arbitrary assignment to this new splitter. The resulting ultrafilters embed D since all clopens occur.

Now N together with the embedded D in βN is Lindelöf regular and hence collectionwise normal. It has Gδ points as N is countable, no injective convergent sequence by extremal disconnectedness, an uncountable discrete subspace of twins, and lacks countable dense homogeneity since N is precisely the isolated set but adjoining one other point still gives a countable dense set. I have no proof without CH or of a converse consistency result.

### C102

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Normal](../../../content/properties/normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. There is no countable dense subset, so countable dense homogeneity is vacuous. Perfect normality gives Gδ points and normality, Lindelöfness gives weak Lindelöfness, and disjoint cozeros have disjoint clopen closures by extremal disconnectedness.

Related arguments include [C001](category.md#c001), [C021](category.md#c021), [C040](selection.md#c040), [C090](remainders.md#c090), [C114](f-spaces.md#c114).

### D044

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Has a nonempty compact set of countable character](../../../content/properties/has-compact-set-of-countable-character.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Resolvable](../../../content/properties/resolvable.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

If the compact set were a single point, its countable character would give a countable decreasing neighbourhood base. In a T₁ space resolvability forbids isolated points, giving an injective convergent sequence at that point. A finite indiscrete block would evade this and allow resolvability, but in a separable example a dense set using just one of an indistinguishable pair and another using both can obstruct dense homogeneity.

In particular a disjoint open indiscrete pair forces any dense set to meet it and makes the cardinality of the intersection relevant. A nonseparable summand would avoid the dense-homogeneity issue. I have not found such a hereditarily collectionwise normal σ-relatively compact summand without convergent injections, nor an argument handling infinite compact sets of countable character.

### D045

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md)

The failure of countable dense homogeneity requires a countable dense set, so the space is ccc. The partition requirement implies normality by repeating a disjoint closed pair, and the diagonal implies T₁. Thus basic disconnectedness actually gives extremal disconnectedness (a maximal disjoint cozero family inside any open set has countable union dense in it).

Compact subsets must be finite, as a compact Hausdorff Gδ-diagonal space is metrizable while disjoint alternating open sets preclude convergent injective sequences. I cannot construct a separable normal example retaining this disconnection and the diagonal while failing ω-Rothberger, or show that it is impossible.

### D063

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

A natural homogeneous candidate is the countable-box topology on 2^ω₁, with basic sets specifying countably many coordinates. It is a P-space, has all countable sets closed, and the second player can use basic responses retaining earlier prescriptions, so their countable union has a total extension. A regular Gδ diagonal would force Gδ points and then discreteness.

However prescribing the first ω coordinates gives an uncountable clopen partition, violating weak Lindelöfness. Restricting to finite supports removes that particular partition but makes the space a countable union of closed nowhere dense support-size bounds, inconsistent with strong Choquet. I do not know how to reconcile weak Lindelöfness with the game and complete normality.

### D079

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Ultraparacompact](../../../content/properties/ultraparacompact.md)

Assuming an uncountable Q-set Y in Cantor space, take all finite binary strings D isolated and a point for each y in Y, with basic neighbourhoods consisting of y and prefixes of y at lengths belonging to a fixed free ultrafilter. This is Hausdorff and continuously injects into the metric compactification of the binary tree by branches.

An injective convergent sequence to y would eventually have to consist of its prefixes, and one of two disjoint infinite sets of their lengths can be excluded by the ultrafilter. Hence compact and even countably compact subsets are finite by the metric injection. Every subset of D has clopen closure by ultrafilter decisions, giving extremal disconnectedness by density of D.

Disjoint closed sets can be separated by clopens. Partition Y into the required two colours, each a relative Fσ by the Q-set property. Approximate by increasing sequences of closed pieces for the two colours, with ambient representatives. At a string of length n find the earliest piece among the first n pieces whose representative meets the cylinder and use its colour, defaulting arbitrarily.

Along each y the colours eventually agree by closedness of the finitely many earlier contrary pieces. Override the colours at strings lying in either prescribed closed set. At branches of one closed set these overrides for the other occur at ultrafilter-small lengths by closedness. The clopen closure of the first colour of strings separates the two closed sets, giving empty partitions.

X is separable but has an uncountable closed discrete subspace Y, so it is not Lindelöf. It is not ultraparacompact since separability forces every disjoint open family of nonempty sets to be countable. D and D with one branch adjoined are countable dense sets that cannot be interchanged because isolation is invariant.

The metric injection into its image also gives realcompactness: in the evaluation embedding by all continuous real functions, the metric image is realcompact as a separable metric space and thus any point of the closure projects to some x in that image. If another coordinate has a value different from its value at x, the sum of distance to x and absolute discrepancy from that proposed value is strictly positive everywhere but tends to zero there, impossible since its reciprocal is another coordinate.

This gives Dieudonné completeness. The construction depends on an uncountable Q-set, which I cannot guarantee in ZFC. I lack a general nonexistence proof in its absence.

Related arguments include [D080](game.md#d080).

### D086

**Partial result or failed approach.**

**Required**  [k-Menger](../../../content/properties/k-menger.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Homogeneous](../../../content/properties/homogeneous.md)

The compression forces Hausdorffness and makes every compact subset metrizable. An injective convergent sequence would have a subsequence alternating between disjoint cozero sets pulled back from unions of metric annuli. The zero-set separation forbids this, so compact sets are finite and k-Menger becomes ω-Menger. A finite compressed space is discrete and homogeneous, hence the task requires an uncountable example. The compact zero-set F-spaces I know have infinite compact subsets. I cannot produce an uncountable compressed one satisfying the selection principle, or deduce countability from it.

### D095

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md)

In the additional case of a P-space the conditions are impossible. A homogeneous example would be crowded, since a discrete space has every subset Gδ. Regular T₁ P-spaces have a clopen base by countably many nested shrinks. Use the winning strategy on a binary tree, with disjoint marked moves inside each previous reply and clopen shrinks of the replies.

Every branch has nonempty intersection by winning. The branch intersections are clopen by the P property, and their union is clopen as the countable intersection of the finite level unions. They and the open complement give an uncountable disjoint open partition, contradicting weak Lindelöfness. I cannot show that closedness of countable sets supplies the required openness of the intersections under the remaining assumptions.

### E050

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Pseudometrizable](../../../content/properties/pseudometrizable.md)

The diagonal condition with R the complement of a distinguishable ordered pair implies such points can be separated via the two relevant sections of a square root of R. Thus identifying indistinguishable points gives a Hausdorff quotient, and a metric there would pull back to a pseudometric. Uncountable powers of the circle give the homogeneity, path and compactness properties but contain an uncountable discrete subspace of single-coordinate variations. I do not know a nonmetrizable replacement still hereditarily separable with the required symmetry.

### E091

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Ordinal space](../../../content/properties/ordinal-space.md)

Monotone normality gives a normal Hausdorff space, and the zero-set F condition precludes injective convergent sequences by separating alternating subsequences with disjoint cozero unions. The countable free-ultrafilter extension of a discrete sequence has this feature but is not countable dense homogeneous: the isolated points alone and the whole space are two countable dense sets. More generally every countable countable-dense-homogeneous T1 space is discrete, hence an ordinal here. I did not settle the uncountable weakly Lindelöf case.

### E092

**Partial result or failed approach.** See the [longer treatment](../studies/anticompact-d.md).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

**Earlier argument**

Failure of countable dense homogeneity forces separability. Perfect normality forces indistinguishability of any two points comparable in the specialization order, since closed sets are intersections of opens. A nonsingleton indistinguishability class is then closed and would violate D by assigning its complement to all outside points, since a closed discrete set cannot meet that class.

Hence T₁ is necessary. The countable one-point ultrafilter space is perfectly normal, D, anticompact and has two inequivalent dense sets but fails the size restriction. Adding uncountably many isolated points destroys separability. An uncountable almost disjoint family with ultrafilter limits gives a closed discrete remainder whose arbitrary partitions would have to admit open separation. I cannot establish that normality.

### O102

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Second category](../../../content/properties/second-category.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

Failure of countable dense homogeneity requires separability, so the space is ccc and basic disconnectedness plus complete regularity makes it extremally disconnected by taking dense countable cozero unions inside opens. Dense choices of one remote lift over each point of a Cantor set can keep the Baire property but make large nowhere dense projections closed discrete, contradicting collectionwise normality in a separable space. Countable versions are meagre when crowded. I have no construction satisfying the hereditary separation and category conditions at once.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
