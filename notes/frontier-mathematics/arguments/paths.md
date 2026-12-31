# Connectedness, paths and dispersion

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Check whether the hypotheses concern connected sets, compact connected sets or path images. A countable dispersion set is especially useful on open components.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O001

**Example.** [Lean term for this direction](../terms/o001.md#o001).

**Required**  [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Punctiform](../../../content/properties/punctiform.md) · [Second category](../../../content/properties/second-category.md) · [Strongly connected](../../../content/properties/strongly-connected.md) · [$W$-space](../../../content/properties/w-space.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md)

Let G be the Cantor group of 2-adic integers, with 1 generating a dense subgroup. Keep G open and add points p_x for x in G with basic neighbourhoods {p_x} together with U minus {x,x+1}, for U an open neighbourhood of this pair in G. Call the resulting T1 first countable space K. Translations act transitively on G and on the set P of added points.

Continuous real functions take equal values at x,p_x,x+1 by inseparability, hence are constant by density of the integer orbit. A compact set meets closed discrete P in finitely many points. On G together with these finitely many points map continuously to the quotient of G collapsing the finitely many corresponding pairs, sending each added point to its collapsed pair. This quotient is totally disconnected, since distinct classes can be separated by clopens respecting finitely many identifications using the clopen base of G. Fibres are finite T1. Thus compact connected subsets of K are trivial.

For an uncountable index set I take the subspace X of K^I consisting of tuples different from 0 on at most countably many coordinates, with countably infinitely many coordinates in P. It is homogeneous by permutations matching the P-coordinates and coordinatewise translations, nontrivial on at most countably many coordinates.

Each finite-coordinate variation stays in X, hence real functions are constant on such variations by the property of K. These variations are dense, so all continuous real functions are constant. Projections prove punctiformity. Two tuples differing just by an inseparable pair x,p_x have disjoint closed singletons without disjoint neighbourhoods, disproving pseudonormality.

For the W-game about a fixed tuple enumerate its support and enumerate each response's support when it appears. At turn n restrict the first n entries of the first n lists to the nth members of decreasing local bases at the fixed tuple. Every coordinate ever differing from the background is eventually controlled, giving convergence.

Finally for any countably many dense open sets in X, successively choose nonempty basic cylinders meeting X and lying on X in the next open set and the previous cylinder. On every coordinate used so far shrink the constraint to a nonempty clopen subset of G, possible by density of G in K. At the limit the countably many constrained coordinates can be filled by compactness of G and nestedness. Put added points on countably infinitely many fresh coordinates and zero elsewhere. This tuple belongs to X and all the dense opens, proving second category.

**Informal check**

The added points are closed discrete and each is inseparable from the two stated points, which forces real-valued constancy along a dense orbit. Compacta involve only finitely many added points, so saturated clopens separate distinct classes of the finite identifications and the finite T1 fibres contain no nondegenerate connected sets.

These checks pass to the tuple space by varying one coordinate or projecting, respectively. The countable supports permit transitivity, hence open orbits, and the proposed game strategy eventually controls each coordinate along every play. Changing one coordinate preserves membership and witnesses the failure of pseudonormality. The successive compact clopen constraints leave enough coordinates for infinitely many added entries, giving the required nonempty intersection. This uses a bespoke product construction.

### O003

**Example.** [Lean term for this direction](../terms/o001.md#o003).

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Connected](../../../content/properties/connected.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md)

Take the compact split interval K with the two endpoints unsplit and each interior t replaced by the adjacent pair t−, t+ in the order topology. Add one point p_t per pair. Keep K open, giving p_t the neighbourhood base {p_t} ∪ (U minus the pair), where U is a clopen interval neighbourhood of the pair in K.

Such intervals form a base about the pair by cutting at other split pairs. These basic neighbourhoods are homeomorphic to U with the pair collapsed, hence compact. K itself has a clopen base. The space is T1. Any continuous map to the discrete two-point space takes the same value at p_t and both endpoints of its pair, since p_t is inseparable from each endpoint.

Its restriction to K therefore descends under the compact quotient K → [0,1], so is constant, proving connectedness. Every compact subset meets the closed discrete added set in finitely many points. On K plus just those points there is a continuous map to K with the corresponding finitely many pairs collapsed, sending p_t to its pair.

This quotient is totally disconnected since cuts at the remaining split pairs separate any two different quotient points. The fibres are finite T1, so any connected subset of the compact set is a singleton or empty. Finally a locally finite family restricts on compact K to only finitely many nonempty members. A σ-locally finite network would restrict to a countable network on K, impossible since for each t a network member containing t+ in the open final segment beginning at t+ must be different from the ones for every other t.

**Informal check**

In each neighbourhood of an added point, replacing the pair by that point gives the indicated compact quotient because the clopen intervals are cofinal around the pair. The compact split interval itself has a compact open basis. Inseparability and the quotient to the ordinary interval preclude a separation.

Compacta see only finitely many new points, so the unused cuts separate distinct quotient points and connected subsets lie in finite T1 fibres. Local finiteness on the compact interval yields finitely many nonempty traces per level. The final-segment argument requires uncountably many distinct traces. The modification and its compact-subset analysis are nonroutine.

### O017

**Example.** [Lean term for this direction](../terms/o016.md#o017).

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Punctiform](../../../content/properties/punctiform.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Take countably infinitely many copies of Cantor space. In addition to the empty set, opens have open traces on all copies and dense open traces on all but finitely many. This defines a topology, is hyperconnected by intersecting in a common good copy, and induces the original topology on each copy. The cardinality is continuum and the copies themselves witness sigma-relative compactness.

A compact set hits only finitely many copies, since otherwise a transversal from infinitely many copies would be an infinite closed discrete subset of it, every subset of that transversal having open complement. On any finite set of copies the topology is just the disjoint sum, hence totally disconnected.

**Informal check**

A cofinite collection of dense open traces is preserved by finite intersections and by supersets among the tracewise open sets. Thus nonempty opens meet. The cardinality is correct and each copy has its usual compact topology, sufficient for the cover condition. A transversal of distinct copies remains closed upon passing to any subset because each deleted singleton is nowhere dense in its copy.

Such an infinite discrete closed subspace rules out compactness. A finite union of copies is a sum of totally disconnected spaces, so compact connected sets are trivial. The trace topology and transversal argument are a special construction.

### O025

**Example.** [Lean term for this direction](../terms/o016.md#o025).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality equal to $2^{\mathfrak c}$](../../../content/properties/cardinality-2-to-c.md) · [Connected](../../../content/properties/connected.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Let D=I times the integers with |I|=2^continuum and let f shift by one along each integer line. Call a subset small if it is countable and on each line the sum of 1/(1+|n|) over its indices is finite. The ideal is shift-invariant and every infinite subset of D has an infinite small subset, by taking one point per line or a sparse subsequence on a single line.

Topologize Y=D plus p with D isolated and p having complements of small sets as neighbourhoods. Extend f by fixing p. Form a space with vertices v_y and edges e_y for y in Y. An open set has open vertex and edge index sets in Y and with v_y must contain e_y and e_(f inverse y). This defines a topology of the desired cardinality.

In any clopen set membership is equal at both endpoints and their edge. Thus it is constant on each integer line and agrees there with the value at p, since no whole line is small. The space is connected. Vertices form a closed copy of the anticompact Y, so a compact subspace has finitely many vertices.

If it has infinitely many edges, choose infinitely many with small index set omitting the finitely many edges adjacent to those vertices. They are closed discrete in the subspace, since a vertex neighbourhood can avoid those small indices and their shifts unless it is incident, and the edge p can also avoid them.

This proves anticompactness. For strong paracompactness fix a cover member U at v_p. Except for a small set A of ordinary vertex indices the whole three-point open star of each vertex lies in U, and e_p is in U. Write N_k for integer-line distance at most k. Enlarge A to a small B so N_k(D minus B) meets A only finitely for every k.

Indeed enumerate the affected lines. At step k positive choose a finite F_k in A making the weight of N_k(A minus F_k) less than 2^(-k) on each of the first k lines, possible by summability and shift invariance with bounded weight ratio. Adjoin all these enlargements to A to form B. On each line only finitely many initial terms are uncontrolled, giving smallness, and the distance assertion follows.

Group vertices by their finite integer distance from D minus B, finite since no line is small. At each distance take the union of all stars at indices outside A in that layer as one open member refining U, and use separate stars for the finitely many indices in A there, refining a cover member at each vertex. In the distance-zero member include v_p and e_p, giving an open set since B is small. These members cover everything, and can meet only in equal or adjacent layers since stars intersect only at neighbouring indices. Each layer has finitely many members, as required.

**Informal check**

For the stated ideal, shifts change the weight by bounded factors, and sparse sequences show that every infinite set contains an infinite small subset. The two indexed copies have the prescribed size. Clopen membership propagates along every line and the p-neighbourhood excludes no whole line, forcing constancy.

The closed vertex copy is anticompact by small subsets. After finitely many incident edges are excluded, small sets of ordinary edges are closed discrete relative to the compact candidate, since the bad vertex indices are covered by the small set and its shift. The enlargements of A have summable tails line by line. For distance at most k from the complement of B only F_k can remain in A. Thus every layer uses finitely many sets, and the distance-zero set is open at both exceptional points. Only neighbouring layers can meet, as required for star finiteness. This is a substantial construction.

### O037

**Example.** [Lean term for this direction](../terms/o034.md#o037). **The argument below has a gap.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Has a countable $k$-network](../../../content/properties/countable-k-network.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md) · [Metacompact](../../../content/properties/metacompact.md)

**How the checked proof avoids the gap.** Start with the one-point extension of complete Erdős space and its dispersion point $o$. Add copies of points on a sequence with dense tails, omitting $o$. Project back to the original space. A connected subset missing the lift of $o$ has connected image in the totally disconnected punctured space, so it lies in one fibre. Each open chart is a section of the projection, making the fibres discrete. This argument needs no clopen separation in a punctured layer.

**Earlier argument**

Use the ordinary metric cone over Cantor space C, with common vertex at height zero and heights through one. Partition a countable dense subset of C into disjoint dense sets E and D_n for n at least two. Take the vertex and over E only positive rational heights, over C minus E only positive irrational heights.

Layer one consists of the vertex and the fibres outside the D_n. Layer n consists of the fibres over D_n. Refine the subspace topology by making each finite initial union of layers open. This remains second countable Hausdorff. Layer one is dense and connected. Indeed in a separation of it the vertex side contains a uniform initial strip by the cone topology.

The other side, if nonempty, contains the trace of a rectangle over a nonempty clopen W in C at positive heights. Over every retained coordinate in W the ordinary closures of the two sides meet along its vertical interval between the strips, by density of the retained heights and connectedness of the interval.

This common point cannot be a retained height, so for every coordinate outside E and the D_n it has rational height. At each rational height the set of such common coordinates is closed in W and misses E by separation, hence nowhere dense. The countably many heights and omitted countable set contradict Baire.

Deleting the vertex leaves a totally disconnected space by projection to C and total disconnectedness of individual fibres. Now adjoin one more point p. In an open cone patch away from the vertex choose disjoint small metric open patches B_n converging in location and diameter to a missing point of the cone subspace.

Use at p the base consisting of p with the union of the B_n traces indexed by a member of a free ultrafilter on the integers. This remains Hausdorff and layer one remains dense, hence the space is connected. Off the vertex a connected subset containing p cannot meet the old space: about any old point choose a clopen neighbourhood in the punctured old space missing all but finitely many patches.

Thus deleting the vertex still leaves a totally disconnected space, giving biconnectedness. The natural continuous injection to the metric cone sends p to the missing point. No sequence of old points converges to p, since it would eventually be in the patches, with indices tending to infinity, and a subsequence of distinct indices can be split into two infinite parts one of which the ultrafilter excludes.

On any compact subset the cone map is a homeomorphism to its image, so p is isolated in any compact containing it. The countable old base with the singleton p is therefore a k-network. The old part is not closed but has closed preimage under every compact Hausdorff test by isolation of p in the image.

Finally cover by finite initial unions and a neighbourhood of p inside the patch with p. In a separate open rectangular patch away from the vertex a point-finite refinement is impossible. For each m the refining opens assigned to initial unions of index greater than m together contain in their ordinary open parts a dense open subset of the rectangle, since every layer above m is dense there.

Here take the union of the ordinary rectangles underlying all basic neighbourhoods contained in these members. Their layer-one traces belong to the members. Layer one contains a comeager set of the rectangle, so Baire gives a layer-one point in such members for unbounded indices, violating point-finiteness.

**Gap in the argument**

The first-layer Baire argument, countable old base, Hausdorff cone injection, isolation of the added point on compact tests, and unbounded-layer Baire obstruction to point-finiteness work. The proposed clopen neighbourhood separating each old point from all but finitely many patches does not exist in general.

In the punctured old space a clopen partition cannot split a vertical fibre. Opposite colours would yield two rectangles over a common open set on layer one, and the same Baire argument as in the submission precludes this. At a point with the missing point's Cantor coordinate a clopen neighbourhood therefore contains whole fibres over nearby layer-one coordinates, meeting every sufficiently late patch.

Total disconnectedness alone does not give the asserted clopens. One could instead use the later cone injection and observe separately that adding one height keeps that fibre totally disconnected, but the submitted clopen step is false.

### O039

**Example.** [Lean term for this direction](../terms/o034.md#o039).

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [σ-compact](../../../content/properties/sigma-compact.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

Use disjoint copies of the unit interval indexed by the natural numbers and fix a free ultrafilter u on the indices. The nonempty opens are the sets open in the usual sum topology that contain whole copies for a set of indices in u. These rules define a hyperconnected topology. On a finite union of copies the original topology is induced by adjoining all remaining copies to each open, so the space is σ-compact and has size continuum.

A countably compact subspace can meet only finitely many copies. Otherwise pick infinitely many occupied indices forming a set B outside u, by splitting the infinite set into two infinite pieces. The union over B is closed with the original sum topology, so the intersection of the subspace with this union would be countably compact and covered by countably many disjoint occupied summands, impossible. On finitely many copies countably compact subsets are closed by metrizability, and the finite union is closed in the whole space. This proves strong KC.

**Informal check**

Intersecting two ultrafilter-large sets of full levels gives hyperconnectedness. Every small union of levels is closed with its sum topology because one can adjoin all other levels to extend opens. The compact interval levels supply σ-compactness and continuum cardinality. Infinitely many occupied levels would contain infinitely many on an ultrafilter-small set, producing a closed subspace with a countable level cover having no finite subcover. The remaining finite-level case is metric and closed in the whole space. This ultrafilter modification uses a specific small-set argument.

### O048

**Example.** [Lean term for this direction](../terms/o034.md#o048).

**Required**  [Injectively path connected](../../../content/properties/injectively-path-connected.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

**Excluded**  [Has closed retracts](../../../content/properties/closed-retracts.md) · [Weakly locally compact](../../../content/properties/weakly-locally-compact.md)

Take an infinite-dimensional real vector space V. Declare proper closed sets to be precisely those meeting each finite-dimensional linear subspace in a finite set. This is an ideal, invariant under affine automorphisms, so defines a T1 topology with a 2-transitive group of homeomorphisms. Straight segments between distinct points are injective continuous paths since every proper closed set cuts a segment in finitely many points.

For a fixed nonzero v the map fixing V minus {0} and sending 0 to v is continuous, since each proper closed preimage changes by at most one point. Its image is not closed. Each nonempty open set contains a countably infinite linearly independent set, choosing successively on a line outside the previous span and avoiding finitely many forbidden points. Such a set and all its subsets are closed, so it is closed discrete and cannot lie in a compact subset. Thus no point has a compact neighbourhood.

**Informal check**

The ideal is preserved by affine automorphisms since any finite-dimensional affine image lies in a finite-dimensional linear span. This gives ordered pair transitivity. A line segment meets each proper closed set only finitely, giving path continuity, and changing a single value of the identity gives the stated retraction onto a proper nonclosed set. Choosing independent vectors inside every nonempty open produces an infinite subset all of whose subsets are closed, so no compact set contains that open. This uses a specially constructed topology and the independent-set argument.

### O055

**Example.** [Lean term for this direction](../terms/o052.md#o055).

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Regular](../../../content/properties/regular.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

Take a Cantor set C with a countable dense subset D and the cone on C at height zero. Keep the apex and, at heights 0 &lt; t &lt; 1, keep exactly (c,t) with t rational for c in D and t irrational for c outside D. Call this set X. Use the ordinary cone metric d, for example |t−s| + min(t,s)|c−b| with C ⊂ [0,1].

Refine the subspace topology as follows. At x start with an ordinary neighbourhood and omit finite unions of the following punctured closed sets. First, allow sequences of closed ambient metric balls with centres x_j different from x tending to x and radii strictly less than d_j/2 and at most M 2^(−j)d_j² for a fixed finite positive M, where d_j = d(x,x_j).

Second, at x=(c,t) away from the apex allow bands |s−t| ≤ M |b−c|² on points (b,s) different from x with s ≥ a, where M ≥ 0 is finite and 0 &lt; a &lt; t. The basic sets are ordinary open off the centre, and intersections give common refinements. Shrinking the starting neighbourhood and thickening each omission within the same class (increase M, increase radii within the bounds with the new M and decrease a) gives ordinary closure inside the starting basic set, proving regularity.

In every ball B(x,r) the total omitted length along any one vertical line is o(r) uniformly in the label as r decreases to zero, since any contributing ball has d_j ≤ 2r and the band has thickness O(r²) near x. A converging injective sequence would converge ordinarily and can be excluded by the ball rule, giving sequential discreteness by T1.

Countable tightness follows because a countable ordinarily dense subset of any A witnesses its closure at every outside point, since punctured basic neighbourhoods are ordinarily open. Here is the connectedness argument. In a putative separation let U contain the apex and let V be the other side. Take the unions O_U,O_V in the ambient cone of the punctured ordinary open parts of the chosen basic neighbourhoods on each side.

These are disjoint by ordinary density of X. At any point of X on a given side, on a vertical interval of length r immediately above or below its height the ordinary open part of that side occupies length r−o(r), uniformly for labels b sufficiently close to its label (for instance |b−c| &lt; r). At the apex the corresponding one-sided assertion is uniform for all labels.

This follows from the omission estimate inside B(x,2r). Find a nonempty open patch of labels and a positive height band there in O_V; the estimate at the apex and openness give, after shrinking that patch, a lower positive band in O_U. Choose heights a &lt; b inside these respective lower and upper bands.

For each label q in the patch minimize the continuous function of s on [a,b] obtained by integrating 1_{O_V}(q,u) − 1/2 from a to s. Its minimum is interior by the two bands. A minimizing height cannot be a point of X on that line, since on the U side a short interval to the right decreases the integral and on the V side one to the left gives a smaller value.

For every label outside D a minimum therefore occurs at a rational height. By Baire category one fixed rational height is minimizing on a somewhere dense set of labels. Choose a label of D in the interior of its closure. At that rational height the point belongs to X, and the same strict integral comparison now holds for all sufficiently close labels by the uniform estimate, a contradiction.

Thus X is connected. Removing the apex leaves a totally disconnected space by projection to C and the totally disconnected height fibres, so it is biconnected. Finally every nonempty open set contains an ordinary open piece by the estimate, so X is separable. The uncountable horizontal slice at an irrational height is closed discrete by the band rule. A separable paracompact Hausdorff space is Lindelöf and cannot have such a slice. This proves the required failure.

**Informal check**

The holes are closed away from their centre, and widening them while shrinking the starting ball keeps the smaller closure inside the given neighbourhood. The ball exclusions are summable with length O(r²) per vertical line, and away from the apex the metric bounds the label displacement by a constant times r, giving the same band bound.

Thus the punctured parts supply disjoint ordinary open regions in a separation, with the uniform density used in the integral comparisons. The minima lie strictly between bands and avoid retained heights. Baire category then forces a single rational minimum on a somewhere dense set, contradicted uniformly at a nearby retained rational point.

Removing the apex leaves totally disconnected fibres over the Cantor set, giving biconnectedness. Countable tightness follows from punctured openness, and the sequence omissions forbid nontrivial limits. Ordinary open pieces ensure separability, while a closed discrete irrational slice precludes Hausdorff paracompactness. The refinement and connectedness proof are substantial.

### O057

**Example.** [Lean term for this direction](../terms/o052.md#o057).

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Rothberger](../../../content/properties/rothberger.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Markov k-Menger](../../../content/properties/markov-k-menger.md)

Let D be a countably infinite set with a free ultrafilter u and let Y be the one-point Lindelöfification of an uncountable discrete I, whose extra point ∞ has cocountable neighbourhoods. On D ⊔ Y the nonempty opens are unions of a member of u with an arbitrary open of Y. This is hyperconnected. Deleting D leaves totally disconnected Y (each i is clopen in Y).

From the first cover choose a set containing ∞ and then cover the countably many remaining points one per inning. D is sequentially discrete since no injective sequence can eventually lie in every member of u, by splitting its range, and finite exceptional points can be omitted. The same holds in Y by omitting countable subsets of I at ∞.

A sequence converging to a point of D is eventually in D, and no infinite subsequence in D can converge to a point of Y, by the same ultrafilter argument. For any infinite countable A ⊂ I, A is closed discrete in the whole space. The sets X minus (A minus F), for F finite in A, form a k-cover because compact sets meet A finitely.

At any fixed turn of a proposed Markov strategy, only finitely many points of I can be covered by its response for every possible cover. Otherwise take A among those points and use this k-cover. Choose i in I outside the countable union of the finite forced sets. At every turn choose a cover whose response misses i, defeating the strategy even on the singleton {i}.

**Informal check**

The shared ultrafilter parts guarantee intersections. The remaining subspace after the countable deletion is totally disconnected, and a first choice covering the exceptional point leaves a countable remainder. An infinite subsequence in the ultrafilter part can be split if injective or a repeated unwanted point can be omitted, while the Lindelöfification excludes unwanted countable sets at its tip.

The countable sets of isolated labels are closed discrete even in the full space. The associated proper k-covers show that a fixed turn can force only finitely many labels, and the Markov restriction permits the stated diagonal defeat. This combines a special topology with a game argument.

### O073

**Example.** [Lean term for this direction](../terms/o068.md#o073).

**Required**  [Connected](../../../content/properties/connected.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Perfectly normal T₁](../../../content/properties/perfectly-normal-t1.md)

**Excluded**  [Pytkeev property](../../../content/properties/pytkeev.md)

On the real line use at x neighbourhoods consisting of a right half interval [x,x+ε) together with small ordinary open intervals around x−1/n for n in a member of a fixed free ultrafilter on the positive integers. Radii may vary independently and can be taken below 1/(3n). These form a base since off x all included points have ordinary open neighbourhoods, and intersections can use the ultrafilter intersection.

Translations act transitively. The topology refines the usual topology and is coarser than the lower limit topology. Basic sets shrink with ordinary closure inside the given set by narrowing the intervals and shortening the right side, since left intervals can only accumulate additionally at x. Thus the topology is regular T1.

It is Lindelöf and all opens are Fσ, since each lower-limit open set differs from its ordinary interior by at most countably many points (the exceptional points have disjoint right intervals of interior points). For Lindelöfness take the union of ordinary interiors of a cover, cover that by countably many, and the remaining points have disjoint right intervals and are countable.

Hence it is normal and perfectly normal. A clopen partition is impossible. Starting from x and looking right toward a point of opposite membership, the infimum of points of opposite membership must have that opposite membership because of right intervals. But every neighbourhood there meets the interval immediately to its left, a contradiction.

Removing the rationals gives a totally disconnected space by the usual topology. At zero the set of negative reciprocals accumulates, and neighbourhoods can have trace on it any ultrafilter member by choosing sufficiently narrow intervals. Any countable list of infinite subsets of the indices can be split simultaneously into two colours each meeting each subset infinitely often, by successive fresh choices. The colour class belonging to the ultrafilter contains none of the listed subsets, refuting Pytkeev.

**Informal check**

Narrowing the intervals controls ordinary closure since their only extra accumulation as the indices grow is at the centre. The right intervals give the countable exceptional sets in both the Fσ and Lindelöf arguments. Regular T1 and Lindelöf therefore give perfect normality. A first change of clopen membership to the right conflicts with the mandatory left tails, giving connectedness.

Translations make the only orbit open, and removing rationals works by the finer topology. On the negative reciprocals every ultrafilter member occurs as a trace, while the two-colour construction splits every proposed infinite set. This disproves Pytkeev and uses a specific ultrafilter refinement.

### O078

**Impossibility.** [Lean term for this direction](../terms/o068.md#o078).

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally connected](../../../content/properties/locally-connected.md)

**Excluded**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md)

A countable space with the homogeneity condition must be discrete: the whole space is a countable dense set, so no proper dense subset is possible. Hence consider an uncountable X. There is no dense singleton by comparing it with a two-point dense superset. For every proper closed connected subset F with at least two points, all points outside F are isolated.

Indeed the components of its open complement are open by local connectedness, and each component has closure meeting F, since it is relatively closed in the complement and cannot be clopen in X. If one component has at least two points it and the union of F with the other components give a forbidden partition, since the latter union is connected by the closure contacts.

If there is an isolated point z, its closure cannot be a singleton by connectedness. The closure is connected and proper, thus contains all nonisolated points. In particular every nonisolated point lies in the closure of every isolated point. If there is only one nonisolated point then its only neighbourhood is X, giving a compact open basis.

If there is only one isolated point then it is dense. Otherwise divide each of the two types into two nonempty parts and pair the parts. Each mixed part is connected because every pair consisting of the two types is connected. This contradicts biconnectedness. Thus there are no isolated points. Every nonempty open set is dense, since otherwise a nonempty connected open subset of it would have proper nontrivial connected closure, which we excluded.

No countable open set can be nonempty. For such a set U is countable dense, so U together with any one point is open by countable dense homogeneity. This makes the closed complement discrete, hence finite by countable compactness, impossible. Let κ be the minimum size of a nonempty open set, witnessed by V.

Enumerate its κ points. At each step choose two new disjoint countable subsets of V with the current point in both closures. This is possible by countable tightness, since fewer than κ points were used earlier and even after the first choice every neighbourhood within V still has κ points. Take the unions of the first and second choices separately to obtain disjoint dense subsets of V, hence of X.

Extend to a partition into two dense sets. Each dense set in a space where all nonempty opens intersect is connected, since the intersection of two nonempty ambient opens is open and meets the dense set. Both parts have at least two points, a contradiction.

**Informal check**

The homogeneity comparisons preclude a countable nondiscrete case and a dense singleton. Components of a proper connected closed set's complement are open and must meet that set in closure, so any nonsingleton component gives the forbidden partition. Applying this to closures of isolated points gives the stated cases, with compact open bases or a contradiction.

Without isolated points local connectedness now forces every nonempty open dense. A countable such open would have closed discrete complement, finite by countable compactness. At a stage below the least open cardinal fewer than that cardinal many points have been used even if it is singular. Tightness supplies the two disjoint choices. The resulting dense parts are connected since ambient nonempty opens intersect in nonempty opens. This splitting argument is non-immediate.

### O087

**Example.** [Lean term for this direction](../terms/o080.md#o087).

**Required**  [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [$LC^1$](../../../content/properties/lc-one.md)

Use the Hawaiian earring as an open subspace, a union of circles of radii 1/n tangent at their common origin. Take a countable dense subset away from the origin. For each distinct pair of its points add a point with basic neighbourhoods made of itself and two short one-sided open arcs, one ending at each member of the pair, omitting the endpoints.

This is a line chart about each added point. The earring is metrizable and locally injectively path connected, including at the origin where small balls have traces made of whole circles and arcs joined at the origin. Real continuous functions must agree on each pair and its added point by inseparability, hence everywhere. With the earring itself as the open neighbourhood of the origin, any smaller neighbourhood contains a whole circle. Its loop is essential in the earring by the retraction collapsing all other circles, contradicting LC-one.

**Informal check**

A short one-sided pair of arcs joined by its added point is an open interval chart. The old earring stays open, metrizable and locally injectively path connected, including small ball traces at the origin. Inseparability identifies the real function values on the dense set and at every added point. In the open earring each neighbourhood of the origin contains an entire small circle, whose retraction shows that its loop cannot contract in that open set. This requires the earring plus a special inseparability construction.

### O088

**Example.** [Lean term for this direction](../terms/o080.md#o088).

**Required**  [ω-bounded](../../../content/properties/omega-bounded.md) · [Punctiform](../../../content/properties/punctiform.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Semiregular](../../../content/properties/semiregular.md)

On ω₁ fix a uniform ultrafilter u on the set of successor ordinals, extending the cocountable filter. Declare the nonempty opens to be order-open sets whose successor traces belong to u. This is hyperconnected, hence every real function continuous on it is constant. Every proper nonempty open has closure the whole space, so the topology fails semiregularity (there are proper open final segments).

Each bounded closed initial interval is closed and induces its order topology, by adjoining the complementary tail when extending relatively open sets. Thus closures of countable sets are compact, being closed subsets of such intervals. No unbounded A is compact. Choose an unbounded subset B of A whose successor trace is outside u, using unboundedly many limit ordinals if available, and otherwise splitting uncountably many successors in A into two uncountable sets.

The order closure F of B still has that trace since successors are isolated in the order topology. The sets (ω₁ minus F) ∪ [0,α), for α &lt; ω₁, form an open cover with no finite subcover of A. Hence every compact subset lies in a totally disconnected ordinal interval, proving punctiformity.

**Informal check**

Ultrafilter-large successor traces force intersections and hence real-valued constancy. All nonempty opens are dense, so proper nonempty final segments rule out a regular open base. Bounded closed initial intervals retain the order topology, making countable closures compact. An unbounded set has an unbounded subset with small successor trace, whose order closure adds no successors. The displayed cover then witnesses noncompactness, so compacta lie in totally disconnected bounded intervals. The ultrafilter modification needs a separate unbounded-set argument.

### O089

**Example.** [Lean term for this direction](../terms/o080.md#o089).

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Locally countable](../../../content/properties/locally-countable.md) · [Punctiform](../../../content/properties/punctiform.md)

Take X=[0,1] as a set and fix a countable ordinarily dense D. For every countable B with uncountable ordinary closure assign a distinct point p_B outside B and D. This is possible by recursion over at most continuum many B. Give x a countable set S_x obtained by starting with x and D and repeatedly adding B whenever p_B has appeared, taking the union after omega steps.

Then y in S_x implies S_y is contained in S_x. Use as basic opens S_x minus C, where the ordinary closure of C is countable. This is a base by the nesting observation and the finite-union property of the exceptions. The space is locally countable and hyperconnected since any two basic opens meet D, hence extremally disconnected.

Every uncountable A contains a countable B dense in it for the ordinary topology, so p_B is an accumulation point of A by construction. Every infinite subset contains an infinite ordinarily convergent subsequence of distinct points, all of whose subsets are closed in the new topology by the exception rule. This gives an infinite closed discrete subspace in any proposed infinite compact set. Thus the space is even anticompact and is T1, which implies punctiformity.

**Informal check**

There are at most continuum many countable subsets, so at each stage fewer than continuum many previous points and a countable set are forbidden. The countable hull operation is transitive, and allowable exceptions are an ideal. Any two basic opens share a point of D since the two exceptions together cannot contain D.

This gives extremal disconnectedness and each point has a countable neighbourhood. At p_B the basic neighbourhoods must meet B, whose ordinary closure is uncountable. This gives countable extent by ordinary separability of uncountable subsets. A convergent subsequence in the ordinary compact interval has range with countable closure, so all its subsets are closed in the new topology. Consequently compact subsets are finite and T1 makes them discrete, proving punctiformity at the stipulated cardinality. The recursion and topology are specialized.

### O114

**Example.** [Lean term for this direction](../terms/o110.md#o114).

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Connected](../../../content/properties/connected.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Rothberger](../../../content/properties/rothberger.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

Let D be a countable crowded Hausdorff extremally disconnected space of countable pi-weight, for instance a countable dense subspace of the Stone space of the complete atomless regular open algebra of Cantor space. The cylinders are order dense, giving the countable pi-base, and joins give open closures of open unions.

Extremal disconnectedness passes to dense subspaces by lifting disjoint opens. In D no injective sequence converges, since alternating disjoint clopen shells around a supposed limit would have intersecting closures. Adjoin a set Y of size continuum. Keep all opens of D and let opens meeting Y have a dense open trace on D and a cocountable trace on Y.

These sets define a topology with the same pi-base. It is connected, since in a separation one part would miss Y and hence meet the dense trace of the other. It is Rothberger by choosing one cover member meeting Y and then covering the countable remainder individually. Sequences converging into D are eventually there.

At y in Y delete all other Y-terms of a proposed convergent sequence. An infinite injective subsequence in D has an infinite discrete subcollection (successively take disjoint open sets meeting its range in a Hausdorff space). Its closure has empty interior as D is crowded, so a dense open trace can avoid it. The topology is T1, ruling out all other non-eventual convergence.

**Informal check**

The Stone space and its countable dense trace have the required crowdedness, countable pi-base and extremal disconnectedness. Alternating disjoint clopen shells exclude injective convergence in D. The extension has continuum size and retains the pi-base since all nonempty opens meet D openly. In a separation both sides cannot meet Y by cocountability, and a side in D cannot miss the dense trace of the other.

Choosing a member meeting Y leaves countably many points, giving Rothberger. At a new point other Y-terms can be excluded together. An infinite injective D-subsequence has a discrete infinite subcollection, nowhere dense since D is crowded and T1. Its complement in D is an admissible dense trace. This and T1 exclude all failures of eventual equality. The Stone space and extension are specialized.

## Proposed constructions

### A020

**Proposed construction.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Limit point compact](../../../content/properties/limit-point-compact.md)

On R×N make the proper closed sets all subsets of finite unions of vertical fibres. Any two nonempty open sets meet and permutations of fibres and of their points act transitively. Each fibre is an infinite closed discrete set. A subspace meeting only finitely many fibres is countable, and in any other subspace one point from each of countably many distinct fibres is dense.

In a nonempty open set connect any two prescribed endpoints by assigning the interior parameters of [0,1] to points on distinct untouched fibres avoiding the endpoints' fibres. The inverse image of each proper closed set is finite, so this is a continuous path in the open set.

### A024

**Proposed construction.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Proximal](../../../content/properties/proximal.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Write P for the irrational numbers. Take the upper half-plane points H with both coordinates rational or both irrational and second coordinate positive, with the usual subspace topology there. Include the whole boundary line. At (x,0) use the neighborhoods with boundary part [x,x+ε) and interior part {(u,v) ∈ H : x+v/ε &lt; u &lt; x+ε}, for ε&gt;0.

These give a base since smaller triangles fit at each included boundary point. The ordinary coordinate maps are continuous and the space is regular Hausdorff. Indeed smaller triangles at the same x have closure in the larger ones by the strict change in slope, and the possible boundary closure is contained in [x,x+δ] for width δ.

Interior points can use balls away from the boundary. The interior is second countable and the boundary is the hereditarily Lindelöf Sorgenfrey line (the ordinary interiors of a family of half-open intervals have a countable subcover, and the remaining left endpoints form a countable right-separated set in the sense of disjoint intervals extending right). Their union is hereditarily Lindelöf, hence regular Lindelöf and normal, with every open a countable union of closed sets by regular shrinking. Thus it is perfectly normal.

Inside any open convex planar region above the boundary the trace on H is connected. The rational-coordinate points are connected together by segments of nonzero rational slope with rational intercept, using one rational intermediate point avoiding vertical and horizontal alignments. The whole segments are in H, and this connected union is dense in the trace.

This handles both small interior balls and the open triangles, whose boundary-line points in the basic neighborhood are in their closure. Hence the space is locally connected. Remove the rational-coordinate interior points and the rational boundary points. The remaining two coordinates lie respectively in P and P ∪ {0}, both totally disconnected in their usual topologies, so continuity and injectivity of the combined coordinates give total disconnectedness.

Now take a topological sum with an uncountable discrete space and an indiscrete two-point space. Perfect normality and local connectedness hold componentwise and one can add the two points to the dispersion set. The isolated singletons preclude a countable π-base. Assign each point its summand as neighborhood.

No closed discrete set meets the indiscrete two-point summand, so the D-property fails. Finally for any compatible uniformity and any entourage strategy choose boundary points x_n strictly increasing. After x_n is chosen, its current entourage ball contains a right half interval starting there. Choose a nondegenerate closed interval [x_n,b_n] inside that ball and inside the preceding interval, and take x_{n+1} strictly between its ends.

The supremum lies in all these intervals, so the ball intersection is nonempty. The sequence cannot converge since any limit would have to be the boundary point at the supremum by coordinate continuity and closedness, but its right neighborhoods omit all terms. This defeats every strategy.

### A059

**Proposed construction.**

**Required**  [Punctiform](../../../content/properties/punctiform.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md)

Let Y be the ordinals below ω₂ of cofinality at most ω, including zero and successors, with their ordinal subspace topology. On the same set take as nonempty opens the ordinary Y-open sets containing a final tail. These opens all intersect, so every continuous real function is constant. No countable family of nonempty opens is a local π-base at 0: choose a nonzero point of each member, then {0} united with a tail beyond all chosen points is a neighborhood containing none of the members.

Every sequence has a constant or strictly increasing subsequence, the latter converging already ordinarily to its supremum in Y. Each bounded initial portion Y∩[0,β] is closed and retains its ordinary zero-dimensional Hausdorff topology because one can append a disjoint open tail to any open. An unbounded subset K cannot be compact.

Take an increasing ω₁-sequence in K with supremum β&lt;ω₂. The closed part K∩[0,β] would be ordinarily compact and hence closed in the Hausdorff ordinal interval, yet omits β which has cofinality ω₁. Thus all compact subsets lie in zero-dimensional Hausdorff portions, proving punctiformity.

### A106

**Proposed construction.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Punctiform](../../../content/properties/punctiform.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Core-compact](../../../content/properties/core-compact.md)

Take a countably infinite D and an uncountable maximal almost disjoint family M on it (extend the branch sets of the binary tree). Map M onto ω1 by i. For B contained in D let J(B) be the set of indices of members of M meeting B infinitely. The B for which J(B) is bounded form a proper ideal containing finite sets.

Fix a free ultrafilter p disjoint from this ideal. Put X=D disjoint union ω1. Nonempty opens U have U ∩ D in p, have ordinal trace open in the order topology, and contain almost all of each M whose i(M) is in that trace. These rules are closed under unions and finite intersections. All nonempty opens meet, so all real continuous maps are constant.

An infinite sequence in the ordinal summand has a cluster point there, and any infinite subset of D meets some M infinitely, giving i(M) as a cluster point. This proves countable compactness including repetitions. For tightness the part in D is countable, and the ordinal summand has its usual first countable topology since D can always be included in full.

Use closure of a finite union. If K is compact then its ordinal trace is compact (D is open), hence bounded. Whenever M meets K ∩ D infinitely, that intersection with M has only i(M) as a possible accumulation point in X. Indeed M is p-small since J(M) is a singleton, and any other ordinal has an open interval avoiding i(M) to which D minus M can be added by almost disjointness.

Points of D can similarly avoid M except possibly themselves. Compactness forces i(M) into K. Thus J(K ∩ D) is bounded and K ∩ D is p-small. Each d in this trace is relatively isolated in K by adjoining d to D minus K, and closed since X is T1 by the open-set rules. A compact connected K therefore is a singleton if it meets D, or is totally disconnected as an ordinal subspace.

Finally no open V containing d and contained in D is way below D. Split the infinite V into two infinite parts and take a p-small one E. The opens D minus E enlarged by finite initial segments of E cover D without finitely covering V.

### B011

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Punctiform](../../../content/properties/punctiform.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md)

Let Y consist of the ordinals below ω₂ of cofinality at most ω, including 0 and successors, with its ordinal subspace topology. On the same set X take as closed sets the whole set and all bounded Y-closed sets. This is a topology. Each bounded part has its Y topology by cutting closed sets off at an upper bound in Y.

Nonempty opens always intersect, hence the space is extremally disconnected. Every sequence is bounded and has a constant or strictly increasing subsequence, with supremum in Y in the latter case, so X is sequentially compact. No unbounded K is compact. Choose an increasing sequence in K of length ω₁.

Its supremum δ has cofinality ω₁ and is below ω₂. The Y-closures of its nonempty final segments are bounded and closed in X and meet K with the finite intersection property, but their intersection is empty since δ is missing. Thus all compact subspaces are bounded, hence zero-dimensional Hausdorff, so punctiformity follows. The unbounded proper Y-closed set Y minus {0} is not closed in X but its preimage is closed under every map from a compact Hausdorff space, as each image is bounded. Compact generation fails.

### B012

**Proposed construction.**

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Connected](../../../content/properties/connected.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md)

**Excluded**  [Injectively path connected](../../../content/properties/injectively-path-connected.md)

Start with the Cantor space C, and choose a countable dense D. For every unordered pair a,b in D add a separate point p. At this p use the base consisting of p with tails of a sequence of disjoint nonempty compact clopen pieces of C converging alternately to a and b. For instance take differences of successive decreasing clopen bases at a and b starting disjoint, and interleave them.

Keep C open with its usual topology. These bases work since their traces on C are open. Each such basic set is compact Hausdorff, being the one-point compactification of the sum of the indicated compact pieces. The original clopen cylinders also remain compact open. Second countability gives hereditary separability.

A continuous map to the discrete pair must agree at a,b and p, by taking points in the even and odd pieces. Thus it is constant on D, on C by density, and at all new points, proving connectedness. Every point has an open totally disconnected chart, so any path is locally constant and hence constant. There are distinct points.

### B038

**Proposed construction.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [k-Menger](../../../content/properties/k-menger.md) · [Punctiform](../../../content/properties/punctiform.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Urysohn](../../../content/properties/urysohn.md)

On ω₁ call sets of order type below ω² small. These form an ideal. Indeed finite unions of sets of type at most ω still have type below ω², as infinitely many consecutive infinite blocks would force one constituent to meet two such blocks infinitely, impossible. At α use basic sets consisting of α and the strictly later tail with any small set removed.

These are a base by going to later tails. All nonempty opens are cocountable, so all real maps are constant and even Hausdorff separation fails. No countable set is dense since it is bounded, giving countable dense homogeneity vacuously. Accumulation at α from outside requires order type at least ω² above α and is witnessed by the first ω² such points.

Any infinite set contains a subset of order type ω, closed discrete because all its subsets are small and hence closed. Thus compact sets are finite, giving punctiformity. For any sequence of k-covers one can even choose single members to cover every finite set in the required sense. Split turns into infinitely many infinite rounds.

In the first round select arbitrarily, and in every later round use its turns to handle every finite subset of the countable union of complements selected in earlier rounds. For any finite F, the portion ever omitted by any selection is already among those complements at some finite round, so a later selection covers it and all of F.

### B042

**Proposed construction.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Connected](../../../content/properties/connected.md) · [Finite-dimensional](../../../content/properties/finite-dimensional.md) · [Punctiform](../../../content/properties/punctiform.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

Start with the Cantor space C and mark a point p and a countable dense set. At each finite step attach a fresh countably infinite sequence converging to both p and one designated point q distinct from p of the preceding stage. Take each new term isolated at that stage, and an open set of the old stage extends to an open set exactly when it includes all but finitely many new terms if it contains p or q (no requirement otherwise).

Arrange that all marked dense points other than p and every new term eventually serve as q, using a fair enumeration of these countably many tasks, for instance diagonalizing over stage and index. On the union take the final topology, testing openness at every finite stage. Earlier stages retain their topology since an open set can always be extended by adding every subsequent term.

The union is T₁ and has cardinal continuum. Every clopen set containing p contains every q by the double convergence, hence also C by density, so X is connected. Each stage is compact by induction using convergence at p. It is totally disconnected since any connected subset with at least two points misses all the latest isolated terms, which are also closed.

Every compact subset of the union lies in a stage, since otherwise it contains an infinite transversal of distinct increasing stages of first appearance, every subset of which is closed by the finite-stage test. This proves punctiformity. Taking a member containing stage n on turn n wins the k-Rothberger game.

For any finite open cover first assign each point of C one covering index via a subordinate finite clopen partition. At a new sequence assign to each sufficiently late term the union of the indices at p and q, all of which cover the term by convergence. Assign each exceptional early term just one index containing it. Each point has at most two indices since every two-index assignment contains the fixed index at p. For each index the assigned points form an open set by the stage test and the eventual assignments, giving a shrinking of order at most two.

### B063

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Regular](../../../content/properties/regular.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Locally connected](../../../content/properties/locally-connected.md)

Let K be the Stone space of the complete atomless Boolean algebra of regular opens of the Cantor set. It is compact zero-dimensional, has no isolated points, has a clopen base of size at most continuum, and is extremally disconnected since the join of the clopens inside an open set represents its closure.

Every injective sequence in K has 2^c cluster points. Indeed choose infinitely many terms in pairwise disjoint clopens by successively splitting clopens containing infinitely many terms. Distinct free ultrafilters on these selected terms have distinct limits because disjoint unions indexed by complementary sets have disjoint closures.

Here we use the standard cardinality 2^c of the free ultrafilters on ℕ. This also rules out convergent injective sequences. Every nonempty Gδ in K has size at least 2^c by choosing distinct points in successively smaller finite intersections of its defining clopen neighbourhoods of a chosen point and taking cluster points.

Use the open long ray L=ω₁×[0,1) in lexicographic order starting at zero, with last point Ω added for its compactification. Each countable sequence in L lies in a compact metrizable initial interval. Build a set Y in K×L with distinct K-coordinates, meeting each product of a nonempty countable intersection of clopens with any single height.

There are at most c requirements and always 2^c available coordinates. Close this selection under taking a cluster point for each injective sequence, repeating for ω₁ stages. At every stage there are at most c points and sequences. Pass to a subsequence with convergent heights and take a fresh K-coordinate among its 2^c cluster points together with the limiting height.

Thus the graph condition persists, and the union is countably compact since every sequence was included at some stage. Collapse K×{Ω} in the compact Hausdorff product K×(L∪{Ω}) to p and use X=Y∪{p} in this quotient. X is regular and countably compact. No injective sequence converges to p since its other heights are bounded, nor to a graph point by projection to K. Deleting p leaves a totally separated space by the injective projection.

To prove connectedness, restrict to any nondegenerate compact initial interval J in L. The graph trace Z on K×J is dense. Every clopen partition of Z extends to one of K×J. Indeed for either part H and each basic open interval I of a countable base of J, let C(H,I) be the closure in K of the projection of H over I.

This is clopen: H is relatively open in the dense Z, so the projection is dense in the projection of a corresponding ambient open over I, which is open and has the same closure. Membership of (k,t) in the ambient closure of H is equivalent to k belonging to C(H,I) for all I containing t. If the two closures met at (k,t), the countably many clopen requirements for both at that height would be realized by a graph point there, impossible.

Hence they partition the product. Since J is connected, each extended part is a clopen in K times J. For a clopen partition of X these clopens of K agree for all initial intervals by density on their overlaps. A nonempty part off p would therefore reach arbitrarily high levels by the graph requirements, contradicting a neighbourhood of p disjoint from it (each such neighbourhood contains all sufficiently high levels by compactness of K).

Thus X is connected. It is not locally connected since the nonempty open Y is totally disconnected and has no isolated points, by density in the product without isolated points.

### B069

**Proposed construction.**

**Required**  [Hyperconnected](../../../content/properties/hyperconnected.md) · [Markov k-Rothberger](../../../content/properties/markov-k-rothberger.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

Let K be the one-point compactification of an uncountable discrete space. On countably many levels K_n put the topology in which a nonempty open set has open trace on each level and cofinite trace on all but finitely many levels. This is a topology and any two nonempty opens meet. Each finite union of levels has its ordinary sum topology, so is compact and totally disconnected.

A set meeting infinitely many levels contains an infinite closed discrete transversal, since every subset of a transversal has open complement. Consequently each compact set is in finitely many levels, proving punctiformity. At turn n choose a cover member containing the first n+1 levels. This Markov rule wins. A countable network would restrict to one on the uncountable discrete subspace, impossible.

### B075

**Proposed construction.**

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Connected](../../../content/properties/connected.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md)

**Excluded**  [Unique path class](../../../content/properties/unique-path-class.md)

Take an open Cantor space C with a countable dense subset D. Add a point p for each pair of distinct points a,b in D. A basic neighbourhood at p consists of p and a tail of a sequence of pairwise disjoint nonempty clopen pieces of C converging alternately to a,b, obtained by alternating successive annuli of disjoint shrinking clopen bases.

These traces are open in C. Each basic neighbourhood is the one-point compactification of the sum of the indicated compact clopen pieces, hence compact Hausdorff and totally disconnected. Together with the ordinary cylinders these give a countable compact open base, so every subspace is separable. Every continuous function to the discrete two-point space agrees at a,b,p by the two subsequences converging both to p and respectively to a,b.

Thus it is constant by density on C and then everywhere, proving connectedness. All paths are locally constant in the totally disconnected charts, hence constant, so two distinct points have no path at all.

### B080

**Proposed construction.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [R₀](../../../content/properties/r0.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Locally metrizable](../../../content/properties/locally-metrizable.md)

Take the Hawaiian earring of circles of radii 1/n tangent at the origin and replace the origin by two indistinguishable points. Use exactly inverse images of open sets under the collapse. This is R0 and not locally metrizable at either copy. Every subspace has the same opens up to pullback as its image, hence is normal by metrizability of the image.

Compact metrizability downstairs gives a convergent subsequence upstairs by choosing any lift of the limit. Removing both copies and a countable dense subset on every circle leaves a disjoint sum of totally disconnected subspaces. Away from the origin there are interval charts. At the copies take inverse images of small balls centered at the origin.

Downstairs these consist of whole small circles and arcs through the origin, with arcs between any two distinct points. Lift such an arc choosing its origin copy as needed, which preserves continuity by the topology. To join the two copies traverse one whole small circle once with the two different copies as endpoints. This gives the required injective paths.

### B088

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Pointed contractions at every point](../../../content/properties/pointed-contractions.md) · [Symmetrizable](../../../content/properties/symmetrizable.md)

On omega_1 declare the proper closed sets to be the subsets of order type less than omega squared. This is an ideal since each such set is a finite union of sets of type at most omega, and finitely many such increasing sequences have only finitely many possible limit ordinals, giving order type less than omega squared.

Every uncountable subspace has order type omega_1, so the increasing bijection is a homeomorphism. Proper closed sets are countable, hence the space is hyperconnected. All finite permutations preserve the ideal, so the single orbit is open. In any uncountable subspace its first omega squared points are countable and dense, giving hereditary separability.

Each infinite set has a subset of type omega, which is closed discrete even in the whole space. Hence all compact sets are finite and T1 makes all paths constant, precluding contractions. It also precludes nontrivial convergent sequences. A symmetric distance generating this nondiscrete T1 topology would give such a sequence by taking points different from a nonisolated x at distances tending to zero, retaining a distinct subsequence.

### B104

**Proposed construction.**

**Required**  [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [$G_\delta$ points](../../../content/properties/gdelta-points.md)

Let Y consist of the ordinals below ω₂ of cofinality at most ω, with the subspace order topology inherited from ω₂. It is countably compact by monotone subsequence extraction, since a countable increasing sequence has its supremum in Y. Coarsen its topology by retaining as nonempty opens the complements of bounded relatively closed sets.

All nonempty opens contain tails, giving hyperconnectedness and ruling out Gδ points. Countable compactness persists, giving finite open refinements of countable covers. On each bounded initial segment Y∩[0,β] the topology is unchanged, since that segment is bounded and closed in Y. No compact set K is unbounded.

Otherwise choose a strictly increasing ω₁-sequence in K, with supremum β of cofinality ω₁ below ω₂. The closed part K∩[0,β] in the coarser topology has no greatest element since β is omitted and the sequence is cofinal. Hence in the unchanged order subspace topology it is noncompact by the initial-ray cover. Thus all compacta are bounded and totally disconnected, as required.

### C027

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md)

Partition I = [0,1] into ω₁ dense sets, for instance by grouping equivalence classes modulo rational differences, and let h(t) be the index of the part containing t. Use X = {(t,α) : h(t) ≤ α &lt; ω₁}. At (t,α) take the neighbourhoods obtained by restricting the first coordinate to an ordinary neighbourhood of t, the second to ordinals ≤ α, and deleting any finite set of other points.

These are a basis and give T₁. Each initial portion through α is open and has a countable network, by taking a countable base separately on each of its countably many horizontal levels, which have their ordinary metric subspace topology. For a sequence with no infinitely repeated point, take a subsequence whose first coordinates converge to t.

A level α bounding the levels of the sequence and h(t) is countable, and (t,α) is a cluster point since finite deletions cannot remove infinitely many terms. This proves countable compactness. Every compact subset has bounded levels, by the initial open cover, and hence its continuous projection to I misses a dense part.

If connected it must project to a singleton. Each fiber is totally disconnected since every nonempty subset has an isolated least level and the topology is T₁. Thus X is punctiform. Level zero is dense and has no isolated points. If X had a clopen separation, both sides would meet level zero in nonempty ordinary relatively open sets.

Their ordinary closures in I cover I and must intersect by connectedness. At a common point t both sets meet every interval in infinitely many level-zero points, so (t,h(t)) lies in both closures in X, impossible. Thus X is connected. There are no isolated points by density of the crowded zero level, and a connected T₁ space need not have all compact opens closed here. To rule out a compact open K directly, any nonempty one contains a piece of the zero level over some nonempty open interval J. Its projection is compact in I, hence contains J by density, contradicting the bounded-level observation.

### C046

**Proposed construction.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md)

Start with the compact metric binary tree T of finite binary words, with edges of length 2^{−n} leading to level n, and its completion by the Cantor set C of infinite branches. Split C into A,B with |A| = c such that for each n every Cantor subset of C^n with injective projections in all coordinates meets B^n.

Enumerate all these closed sets in c steps, each time putting a tuple's coordinates into B avoiding earlier A points (fewer than c tuples excluded), and reserving a fresh A point. Put leftovers in B. Refine the topology only at A. At a in A use the following neighbourhood basis. In the cone beyond the vertex at level n on its ray, take the ray tail excluding that vertex, ending at a, and include at every later vertex an initial relatively open portion of the outgoing side edge of relative length 1/m, using the same integer m ≥ 2 at all later vertices.

This is connected, is open at each included non-end, and has ordinary closure meeting the ends only at a. Increasing both n and m then gives closure inside the old neighbourhood. At B and at non-ends ordinary small balls work, since the refinement is finer than the ordinary topology. These balls remain connected because any two points are joined along the same tree arcs with unchanged continuity at the endpoints.

This proves regularity and local connectedness. Removing the vertices and a countable dense subset from each edge leaves a totally disconnected space since a removed interior point cuts the tree between any two remaining points. The closed end space X now has A isolated and ordinary neighbourhoods at B.

All X^n are Lindelöf by induction. Given an open cover, cover B^n by countably many ordinary open boxes refining it by second countability. The leftover ordinary closed F in C^n lies in countably many coordinate hyperplanes. Otherwise discard all portions in basic open sets which lie in a countable union of such hyperplanes.

In the nonempty closed remainder every nonempty relative open contains two points differing in every coordinate. Recursively split into shrinking clopen boxes separated in all coordinates to get a forbidden Cantor subset of F. The hyperplanes are copies of X^{n−1}. This proves the induction. The whole tree is the union of X with countably many compact edges, so its square is Lindelöf by the product theorem with a compact factor.

Finally a submetrizable Lindelöf Σ-space with a coarser second countable metric has a countable network. Intersect its countable outer family with metric basic sets. Given x in open U and a covering compact K containing x, some metric basic neighbourhood W of x has metric closure disjoint from the compact K minus U. An outer-family member containing K inside U union the complement of that metric closure, intersected with W, works. Here the original metric is coarser and the discrete A is uncountable, ruling this out.

### C049

**Proposed construction.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md)

Let M be the sum of continuum many Euclidean planes, Y the union of their subspaces R×(R minus Q). For each nonempty finite list of members of a fixed base of M of size continuum choose one center in each listed member outside Y, all centers for all lists distinct. This is possible by recursion since every member has continuum many candidates.

Adjoin to Y a point b for each list, with basic neighbourhoods consisting of b and the trace on Y of a union of open neighbourhoods of its centers. Y is open and dense. The space is first countable and Hausdorff since disjoint finite sets of centers can be separated in M, giving countable closed pseudocharacter.

Each nonempty open contains the trace of a basic open of M, so the point for any finite list of these lies in all the specified closures by density in M. The family of components of Y witnesses failure of almost hereditary Lindelöfness, since no point of a component in Y is in another component's closure.

In the strong Choquet game respond at a marked new point with a basic neighbourhood inside the move, which excludes all other new points. If the marks stay outside Y they must remain constant and give a point of the intersection. From the first mark in Y onward play inside Y, choosing open balls with closures inside the move and radii tending to zero in a compatible complete metric (Y is a sum of completely metrizable spaces). Nested closed balls then give the win.

### C112

**Proposed construction.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

Take a proper Q-linear subspace H of R containing a compact Cantor set C disjoint from 0. For instance take C=1+{Σ a_n 2^(-n²): a_n∈{0,1}, n≥1}; every fixed finite rational combination of C is null by covering the tails after m terms by at most 2^(km) intervals of length O(2^(-(m+1)²)) for k summands, so its rational span is proper.

Let E=Q^{(N)} have the product subspace topology. Take X to be (H×(E minus {0})) modulo simultaneous multiplication by nonzero rationals. The quotient map is open, so X is second countable and para-Lindelöf. Finite coordinate changes in E by invertible rational matrices act transitively on nonzero vectors, and shears (r,z)↦(r+az_j,z) with a∈H adjust r arbitrarily.

They descend to homeomorphisms, giving open orbits. Each nonempty open pulls back to contain a basic cylinder. For finitely many such cylinders choose a common coordinate bound m beyond all their restrictions. The class of (0,e_m) lies in every closure, since one can insert a large integer in coordinate m of a fixed cylinder representative and scale by its reciprocal to approach (0,e_m).

The countably many classes with r=0 form a dispersion set. Off them the continuous coordinates z_j/r separate classes, since a ratio between proportional nonzero rational vectors is rational. Each coordinate takes values in a proper subset of R missing all nonzero reciprocals of numbers outside H, a dense set of omissions since H is a proper dense subgroup with dense complement.

Thus the complement is totally disconnected. X is Hausdorff since distinct classes have nonproportional real coordinate vectors, separable by some finite-dimensional real projective projection on the open region where those finite coordinates are nonzero. The compact set of classes of (r,e_0) for r∈C is therefore a closed Cantor set.

Put a nonatomic probability on it. The opens of X meeting this set in measure less than 1/2 form an ω-cover by finite unions of small neighbourhoods. No infinite subfamily is a γ-cover, since along a countable sequence of distinct members the indicators on that Cantor set would converge pointwise to one, contradicting bounded convergence.

### D064

**Proposed construction.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Selectively sequentially pseudocompact](../../../content/properties/selectively-sequentially-pseudocompact.md)

Use partial sequences over ω. For each k≥1 include the point p_k undefined below k and constantly k thereafter. Include every total sequence which extends none of the p_k. Basic opens prescribe finitely many defined coordinates and their values. Every two distinct points disagree on a common defined coordinate, so the countably many finite prescriptions at a point have closures intersecting only in it.

Each nonempty basic open has p_k in its closure when k exceeds all prescribed indices, since any compatible finite prescriptions extend to a total sequence not eventually constant. This gives superconnectedness. In strong Choquet respond with a finite prescription at the mark refining the move and retaining all previous prescriptions.

At round n add, for every k≤n with k≥1 and p_k different from the mark, a common defined coordinate disagreeing with p_k. The accumulated prescriptions have a total extension t. If t extends no p_k it witnesses the win. If it extends p_k then from round k on every mark had to be p_k, which therefore belongs to all the nested moves. Finally let U_n prescribe value n on the first n+1 coordinates. No selection has a convergent subsequence, since every candidate limit has a defined coordinate and its fixed value is eventually violated.

### D101

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Hyperconnected](../../../content/properties/hyperconnected.md)

Start with the countable rational half-plane Y of pairs (a,b) with rational coordinates and b≥0. Basic neighbourhoods consist of the point and the points on the rational horizontal axis within ε of either a−√2 b or a+√2 b. These form a countable base. Distinct points have disjoint finite sets of feet by irrationality, so Y is Hausdorff. Any two nonempty opens have intersecting closures, since each contains an axis interval and one can choose rational a,b with one foot in each interval by approximation to the midpoint and scaled half-distance. Thus Y is connected.

Starting with X₀=Y form an increasing open chain to X=⋃_{α&lt;ω₁} X_α, using union topologies at limits. At a successor stage add for every countably infinite closed discrete subset A of the preceding stage a separate point p_A with a chosen free ultrafilter u_A on A. Keep the previous space open, and give p_A basic neighbourhoods {p_A} ∪ U for any old open U with U ∩ A in u_A.

These sets define a T₁ extension with discrete new layer, and the old space is dense. Every point still has a countable open neighbourhood, by covering A with countably many such old neighbourhoods. Consequently compact subsets at the end are countable. Y stays open and dense, so X is connected and disjoint nonempty opens from Y still witness failure of hyperconnectedness. Any infinite countable set lies in one stage, where it either has an accumulation point or is closed discrete, hence gains an accumulation point at the next step. Thus X is countably compact by T₁.

For B closed discrete in a stage and any H ⊆ B, the closure at a new point of a later successor stage is governed by p_A ∈ cl H exactly when A ∩ cl_old H belongs to u_A. Indeed the old complement of cl_old H is the largest old open missing H. Thus complementary pieces of B have disjoint closures forever: this holds initially by closed discreteness, at successors by the ultrafilter rule, and at limits by openness of all earlier stages.

Every countable compact K therefore meets B only finitely. Otherwise take uncountably many pairwise almost disjoint infinite subsets of K ∩ B using branches of a binary tree of prefixes. Each has an accumulation point in K and these are distinct by the disjoint-closures rule after deleting finite intersections, contradicting countability of K.

In fact K has only finitely many points outside Y. If there were infinitely many in a single new layer, these would be closed discrete in its stage. Otherwise choose one from each of strictly increasing successor stages in a sequence of length ω. In their limit stage this set is closed discrete since every point is in an earlier open stage meeting the sequence only finitely. Both cases contradict the preceding observation.

Every compact C in Y stays closed throughout: it is initially closed and meets any closed discrete A at a later stage only finitely by compactness, so the ultrafilter rule adds no point to its closure. Thus K ∩ C is compact and closed in Y for all such C. First countability of Y now makes K ∩ Y closed in Y, by testing on convergent sequences with limits.

If K ∩ Y were not compact it would have a countably infinite closed discrete subset by countability and T₁, closed discrete also in Y, again impossible. Hence K ∩ Y is compact and closed in X. The finite remainder is closed discrete, so K is a sum of a compact countable Hausdorff space and a finite discrete space.

It is punctiform since a compact Hausdorff connected set of two or more points would map onto an interval. Finally any countable open neighbourhood has a countable k-network consisting of traces of a countable base of Y and singletons of the remaining points. Indeed for a compact subset use a finite basic cover of its compact Y-part within the specified open set and the finitely many remaining singletons.

### D109

**Proposed construction.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

In Cantor space C choose countably many pairwise disjoint finite blocks of size at least two, so for every m≥2 and every list of m nonempty basic cylindrical opens, infinitely many m-blocks have a listing with the i-th point in the i-th open. This is immediate by countable recursion with repetitions.

Add singleton blocks for all remaining points. On the set X of blocks take as basic opens U⁺ the blocks entirely inside an ordinary open U. Finite unions of cylinders suffice for U, giving second countability and hence a countable network for the compact singleton cover. The singleton blocks form a dense subspace with the ordinary relative topology and it is totally disconnected. For finitely many nonempty U_i⁺ there is a block meeting every U_i by construction. Any neighbourhood of that block contains singleton blocks in each U_i, proving superconnectedness.

In fact X is homogeneous. To carry block A to block B construct a homeomorphism C minus A to C minus B preserving the other blocks. Both punctured Cantor sets partition into countably infinitely many compact clopen Cantor pieces, by splitting into cylinders towards the finitely many missing points. Pair the pieces bijectively.

Use a back-and-forth on the countably many remaining nonsingleton blocks on both sides. When the next block is unmatched, choose an unused block of the same size on the other side with the corresponding distribution in the paired current pieces. This is possible by the infinite realization property and openness of the pieces in C.

Pair their points accordingly. At each finite stage refine the paired pieces into paired finite clopen partitions of mesh below 1/n on both sides, respecting the finitely many paired points. This is possible by separating marked points and leaving extra unmarked pieces, then subdividing the latter to equalize counts.

Nested compact pieces and shrinking mesh give the desired homeomorphism, carrying the remaining singletons onto singletons by exhaustion. Extend the induced map by A↦B. At blocks other than A the topology has a base from opens avoiding A. At A it has a base of complements of compacta in the punctured Cantor set, taken with the plus operation.

Both bases are respected in both directions. Finally a closed Cantor subset of C avoiding the countably many nonsingleton block points exists by nested splitting. It gives a closed Cantor subspace of X since its complement is a plus open. Cover it in round n by cylinders of relative Cantor measure below 2⁻ⁿ⁻², lifting each to an open of X and adjoining the open complement of the subspace. One selection per round cannot cover that Cantor subspace, ruling out the strategy.

### E022

**Proposed construction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Locally connected](../../../content/properties/locally-connected.md)

Use the following one-column consequence of J. T. Moore’s oscillation theorem. There is c:[ω₁]²→2 such that given uncountably many pairwise disjoint increasing k-tuples a, an uncountable B⊂ω₁, and prescribed bits i_j, some a and β∈B above a satisfy c(a_j,β)=i_j for all j. Indeed use the sign of the real part of z_α raised to osc(α,β)+1, with the z_α rationally independent rotations.

For each tuple of rotations, Kronecker density and compactness of the torus give a finite length hitting the prescribed product of open semicircles from every initial phase. Thin to uncountably many tuples with the same length. Moore’s theorem gives a tuple and that many β in B for which all the oscillation counts advance by one at each step.

This yields the required bits. On X=ω₁ use binary coordinates f_α with f_α(β)=c(α,β) for β&gt;α. Assign the values on β≤α so that for every ξ there are unboundedly many α≥ξ with f_α on [0,α] the indicator of ξ, using disjoint unbounded sets of rows. Give X the topology generated by these coordinates. Every countable set is closed, since a sufficiently late indicator row separates any external point from it.

This also gives a zero-dimensional Hausdorff space. It is hereditarily Lindelöf. Otherwise there is a right-separated ω₁-sequence, with each term having a finite coordinate cylinder excluding all later terms, by choosing successively uncovered points of a subspace cover without countable subcover. Thin the supports to a Δ-system with common bits on the root and a fixed sequence of bits on the ordered petals.

The petals can be assumed nonempty since otherwise the same cylinder recurs. Thin further so each later point index is larger than all earlier supports, and later petals are above all earlier point indices, using disjointness of the petals. The coloring applied to these petals and the point indices of a disjoint uncountable subsequence (take petals only from the other subsequence) puts a later point inside an earlier cylinder, a contradiction.

Thus X has countable spread and is uncountable. Every countable subspace is discrete, hence every convergent sequence is eventually its limit. Regular Lindelöf gives normality. Any open set is covered by countably many clopen subsets since it is Lindelöf, so closed sets are Gδ. The only nonempty connected subspaces are singletons, and X cannot be discrete since it is uncountable Lindelöf. Thus it is not locally connected.

Related arguments include [E013](symmetry.md#e013), [E043](remainders.md#e043), [E045](compacta.md#e045), [E078](star.md#e078).

### F006

**Proposed construction.**

**Required**  [Countably metacompact](../../../content/properties/countably-metacompact.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

On the square K=[0,1]² allow as basic neighborhoods of x ordinary open neighborhoods minus any set not containing x that is finite outside every ordinary neighborhood of x. These form a base, since at any other retained point one may avoid the deletion by a smaller ordinary neighborhood. Deleted sets are countable.

The ordinary metric gives a Gδ-diagonal. Any injective convergent sequence would converge ordinarily and its range apart from the limit could be deleted at that limit, a contradiction. Removing any countable D leaves a connected space. Indeed a separation gives ordinary opens around points on each side whose traces, except for countably many points, belong to that side.

The unions of the ordinary opens for opposite sides are disjoint since every nonempty ordinary open is uncountable. This contradicts ordinary path connectedness of K minus D, obtained by joining two points through an interior point avoiding countably many lines. For metacompactness choose basic neighborhoods refining the given cover and finitely many whose ordinary parts cover K.

The missed set lies in the finite union of the deleted sets. Away from the finitely many centers it is ordinarily locally finite. Cover the missed points other than centers individually with refining neighborhoods of radii tending to zero in an enumeration and missing the centers, then cover any missed centers separately.

This is point-finite. For all finite powers prove inductively the stronger eventual finite selection property allowing arbitrary covers. In each turn take finitely many refining basic boxes whose ordinary enlargements cover the compact ordinary power. Over all turns the errors are in countably many coordinate slices, each homeomorphic to the preceding power.

For each slice choose finite selections from the restricted sequence giving eventual coverage by induction, starting with a singleton at power zero. At turn n add the selections for the first n slices. This gives eventual coverage, hence infinitely many distinct unions when no finite subcover was available.

### F033

**Proposed construction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Connected](../../../content/properties/connected.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md)

Take uncountably many unit intervals with zeros identified to p. Use ordinary topology off p, and at p take sets open on each interval containing all but countably many whole intervals. This is Hausdorff and connected by the common point. Each subspace missing p is metrizable as a topological sum. Subspaces containing p are Lindelöf by the countable exceptions and regular since neighborhoods can be shrunk with closure inside them separately on the exceptional intervals.

Hence all subspaces are normal. A compact set meets only finitely many arms away from p: otherwise one chosen point on each of countably many such arms forms an infinite closed discrete set even in X. At turn n select a k-cover member containing p and the whole of a finite set of previously discovered arms.

Discover the countably many arms not entirely in this reply and enumerate them. Use the first n entries from each of the first n previous lists for the finite set. Every compact set is eventually covered by a single reply, since its finitely many arms either appear on the lists or are never missed. For a proposed Lindelöf Σ cover and countable network, for each arm endpoint take a compact cover member containing it.

For every other arm outside the member's finite support, an open neighborhood of the member misses that other endpoint, so a network member containing the chosen endpoint misses the other one. This alone allows countably many codes, but more strongly, if every network member containing the compact set reached outside its support, pick one such outside endpoint per network member.

This countable set is closed and misses the compact set, contradicting the network requirement for its complement. Thus there must be a network member covering that compact set and hitting only finitely many endpoints. Countably many such sets cannot cover all endpoints.

### F110

**Proposed construction.**

**Required**  [Dispersion-free](../../../content/properties/dispersion-free.md) · [F-space](../../../content/properties/f-space.md) · [Path connected](../../../content/properties/path-connected.md) · [Second category](../../../content/properties/second-category.md) · [Hausdorff](../../../content/properties/t2.md) · [Totally countably compact](../../../content/properties/totally-countably-compact.md)

Write Σ(J) for the subgroup of the circle power T^J consisting of points of countable support, in additive notation. It is path connected by coordinate paths and every sequence lies in a compact metrizable subcube by taking the union of its supports. Build a tree with vertex set V of size ℵ₁ in which every vertex has ℵ₁ children of each of two colours, red and blue, using finite strings of coloured countable ordinals.

Orient edges toward children. Index both edge sets bijectively by I of size ℵ₁ so that for every two vertices v,w at most one index has red edge incident with v and blue edge incident with w. Indeed match the edges by back and forth of length ω₁. For the next unmatched red edge exclude all vertices on blue edges previously matched to red edges sharing one of its endpoints.

Only countably many are forbidden, leaving a fresh blue edge with neither endpoint forbidden. Use the symmetric step for unmatched blue edges. Let A,B:T^V→C=T^I record the child-minus-parent differences on edges of the respective colours. The joint map (A,B) is onto C² by assigning values from the root outwards.

Put P=Σ(V) and Y=Σ(I). For each nonzero p∈P, A(p) is nonzero at uncountably many edges incident with a vertex where p is nonzero, since only countably many children have nonzero value. The same holds for B. Thus each map is injective on P and its image meets Y only at zero. Moreover A(P) and B(P) meet only at zero, since the support of B(q) is contained in the indices of blue edges incident with countably many vertices, and those meet the red star of any fixed vertex in only countably many indices.

Form X from Y and P with the zeros identified. A subset U is open when its two traces are open and for every p in its P-trace, both A(p),B(p) lie in C minus the closure in C of Y minus the Y-trace of U. These conditions define a topology. To see Hausdorffness associate to y∈Y the singleton {y} and to p∈P the pair {A(p),B(p)}.

Distinct points have disjoint finite sets in C. For open W⊂C the points whose entire associated set lies in W form an open set of X, yielding disjoint neighbourhoods. Both summands have their original topologies. For Y use the sets just described. For a given open P-trace use Y as the other trace if zero is included, and Y minus zero otherwise.

Y is dense by the neighbourhood condition and density in C. Hence X is path connected and totally countably compact by the two summands. It is second category since its dense subspace Y is Baire by regular countable compactness, and traces of nowhere dense sets on dense subspaces are nowhere dense. Every continuous real function on Y extends continuously to C.

To verify this, for each ε&gt;0 some finite coordinate set and positive tolerance ensure variation below ε when coordinates there are that close. Otherwise recursively take pairs with variation ≥ε and coordinates within 1/n on the first n terms of enumerations of all supports used at previous stages. A convergent subsequence of pairs in their common countable subcube has equal limits, a contradiction.

This uniform continuity gives the extension by density and completeness. For a continuous f on X let g be this extension. Then g(A(p))=g(B(p))=f(p), since the Y-trace of every neighbourhood of p contains Y near each associated point. But (A,B)(P) is dense in C² by surjectivity on the full cube and density of P. Thus g and f are constant, giving the F-space property. After removing any one point there is still a nondegenerate circle in Y, for instance by fixing a different coordinate suitably, so no dispersion point exists.

## Proposed obstructions

### C004

**Proposed obstruction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Bihomogeneous](../../../content/properties/bihomogeneous.md)

The failure of bihomogeneity gives at least two points. Local metrizability gives T1, first countability and local Hausdorffness, hence countable compactness gives sequential compactness. Call a finite tuple simultaneous if arbitrary neighbourhoods at all its entries have common intersection. This is closed in each finite power.

Two distinct simultaneous entries cannot lie in the same Hausdorff open chart. There is a finite maximum m for the lengths of simultaneous tuples of distinct entries: otherwise take tuples of increasing lengths and pass by diagonal subsequence extraction to limits in every fixed coordinate. Every finite initial limit tuple remains simultaneous, and entries stay distinct since convergence to a common point would put two entries in the same chart.

An infinite set so obtained contradicts countable compactness, as every chart contains at most one member. Choose a maximal tuple x_1,...,x_m and a sequence z_n converging to all of them by intersecting shrinking neighbourhood bases. If every z_n had a distinct simultaneous mate w_n, pass to a convergent subsequence of w_n.

Its limit w is distinct from all x_i by the same chart argument. Any neighbourhoods of the x_i contain z_n in their intersection eventually, and a neighbourhood of w contains w_n eventually, so simultaneity at z_n,w_n gives a common point for all these neighbourhoods. This contradicts maximality. Thus some z has no distinct mate.

In a proper open metric chart W around z, some open neighbourhood U of z has ambient closure inside W. Otherwise take points outside W in the closures of successive decreasing basic neighbourhoods at z, and a subsequential limit outside W would be a simultaneous mate. Then cl U is countably compact metrizable, hence compact Hausdorff and totally disconnected by punctiformity.

A compact totally disconnected Hausdorff space has a clopen base (components equal quasi-components), so there is a relative clopen neighbourhood of z inside U. It is ambient closed since cl U is closed, and ambient open since it lies in U. This contradicts connectedness.

### F049

**Proposed obstruction.**

**Required**  [Fully T₄](../../../content/properties/fully-t4.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md)

**Excluded**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Every open cover of a fully T₄ space admits a continuous pseudometric whose unit balls refine it. Indeed iterate point-star refinements, writing E_n for the union of the member squares at stage n. Then E_{n+1}²⊂E_n by the point-star condition. Apply the usual chain pseudometric lemma to X² followed by E_0,E_2,E_4,... (successive cubes refine the previous relation).

For clarity, for these relations R_j starting at j=0, give an R_j step cost 2^(−j) and take infimal chain length. Any chain of cost below 2^(−j) has endpoints in R_j by induction on its length, splitting at a step with preceding and following costs each below 2^(−j−1) and using the cube inclusion. The distance is continuous because the R_j sections are neighbourhoods and have cost at most 2^(−j).

Rescale to make unit balls refine E_0 sections, using E_2 so that each section lies in an original cover member. If a cover had no countable subcover the associated metric quotient would be nonseparable. Take an uncountable uniformly separated subset of size ℵ₁ and label it bijectively by a non-σ-compact subset A of [0,1] of that size (if continuum is larger use the perfect set theorem for uncountable compact metric sets, otherwise take the irrationals in the interval).

On disjoint small balls use a continuous tent height h equal to 1 exactly at the centre and zero at the boundary, mapping to (h,h·label) and elsewhere to (0,0). The radii may be one quarter of the separation, giving local finiteness. This image has a closed slice homeomorphic to A, contradicting projective σ-compactness.

Thus X is Lindelöf and the given network is countable by taking countable neighbourhood covers witnessing local finiteness at each level. Identify points indistinguishable by continuous real functions. Each equivalence class C lies in one member of every open cover, by the pseudometric construction. Thus it contains a representative b all of whose neighbourhoods contain C.

Otherwise the opens missing some point of C would cover X (points outside C have such neighbourhoods), a contradiction. Each C is finite since an injective sequence inside it would converge to b. Let B contain one such b per class. For any open U containing b, cover X by U and all opens missing b. This is a cover since U contains C and other classes are functionally separated from b.

Its pseudometric yields a continuous [0,1]-function zero at b and one off U. For each countable-network member N, apply this to U=X minus cl N at each b therein and take countably many resulting functions whose sets {g&lt;1} cover B∩U, possible since countable networks give hereditary Lindelöfness. Let f be the simultaneous map into a countable cube using all these functions.

It is constant on each class and maps B onto Y=f(X). For every N, f(b) in cl_Y f(N) implies b∈cl_X N. These tests separate B, since distinct representatives are functionally separable and a network member about one can be chosen with closure missing the other. If Y were uncountable, projective σ-compactness gives a nonempty perfect compact metric subset K.

Off the countably many relative boundaries of K∩cl_Y f(N) the inverse K→B is continuous. Indeed for an open neighbourhood of b choose a smaller one with closure inside by the function just constructed, then N containing b therein. The corresponding closed trace on K contains f(b) in its relative interior at such a point, and maps back inside the given neighbourhood. Baire supplies such a point of K, and a distinct sequence approaching it lifts to a forbidden convergent sequence. Thus Y, hence B, hence X is countable. Removing X gives the countable dispersion set.

## Partial results and failed approaches

### A081

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Symmetrizable](../../../content/properties/symmetrizable.md)

Monotone normality gives Hausdorffness and the open orbits are clopen, so each connected component is homogeneous under the ambient homeomorphisms between its points. Local path connectedness makes the components open. In every nonsingleton component the countable dispersion set is dense, since any open path connected neighbourhood missing it would be an open singleton.

Thus it suffices to understand separable locally path connected homogeneous components with this strong separation operator. I could not turn density of the dispersion set on every arc into a symmetric distance or even countable local bases, and nonmetrizable long lines have too many disjoint arcs for the dispersion condition.

### B054

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md)

Connected strong paracompactness gives Lindelöfness, since the intersection graph of a star-finite open refinement must be connected after empty members are discarded, and hence countable. Also each point can be inseparable from only finitely many other points. If x had countably many distinct inseparable partners, their set would be closed discrete.

Use a cover by opens meeting that set at most once. A star-finite refinement member at x would have to meet distinct members at all the partners. The natural cocountable refinement of a connected non-Menger metric space makes countable subsets closed but does not yield strong paracompactness. For instance on the countable product of real lines the countable dense subset becomes closed discrete while a locally finite open expansion of its points would still be locally finite on ordinary open supports because nonempty ordinary open intersections are uncountable.

I do not have a suitable connected Lindelöf construction.

### B061

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Each connected component is open by local connectedness and is closed. A connected strongly paracompact space is Lindelöf since the intersection graph of a star-finite refinement is connected and locally finite, hence countable. The property passes to clopen components by extending covers. Thus one needs in particular an uncountable connected Lindelöf weak P-space with a base of connected neighbourhoods.

Every countable subspace is closed discrete, so every path is constant by separability of its image. Simply allowing countable deletions in a Euclidean plane loses regularity, whereas strong paracompactness here would need a locally finite refinement for every cover. I cannot obtain suitable connected regular neighbourhoods or rule out such a space.

### B106

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md)

Strong connectedness implies connectedness, hence the clopen orbits give homogeneity in a nonempty example. Any indistinguishability classes would have equal size. If their size exceeds one then a countable dispersion set must meet every class and leave at most one point in each, making the space countable.

A countable countable-dense-homogeneous space must be discrete, since deleting any nonisolated point gives a proper countable dense subset. The same rules out all countable candidates. Thus the example should at least be uncountable T0. The usual hyperconnected topology with proper closed sets an ideal cannot work, since its uncountable complement of a countable dispersion set would remain hyperconnected. I cannot reconcile homogeneity with breaking the connectedness by countably many deletions while forcing all real functions constant.

### B108

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Second category](../../../content/properties/second-category.md) · [strategically Menger](../../../content/properties/strategically-menger.md) · [Totally disconnected](../../../content/properties/totally-disconnected.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Total disconnectedness implies T1 since closures of points are connected, and complete normality then yields regular Hausdorffness. A winning strategy for the second player on a space of second category must give a compact set with interior. At each finite game history intersect the closures of all possible next selected unions.

This set is compact, since refining any cover of it together with its open complement by opens with subordinate closures gives a finite covering by the strategy response. If all these compact sets had empty interior, inside any nonempty open one could choose a smaller nonempty open avoiding some response closure.

Take maximal disjoint such opens with their respective histories, then repeat inside each. At every depth their union is dense open, so second category supplies a point following a single branch missed forever, a contradiction. Inside the resulting compact region a compact clopen neighbourhood exists by zero-dimensionality of compact totally disconnected Hausdorff spaces. Thus the issue reduces to an infinite compact hereditarily normal totally disconnected space with no isolated points and no injective convergent sequence. I do not have an existence or impossibility proof for that compact case.

### C006

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Normal](../../../content/properties/normal.md) · [Punctiform](../../../content/properties/punctiform.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Punctiformity gives T1 by excluding connected two-point subspaces. Normality then gives regularity, hence almost Lindelöf yields Lindelöf by first refining a cover with closures inside its members. An infinite compact subset of a Tychonoff F-space contains βN: split off points in disjoint cozero neighbourhoods around a compact accumulation point, then unions over complementary subsequences are disjoint cozero sets and have disjoint closures.

Thus compact F-space examples can give very large profiles but cannot alone negate Lindelöf Σ, and adding a countable sum of compact pieces still has that property. I do not have a Lindelöf zero-set F example outside Lindelöf Σ or an obstruction forcing that cover structure.

### C024

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Path connected](../../../content/properties/path-connected.md) · [Regular](../../../content/properties/regular.md) · [Selectively pseudocompact](../../../content/properties/selectively-pseudocompact.md)

**Excluded**  [Countably metacompact](../../../content/properties/countably-metacompact.md)

I can realize the covering obstruction before imposing the connectedness requirements. Use coordinates in disjoint uncountable sets I,J, put in the countable-support part of the binary cube and also points b_i with support J ∪ {i}. The first part is dense and countably compact by bounding the supports of each sequence, so selective pseudocompactness holds.

The b_i form a closed discrete set. Partition I into countably many uncountable levels and take the decreasing tails of the b_i. Any open expansions admit basic finite-coordinate cylinders around each b_i. In each level thin the cylinders to an uncountable Δ-system of supports with fixed root pattern, discarding any i in its root.

All root coordinates from I are zero and all J requirements are one. To see whether one can choose compatible cylinders from infinitely many levels, avoid all countably many roots when choosing the distinct i and choose petals avoiding previous finite supports. The combined countable constraints then have a countable-support solution.

This precludes a point-finite refinement of the increasing cover by complements, since such a refinement would yield empty-intersection open expansions by taking unions of members assigned to later indices. The space is totally disconnected. Coning it creates uncountably many disjoint arcs that cannot be dispersed by countably many points. I lack a regular path-connected replacement preserving both the obstruction and a countable dispersion set.

### C050

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

Punctiformity gives T1, hence complete normality gives regularity. Repeating the k-cover of finite unions of members of an open cover without a finite subcover gives Lindelöfness. In a first countable candidate each point would have a compact neighbourhood: otherwise in each shrinking neighbourhood take an infinite sequence with no cluster point in X, using a closed noncompact neighbourhood and Lindelöfness.

Complements of tails are k-covers. Finite selections per inning are defeated by one sufficiently late point from each sequence, forming a compact set together with their common limit. Local compactness plus punctiformity then gives a clopen base and local connectedness gives discreteness and hence countability. I cannot replace the shrinking sequence of neighbourhoods in general.

### C075

**Partial result or failed approach.**

**Required**  [Cardinality less than $2^{\mathfrak c}$](../../../content/properties/cardinality-less-than-2-to-c.md) · [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [F-space](../../../content/properties/f-space.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

In a completely regular Hausdorff candidate every infinite compact subset would contain βN, by choosing points in disjoint cozero neighbourhoods and separating complementary subsequences via the F condition, contradicting the cardinal bound. But countable compactness alone does not give that compact subset.

For example closing a countable dense subset of βN under limits along one fixed free ultrafilter for ω1 stages gives a countably compact extremally disconnected space of size at most c, entirely disconnected. I cannot arrange connectedness in that construction or prove the cardinal bound impossible with only regularity.

### C078

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

**Excluded**  [Perfectly normal](../../../content/properties/perfectly-normal.md)

A countable metric tree completed by its Cantor ends gives connectedness and a countable dispersion set by cutting each edge densely, but is perfectly normal. Refining at uncountably many ends to retain only narrow connected ray neighbourhoods can give an uncountable discrete subspace in the closed end set.

For the end set to remain Lindelöf the refined points must be suitably concentrated on unrefined ones, and k-Rothberger demands much more than Lindelöfness. Moreover a σ-compact example with a coarser metric would have a countable network by metrizability of its compact pieces, forcing perfect normality in the regular setting. I do not have a suitable nonmetrizable compact connected example or a non-σ-compact construction satisfying the k-cover condition.

### C084

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countable spread](../../../content/properties/countable-spread.md) · [F-space](../../../content/properties/f-space.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Pointed contractions at every point](../../../content/properties/pointed-contractions.md)

If there is a nonconstant continuous real function f, take every interior value t of its connected range. The disjoint cozero sets {f&lt;t} and {f&gt;t} have disjoint closures. Connectedness forces their union of closures to be proper and hence the level f=t to have nonempty interior. These uncountably many disjoint opens violate countable spread.

Thus all real functions must be constant. Complete regularity would now force the indiscrete topology and hence pointed contractions by arbitrary homotopies fixing the chosen point. I cannot bridge the gap from regularity to this conclusion or construct a regular countable-spread space with only constant real functions and no such contractions.

### C104

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [Locally connected](../../../content/properties/locally-connected.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md)

Local connectedness makes components open and k-Rothberger implies Lindelöf by the finite-union k-cover argument. Hence there are only countably many components. The space must be uncountable for the deleted square to fail Lindelöfness. In a first countable T1 space any nonisolated point gives an injective convergent sequence, so the usual locally connected metrizable spaces cannot work. An indiscrete component cannot be infinite either. I do not know how to exclude or construct an uncountable connected component under the given weaker separation and local assumptions.

### D035

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Nodec](../../../content/properties/nodec.md) · [Rothberger](../../../content/properties/rothberger.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Hemicompact](../../../content/properties/hemicompact.md)

Rothberger implies Lindelöf. A nontrivial connected Hausdorff example is crowded, and then every discrete subspace is nowhere dense, hence closed by nodec and countable by Lindelöfness. Also every compact subspace is finite: an infinite compact Hausdorff space has an infinite discrete subset which would have to be closed in the compact subspace.

Nonhemicompactness therefore requires an uncountable space. Attaching uncountably many connectors to a countable dense open space cannot achieve this, because the added nowhere dense remainder would be closed discrete and countable. I cannot construct a connected uncountable space with the required restriction on all nowhere dense subsets.

### D096

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Locally countable](../../../content/properties/locally-countable.md)

Perfect normality makes singleton closures zero sets. In particular comparable points are indistinguishable, since a real function takes equal values on comparable points and the two closures can be tested this way. Any nontrivial indistinguishability class can have at most one point outside the countable dispersion set.

By homogeneity, existence of such a class would make the entire space countable. Thus the sought space must be Hausdorff. Homogeneity and failure of local countability force every nonempty open set to contain a nondegenerate path, so the dispersion set is dense. In the metrizable case this yields second countability and k-Lindelöfness by finite unions of basic opens. I cannot derive enough control of compact sets in the nonmetrizable case from the countably many points meeting all arcs.

### E015

**Partial result or failed approach.**

**Required**  [Countably many clopen sets](../../../content/properties/countably-many-clopen-sets.md) · [Countably pracompact](../../../content/properties/countably-pracompact.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Countably metacompact](../../../content/properties/countably-metacompact.md)

Countable pracompactness rules out any infinite locally finite family of nonempty open sets by choosing dense-set points in them. A countable open cover without a finite subcover therefore cannot have a locally finite refinement. This does not address point-finite refinements. In the deleted Tychonoff plank the decreasing tails of the countable edge have open expansions with empty intersection by taking the corresponding vertical levels, so the usual obstruction to countable paracompactness does not settle metacompactness.

The plank also has uncountably many clopens. I have no way to enforce both the point-finiteness obstruction and the countable clopen bound with the dispersion condition.

### E039

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Fixed-point property](../../../content/properties/fixed-point-property.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [Hyperconnected](../../../content/properties/hyperconnected.md)

Gδ points imply T₁. A connected Rothberger space has only constant continuous real functions, since a nontrivial interval fails Rothberger by covers with summably small lengths; connectedness is forced by the fixed-point property. A countable T₁ example is impossible: if a point is nonisolated, deleting it leaves a dense proper subset which cannot be the homeomorphic image of the entire space, and the discrete case also fails the requested conjunction. I cannot obtain a fixed-point property in an uncountable nonhyperconnected space with this severe restriction on functions.

### E051

**Partial result or failed approach.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Dispersion-free](../../../content/properties/dispersion-free.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

Pytkeev forces T1 by testing a nonclosed singleton, and gives countable tightness by choosing a point from each infinite witness. Thus regularity implies Hausdorffness and the required failure concerns normality. A dispersion point p would rule out every nondegenerate compact connected subspace. Indeed such a subspace must contain p and, by the boundary bumping theorem for compact Hausdorff continua applied to a closed neighbourhood away from p with nonempty interior, would have a nontrivial connected compact subset avoiding p.

Compact examples are thus unavailable, and adjoining a nonnormal countably compact piece as a separate summand destroys connectedness. I cannot transfer the boundary bumping argument to a merely countably compact space, where families of clopen separations of a component need not reduce to countably many.

### F018

**Partial result or failed approach.**

**Required**  [Has a dispersion point](../../../content/properties/has-dispersion-point.md) · [k-Menger](../../../content/properties/k-menger.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [$\Delta$-space](../../../content/properties/delta-set-space.md)

The standard metric dispersion-point fans contain highly nonlocally compact points, which obstruct k-Menger. At a point with a countable decreasing neighbourhood base U_n and no compact neighbourhood, in the metric case one can take a smaller closed ball inside U_n, necessarily noncompact, choose an infinite closed discrete sequence in that ball, and use the complements of its individual points as a k-cover, since a compact subset meets the sequence only finitely.

Finite selections are defeated by the compact set consisting of the base point and all points omitted by the selected sets, since these approach the base point. I cannot extend this to a perfectly normal space without countable local bases, or build a non-Δ example surviving the k-covers.

### F040

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Limit point compact](../../../content/properties/limit-point-compact.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Zero-dimensional](../../../content/properties/zero-dimensional.md)

Countable closed pseudocharacter implies Hausdorffness by separating a second point from one closed neighbourhood in the defining intersection. Limit point compactness then gives countable compactness. The decreasing finite intersections of those closed neighbourhoods give a local base by countable compactness, hence the space is first countable and regular.

If compact, punctiformity would make it totally disconnected and hence zero-dimensional. A noncompact candidate would be non-Lindelöf, giving an uncountable right-separated sequence. Countable spread makes such a sequence hereditarily separable, since otherwise one can also choose a left-separated subsequence and obtain an uncountable discrete set. I cannot rule out this noncompact case or construct one with the additional dimension and punctiform requirements.

### F046

**Partial result or failed approach.**

**Required**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Dowker space](../../../content/properties/dowker.md)

**Excluded**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

A witness must have a non-singleton connected subset even after any countable deletion. Its Hausdorff normality then supplies a continuous map onto an interval, so the cardinal bound must be sharp. One could take a disjoint sum of a sufficiently small sequentially discrete Dowker space and a sufficiently small sequentially discrete normal space whose connected subsets cannot be killed by countably many deletions, since countable paracompactness passes to clopen pieces.

I cannot exhibit the required components. In particular the usual trick of deleting countable sets from ordinary neighbourhoods kills convergent sequences but spoils regularity at the resulting large closed sets.

### F083

**Partial result or failed approach.**

**Required**  [Has a dispersion point](../../../content/properties/has-dispersion-point.md) · [Limit point compact](../../../content/properties/limit-point-compact.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [$k_2$-space](../../../content/properties/k2-space.md)

Regularity makes the indistinguishability quotient Hausdorff, and any class with two members surviving deletion of the dispersion point would already give a nontrivial connected subspace there. If the dispersion point has a twin, deletion still maps onto the connected quotient, with just singleton classes left, hence gives a homeomorphic copy of that quotient.

This forces the quotient to be a singleton and the space to be finite indiscrete, which is compactly generated. Otherwise the problem is in the Hausdorff countably compact case. Compact Hausdorff spaces are compactly generated, and locally compact neighbourhoods away from the dispersion point would allow compact totally disconnected clopen pieces contradicting connectedness. I do not see how to rule out the remaining nonlocally compact countably compact case.

### O020

**Partial result or failed approach.**

**Required**  [Fixed-point property](../../../content/properties/fixed-point-property.md) · [k-Menger](../../../content/properties/k-menger.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Punctiformity forces T1 and the fixed point condition forces nonempty connectedness. The k-Menger property gives Lindelöfness by the k-cover of finite unions from a cover having no finite subcover. In a sigma-compact example the compact pieces would be zero-dimensional compact Hausdorff and closed, and the countable closed sum theorem in this normal setting would obstruct connectedness. I do not know how to pass from the k-selection principle to a comparable obstruction or to get a noncosmic connected punctiform example with the full fixed point property.

### O024

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [R₁](../../../content/properties/r1.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Weakly first countable](../../../content/properties/weakly-first-countable.md)

An open connected neighbourhood that has two distinguishable points has arcs in the Hausdorff quotient. In the Hausdorff case the countable dispersion set must meet every nonempty open subarc, so the nonisolated part is separable. A countable local base would follow if one could shrink a nested list of connected neighbourhoods to a singleton even at the boundary, using sequential compactness.

I cannot prove the required shrinking or connectedness of the limiting intersection without additional regularity or compactness. A countable weak wedge of arcs avoids first countability but loses sequential compactness on a transversal.

### O046

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [F-space](../../../content/properties/f-space.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Weakly locally contractible](../../../content/properties/weakly-locally-contractible.md)

A compact Hausdorff connected F-space cannot work. In a nondegenerate compact continuum take a real surjection onto [0,1] and countably many disjoint open subintervals. Within each preimage choose a nondegenerate subcontinuum by boundary bumping on a closed neighbourhood contained there, and mark two distinct points on it.

The two sets of marked points lie in disjoint cozero sets by taking countable unions of disjointly chosen cozero neighbourhoods in these preimages. Thus their closures are disjoint. For each free ultrafilter on the indices the compact hyperspace limit of those subcontinua is connected and contains the two distinct corresponding limits of marked points.

Distinct ultrafilters yield disjoint continua since unions of preimages for disjoint index sets have disjoint closures by the F property. No countable dispersion set hits them all. The difficulty is that countable compactness does not supply the ultrafilter limits or compact boundary bumping, and the supplied regularity does not itself grant the required supply of real functions.

### O049

**Partial result or failed approach.**

**Required**  [Connected](../../../content/properties/connected.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [Pseudocompact](../../../content/properties/pseudocompact.md)

A star-finite open refinement of a cover of a connected space has a connected locally finite intersection graph after deleting empty members, hence is countable. So the space must be Lindelöf. Refining the real-line topology by subtracting arbitrary countable sets gives weak P, connectedness (two disjoint nonempty refined opens have disjoint ordinary open enlargements obtained by restoring their countable holes), Lindelöfness and the unbounded identity map.

But this Hausdorff refinement is not regular, since a punctured interval missing a countable dense subset cannot contain a closed neighbourhood of one of its remaining points. Hence it is not paracompact. I did not find a way to keep the countable exclusions while admitting the required star-finite refinements.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
