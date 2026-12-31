# Diagonals, networks and pseudocharacter

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

A countable family separating individual points need not separate arbitrary pairs by a single sequence of covers.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O010

**Example.** [Lean term for this direction](../terms/o001.md#o010).

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [Totally path disconnected](../../../content/properties/totally-path-disconnected.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md) · [Second category](../../../content/properties/second-category.md)

Let B be the integers with the topology of pointwise convergence of z ↦ z^m on the unit circle T (one function per integer m). This is a nondiscrete Hausdorff topological group. Indeed in any finite list of coordinates, compactness gives two distinct powers as close as desired, so their difference approximates the identity.

There is no convergent injective sequence in B, since after translating the limit to 0 the functions z^m would tend pointwise to 1 while their integrals are eventually zero, contradicting dominated convergence. Thus every compact subset is finite, since a countable compact Hausdorff space is metrizable (choose separating functions for the countably many pairs).

Let A be the one-point compactification of an uncountable discrete set and use X=B×A. It is Hausdorff, hence well-filtered by applying the finite intersection property inside one compact member to the closed sets obtained by removing the open set. Each factor is totally disconnected, B by countability and complete regularity.

The slices {b}×A are closed nowhere dense and cover X countably. The uncountable discrete subspace prevents a countable network. Every compact set projects onto a finite subset of B, so there is a countable cofinal family of compacts F×A, F finite. Select one set covering the nth such compact on turn n.

Finally A embeds in the pointwise real functions on A via the indicators of isolated singletons and zero at infinity. This embeds X in the pointwise plane-valued continuous functions on the compact disjoint sum T ⊔ A. Such spaces have countable fan tightness, inherited by subspaces. Given f in every closure, on turn n≥1 take finitely many functions from the nth set so that every n-tuple of arguments has one of those functions within 1/n of f at all entries. These exist by the closure hypothesis and compactness of the nth power. The resulting union meets every basic neighbourhood.

**Informal check**

The integer powers form a nondiscrete Hausdorff group. Integration rules out injective convergent sequences, hence infinite compacta by countable compact Hausdorff metrizability. In the product, countably many nowhere dense slices cover and an uncountable discrete subspace prevents a countable network.

Both projections of any path are constant. Hausdorff compacta are closed, so the filtered test follows by compactness inside a fixed member. A countable cofinal list of finite unions of slices gives the game win. The embedding by powers and singleton indicators is topological, and compact powers of the domain supply the finite selections for fan tightness. The power-group example and integration argument are specialized.

### O014

**Example.** [Lean term for this direction](../terms/o001.md#o014).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Totally separated](../../../content/properties/totally-separated.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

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

The added singletons give countable π-weight. There is no countable network, since membership in a countable network would embed the underlying set injectively into Cantor space with inverse continuous on its image. An uncountable such image has a nonisolated point and thus a nontrivial convergent sequence. Thus W is anticompact, totally separated, hereditarily collectionwise normal, and noncosmic with the required π-weight.

**Informal check**

The perturbed digit functions are uniformly separated in measure yet realize every finite pattern arbitrarily late. Moore's simultaneous oscillation result and the compact rotation argument give the stated finite colour requirement. In the Δ-system argument adjoining each ordinal before thinning puts it in the petal apart from finitely many exceptions, so a matching larger ordinal contradicts right separation.

An upper row prevents injective convergent sequences in the ordinal subspace, and separation in measure handles the added dense isolated points. Hereditary Lindelöfness and regularity yield hereditary collectionwise normality and Gδ points, so an infinite compact subspace would give a convergent injective sequence. Clopens separate, isolated singletons give a countable π-base, and a countable network would give a continuous bijection from an uncountable metrizable subspace, again forcing a sequence. The oscillation theorem alone makes this non-immediate.

Related arguments include [O018](diagonal.md#o018), [O042](dense.md#o042), [O081](dense.md#o081), [O109](symmetry.md#o109).

### O018

**Example.** [Lean term for this direction](../terms/o016.md#o018).

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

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

The added singletons give countable π-weight. There is no countable network, since membership in a countable network would embed the underlying set injectively into Cantor space with inverse continuous on its image. An uncountable such image has a nonisolated point and thus a nontrivial convergent sequence. Thus W is also countably paracompact and noncosmic.

**Informal check**

Disjoint small changes to different digit coordinates still leave positive uniform separation in measure. The resulting dense codes, simultaneous oscillations, and uniform hitting bound after thinning support the Δ-system argument against right separation. The adjoined ordinal in a petal ensures that the matching ordinal really is later.

A row beyond all indices of a sequence gives distinct codes. The added isolated points are dense and cannot converge injectively either. This is a zero-dimensional Hausdorff hereditarily Lindelöf space, hence paracompact and with Gδ singletons. The isolated singletons refine every nonempty open. A countable network would yield a continuous inverse to its membership coding, forcing an injective convergent sequence by uncountability. The coding and oscillation theorem are substantial.

Related arguments include [O014](diagonal.md#o014), [O042](dense.md#o042), [O081](dense.md#o081), [O109](symmetry.md#o109).

## Proposed constructions

### A014

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Has closed retracts](../../../content/properties/closed-retracts.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md)

**Excluded**  [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md)

Use as root the one-point compactification H of the sum of uncountably many copies of (0,1], with added point p as common endpoint 0 of the root intervals. On each interval separately, in each of the two open halves (0,1/2) and (1/2,1), put a connected graph on a countable dense set with finite degrees and only finitely many edges of length above any positive threshold. For instance take distinct interior representatives of all successive binary subintervals and connect each to its two children. No edge crosses or touches the midpoint or endpoints.

For each graph edge with ordered ends a,b attach a family of new intervals I_{mn}, m,n ∈ ℕ, with fresh interiors, identifying 0 to a and 1 to b. Give every new interval its own graphs as above and repeat at all finite depths. Declare U open when its traces on H and every interval are open, with two extra requirements for every family.

If a ∈ U, then for every m, [0,1/2] ⊆ U in I_{mn} for all but finitely many n. If b ∈ U, then for all but finitely many m and every n, [1/2,1] ⊆ U in I_{mn}. These tests define a topology. Any open trace on the root can be extended by including whole interiors above touched edges recursively, so H embeds.

The same extension of open initial traces on an interior interval works higher up. Each edge has inseparable ends by the two tests, so real continuous functions agree on all its vertices. Density, continuity on intervals and the midpoint give constancy on each interval and hence everywhere. This implies basic disconnectedness.

Inside any open neighborhood choose a small open interval about its center at the first level containing the center (an open star in H at p). Extend recursively along every attached interval at each included end by the component of the given open trace containing that end. This retains the forced half-intervals, so gives an open neighborhood.

Each point joins the initial interval or star by finitely many segments through successive parents. Any two points can thus be joined by an injective path, by erasing loops in the finite collection of segments (distinct interval interiors are disjoint except for attachment points, giving a finite subdivided graph).

Here is why every retract is closed. For any one interval, an ordinarily converging sequence in it has no second limit in X. In fact one can prescribe small neighborhoods on that interval by exempting its single index from both half-interval tests and extending opens on later levels. More explicitly, to exclude the sequence eventually at a different candidate, start at the root or the candidate's first interior level with a small open neighborhood, omitting the intended limit if it is already present, and at each later level extend by full interiors except where one wants to miss a specified interior point or restrict the two end segments of that single interval.

Such finite exceptions per family are allowed. If the candidate is strictly later than the sequence's interval its neighborhood can miss all earlier levels. Likewise a sequence in the first halves in a fixed row with n increasing converges only to a, and one in the second halves in distinct rows only to b.

For the former the opposite end can exempt the entire specified row, for the latter it can exempt the one specified column per row in each row. In these exemptions use short segments at the opposite end disjoint from the specified halves. Other points on earlier levels can omit both endpoints, and a later interior point can start with a neighborhood confined at its own level to that interior, so cannot be another limit.

Thus a retraction's fixed set is closed on each interval and satisfies the closed-set forms of both extra tests, by applying continuity to these sequences whenever the complementary open test would fail. Its root trace is also closed at p, since points in distinct root branches converge only to p (other neighborhoods can stay in a single branch). The root is first countable away from p, and these branch sequences together with ordinary interval convergence detect closure at p. Thus the fixed set is closed in X.

To check hereditary paracompactness, it suffices to treat open subspaces O, extending relative covers to ambient opens and taking their union. For x ∈ O let W be the union of finitely many cover members covering x and every graph neighbor of x in O. We claim there is an open V about x with relative closure in W.

On the initial interval take a small interval with closure in W and all graph neighbors of its points in W or outside O. This works because short edges stay close and finitely many long edges not incident to x can be avoided. For p take all but finitely many root intervals and a sufficiently short initial segment in each remaining one, with the same property.

At subsequent levels extend V at every included end by a short open end segment in W, extending just past the midpoint whenever W contains that closed half. These segments can be chosen with closures and all graph neighbors of their interior points in W. Indeed edges never cross the midpoint, and edges approaching an endpoint or midpoint have lengths tending to zero.

If both halves are needed use the whole interval. This gives an open V by both tests. A closed enlargement is obtained by taking the interval closures of the chosen segments and adjoining the graph neighbors of the chosen points. On each interval new neighbor accumulation points already lie in the segment closures by the shrinking lengths, and at the root the trace is closed by construction. Whenever any attached interiors are used, both their parent endpoints are included in this enlargement, so the complement passes both extra tests. The enlargement meets O only in W, proving the claim.

Each branch off p with all its descendants is open and a countable union of second countable pieces, hence hereditarily Lindelöf. On each such part of O take countably many V_i as above covering it, and use for each i the finite cover sets of its W_i with earlier relative closures of V_j removed. This is a locally finite open refinement by the first closure containing a point and the fact V_i misses later sets.

If p belongs to O take a single cover member containing it and apply the claim at p (no graph neighbors) to get a relative closed neighborhood inside that member. Remove this closed neighborhood from all branch refinements and add that one cover member. This ensures local finiteness also at p. Finally a σ-locally finite network would restrict to a countable network on the compact H because locally finite families of nonempty sets there are finite. Its uncountably many pairwise disjoint open branches preclude this.

### A108

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cut-point space](../../../content/properties/cut-point-space.md) · [$G_\delta$ space](../../../content/properties/gdelta-space.md)

**Excluded**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

Let X = R × [0,1], E = R × {0,1}, and I_t = {t} × [0,1]. On E take the split-line order topology refined by allowing deletion of arbitrary sets with Lebesgue-null projection. On each I_t use the interval topology refined by arbitrary null deletions. Declare U open in X exactly when all these traces are open.

These are indeed the induced topologies: extend an open trace on E with appropriate open endpoint strips on each I_t. For a trace on one I_t one may include every other fibre, since omitting any of the two endpoints over t gives an open trace on E. Every countable set is closed, so compact subsets are finite.

Each fibre is connected since two disjoint relatively open pieces covering it would have disjoint ordinary open supports (an open overlap cannot be null), contradicting ordinary connectedness. A clopen set is therefore a union of fibres. Its index set and complement are open for the real topology refined by null deletions, since combining the two endpoint neighbourhoods gives an interval modulo a null set.

That real topology is connected by the same support argument. Thus X is connected. Strict lexicographic rays are open, so deleting any point disconnects X. To check Gδ, the ordinary split line is regular hereditarily Lindelöf: its two halves are copies of the Sorgenfrey line or its reverse, and for half-open intervals countably many ordinary interiors cover their union while uncovered left endpoints form a countable set by disjoint right intervals.

On either the split line or an ordinary interval, a closed set after the indicated refinement is an ordinary closed set plus a small set (null projection or null respectively), since the ordinary open supports have a countable subfamily covering their union. Ordinary closed sets are Gδ by regular hereditary Lindelöfness.

A small set is Gδ in the refinement by taking a null Gδ hull of its projection or itself, pulling back as needed, then deleting the small excess by one open set. Finally E is closed Gδ in X by taking shrinking endpoint strips simultaneously in every fibre. Its open complement is a topological sum of the refined open intervals.

A closed set in X is Gδ by splitting it over these two Gδ pieces. Yet E has no Gδ diagonal. For each proposed open set containing the diagonal choose at each point a basic neighbourhood whose square lies inside it, and select countably many of their ordinary supports covering E. Except for the countably many coordinates of the chosen centres and the null projections deleted, both endpoints over each coordinate lie together in some selected neighbourhood (use convex basic supports with only the centre coordinate possibly split).

Over countably many proposed opens choose a coordinate outside the union of all these exceptions. The two distinct endpoints survive them all.

### B047

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

Let I have size continuum and let X consist of all finite subsets of I. Enumerate the continuum many pairs (C,S) with C countable in I and S finite in C. At each stage choose t outside C and all coordinates used earlier, possible since fewer than continuum have been used. Give X the topology induced by the binary functions on finite sets F given by 1[F intersect C = S] XOR 1[t in F].

These separate any point S from any countable set missing it by taking C to contain all the supports involved. Hence countable sets are closed and X is zero-dimensional Hausdorff. All finite bit patterns occur by setting their t bits in stage order, so X is dense in the binary cube and ccc by the finite delta-system lemma.

X is Lindelöf. Starting with the empty index set, for each finite subset of the countable indices already listed take a basic neighbourhood inside a cover member and list all the countably many indices on which it depends. After omega stages every finite set agrees on the final indices with one of the finite sets treated, so the chosen countably many members cover.

Thus X is paracompact Hausdorff. For any diagonal neighbourhood take an open cover whose squares it contains and an open star-refinement by paracompactness. The union of squares of the refinement has its relational square in the original neighbourhood. Finally each open diagonal neighbourhood contains the squares of a countable basic cover by Lindelöfness. For countably many such neighbourhoods only countably many indices are used altogether, so the empty set and a singleton on a fresh index belong together to the same basic member for each cover. The diagonal cannot be G-delta.

### B085

**Proposed construction.**

**Required**  [Has a countable $k$-network](../../../content/properties/countable-k-network.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Take a Cantor set C and a disjoint countably infinite set D. Nonempty opens have arbitrary open trace on C and cofinite trace on D. This has a countable base using cylinders or the empty trace on C and all cofinite traces on D, hence a countable k-network by compactness. Nonempty opens always intersect, so the space is extremally disconnected.

Deleting D leaves C totally disconnected and points of C have no countable neighbourhood. For each d in D the cover by D and X minus {d} separates d from every point of C in the sense of no common cover member. For distinct d,e use the two complements of their singletons. For C use at level n the cover by its length-n cylinders each augmented by D. The corresponding countably many unions of squares of cover members are open and intersect in precisely the diagonal.

### C044

**Proposed construction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [k-Menger](../../../content/properties/k-menger.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Fix a free ultrafilter p on N. On the tree Y=N^{&lt;ω} take basic neighbourhoods of t consisting of t and all full child cones t⌢i for i in a member of p. Cones and these neighbourhoods are clopen. This countable crowded Hausdorff space has no injective sequence converging to a node, since eventually it must lie in the cone, and the child indices cannot converge to p (omit any repeated value or split distinct values into two infinite sets).

Every compact subset is finite, since countable compact Hausdorff spaces are first countable by separating a point from each other point and using compactness. Let B be the compact split interval, with countable dense D. It has no countable network, since for each split pair the initial ray ending with its lower point needs a network member containing that point inside the ray, distinct for distinct pairs.

Form X from B and clopen copies Y_{n,d} for n in N and d in D. Neighbourhoods on B consist of a relatively open U and all copies with n in P and d in U, for P in p. This is Hausdorff. To separate separated sets, first separate their traces on B by disjoint relative opens using hereditary normality of ordered spaces.

At each point of either trace take a basic neighbourhood within its side's relative open on B that misses the entire opposite set, possible by separatedness. These two families of lifts have disjoint unions, since a copy is included whole and only if its d is in the corresponding relative open. Separate the traces independently on each remaining clopen copy, possible by countability and regularity there.

Every nonempty open set contains a cone in some copy, giving countable π-weight and preventing any compact set from having interior. Projection to N∪{p}, sending B to p and copies to n, is continuous. Its compact images are finite by the same sequence argument. Each fixed level is clopen and a sum of copies, so a compact set meets only finitely many copies there and in finitely many points. Thus B plus successive finite initial parts of the countable complement are cofinal among compact sets. Choosing one member of the nth k-cover containing that nth compactum proves k-Menger. B prevents cosmicity.

### C096

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Homogeneous](../../../content/properties/homogeneous.md)

**Excluded**  [Small diagonal](../../../content/properties/small-diagonal.md)

Use a tree with one parent and children labelled by R at every vertex, all parent rays eventually merging. Take a doubly infinite spine with forward child 0 and attach full descendant trees at unused slots. An open set must at each included vertex contain every child except for a set of labels with countable ordinary closure.

This exception ideal is invariant under finite permutations. Matching two parent rays and then all descendant trees, using at most a transposition at each ancestor to match the next ray vertex, gives homogeneity. Descendant cones including the root are clopen and separate points. Every open cover has a disjoint open refinement: first partition into the cone of a fixed spine point and the successive differences of cones of its ancestors.

Within each piece take its root and a cover member containing it. Keep the points reached inside that piece by a path from its root entirely in the chosen member. This is open by the child rule, and the rest splits into the cones rooted at the first omitted children along paths. Repeat there. Each vertex lies at finite depth within its initial piece so is covered.

Thus we have point-star refinement and T1. For tightness the points in the closure of countable subsets of a fixed D form a closed set: if a vertex has children in this set whose labels have uncountable closure, choose countably many of those labels with the same closure by ordinary separability of subspaces of R.

The union of their countable witnesses has the vertex in its closure by the child rule. This is exactly the closure criterion since the complement must be open. A compact set meets only finitely many immediate child cones of any vertex. Otherwise take infinitely many of those labels with countable closure (a convergent sequence or one escaping to infinity).

The union of those cones is clopen by the exception rule, and they have no finite subcover of the compact set's trace there. Within each spine cone only finitely many paths per finite level can thus meet a compact set, so the latter is countable by the countable spine. Nor can a sequence of distinct points converge: at a candidate limit restrict to its cone, avoid any one child cone, and if infinitely many child cones occur exclude an infinite set of their labels as above.

An infinite countable compact Hausdorff space would have such a sequence, since countably many other points give countable pseudocharacter, hence first countability by compactness. Thus the space is anticompact. The pairs of one fixed vertex with its children witness failure of small diagonal, since every uncountable subfamily accumulates at the corresponding diagonal point.

### C108

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Let C=2^N. At x take a free ultrafilter p_x on N and basic neighbourhoods {x} ∪ ⋃_{n∈P} A_n(x), P∈p_x, where A_n(x) is the ordinary clopen annulus of first difference at n. These neighbourhoods are clopen and refine the ordinary topology. We choose filters making X^N Lindelöf by requiring, for every nonempty ordinary closed F⊂C^N, a t∈F such that each new basic product neighbourhood of t contains a nonempty relatively ordinary open part of F.

There are continuum many requirements. At each stage fewer than continuum many coordinate values have assigned filters. For F with an isolated point take it as t. Otherwise let L be the countable set of values taken constantly on a nonempty relatively open subset by any coordinate map. On a dense Gδ G of F, equality of two coordinates at a point persists locally, and equality to any given value of L also persists locally: omit the boundaries of the countably many corresponding closed sets.

Choose t∈G with all its non-locally-constant coordinate values fresh. Here is the fusion detail. For every i,j the relation s_i=u_j with s_i outside L is meagre on F², since the interior of the closed equality set consists of pairs with a locally constant value. Build a Cantor set in G with all distinct pairs avoiding those relations by recursively splitting into disjoint relatively open pieces with nested closures and diameters tending to zero.

At each finite level choose one point in each new piece simultaneously satisfying the first finitely many dense open conditions on points and ordered pairs, possible by density in the finite product since coordinate projections onto distinct factors are open. Shrink the pieces with closures preserving these conditions.

The resulting continuum of candidates have pairwise disjoint nonconstant coordinate values, so one avoids the old values. Choose t^m→t in F with t^m_i≠t_i for each non-locally-constant coordinate i≤m. Such choices are possible since its fiber is closed nowhere dense by t_i outside L. Fix a free ultrafilter on the m's.

For each such i let p_{t_i} be its image under first difference of t^m_i from t_i (ignore finitely many undefined terms). This is free and consistent for equal t_i by local persistence of equalities. For any basic product neighbourhood of t an ultrafilter-large set of m satisfies all the finitely many annular tests, and locally constant coordinates are fixed on F near t^m for all large m.

Hence the neighbourhood has the required relative interior. Finish the recursion with arbitrary filters at unused values. Given a cover of X^N, the union of ordinary opens countably coverable by its members is itself countably coverable by ordinary second countability. Its closed complement, if nonempty, would have a relatively open part in one member by the requirement, enlarging that union.

Thus X^N is Lindelöf. X is Lindelöf as an image and has a clopen base. For disjoint closed sets refine the two complementary opens by a countable clopen cover, disjoint it by successive differences and group the pieces to separate with empty partition, proving weak infinite dimensionality. Points are Gδ.

No injective sequence converges, since the first-difference indices would converge to a free ultrafilter (omit a repeated value or split distinct values). Compact subsets embed in ordinary C and so are finite. A countable network would force countability: finite intersections of members containing each x must include a finite one, else successive distinct choices would converge to x. Hence the space is not cosmic.

### D116

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Let V be the countably infinite direct sum of binary two-element groups, embedded in the binary cube on a vector-space basis of its algebraic dual by evaluation. The dual has dimension continuum by cardinality, and the image is dense since finitely many independent functionals prescribe arbitrary bits.

No injective sequence in V converges even in the cube: pass to a linearly independent subsequence and assign it alternating values by a linear functional, a finite combination of coordinate functionals. Put C = V × 2^ω in the compact cube B = 2^𝔠 × 2^ω. Choose countably many pairs (a_n,b_n) dense in B² whose individual endpoints are all distinct and have first projections outside V.

To see this, index the coordinates of B² by distinct members of a basis of the dual of another copy of V, arranging each of the two coordinate blocks to separate that copy. This is possible by taking two disjoint countable independent families each separating the copy (enumerate its nonzero elements and for each pick a new functional with value one on it outside the finite span already chosen, twice), then extending to a basis and splitting the remaining basis equally.

Evaluation gives countably many dense pairs with injective projections. Translate the two blocks by constants in B, avoiding countably many forbidden first coordinates in succession, so the projections miss V and there are no coincidences across blocks. Adjoin one point p_n to C per pair, with C open and basic neighborhoods consisting of p_n together with C intersected with an open neighborhood of both endpoints in B.

These form a base. Each nonempty open meets C in a nonempty open trace. Given two such traces, some pair has its endpoints respectively inside the corresponding ambient opens, so the associated p_n is in both closures by density of C. The space has countable closed pseudocharacter: disjoint closed neighborhoods in B separate each singleton or endpoint pair from every other such finite set.

For a fixed point, countably many open neighborhoods with closures avoiding each of the other endpoint pairs can be chosen. Within C one additionally avoids each of the countably many compact slices {v} × 2^ω not containing the point by one ambient closure at a time, and on its own slice uses ordinary countable closed pseudocharacter.

These ambient bounds control the new closures directly by the neighborhood definition. Now compact K meets the closed discrete added points in a finite set. The union of K intersected with C and the corresponding finite endpoint pairs is compact in B: pull an open cover back to C and use finitely many cover members at each pair to obtain a neighborhood at that point, then apply compactness of K.

Its first projection is countable compact Hausdorff, hence if infinite has an injective convergent sequence (all points Gδ and thus first countable), impossible since all but finitely many terms are in V. Hence K lies in finitely many compact slices and finitely many added points. Enumerating these gives an increasing cofinal compact exhaustion, so taking a cover member containing the nth compact at turn n proves k-Rothberger. Each nonempty open contains an uncountable trace on a Cantor slice, ruling out local countability.

### E038

**Proposed construction.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Use Moore's oscillation theorem for the L-space, in the following standard form. Fix rationally independent circle rotations z_alpha (together with 1 in real representatives). There are values w(beta,alpha) in the additive circle for alpha below beta such that given uncountable families of pairwise disjoint l-sets a and pairwise disjoint k-sets b of countable ordinals, and a positive integer M, there are a and b_0,...,b_{M-1} with max a below min b_m and w(b_m(j),a(i)) = w(b_0(j),a(i)) + m z_{a(i)} for all i,j,m, indexing the sets increasingly.

These are the rotations by oscillation counts plus one in Moore's construction. Let H be the countable discrete Boolean group of finite subsets of the naturals under symmetric difference. Enumerate all locally constant maps from the binary Cantor set to H in a sequence h_n, n at least one, each recurrent infinitely often.

There are only countably many by compactness. Define g(r,t)=h_n(r) on the circle intervals 1/(n+1) &lt; t &lt; 1/n, assigning arbitrary values on endpoints. The following uniform observation is crucial. Restrict r_1,...,r_k to prescribed pairwise disjoint Cantor cylinders, and fix v in H. For any circle shifts s_j the function t mapped to the sum of g(r_j,t+s_j) takes the value v on an open arc of length bounded below by a positive constant independent of the r_j and s_j.

Indeed, let t approach minus s_1 from the right. All terms with s_j different from s_1 become constant on a sufficiently short right interval, since the breakpoints accumulate only at zero. For the terms with equal shift choose any sufficiently large n realizing the required sum, by prescribing the h_n values at the distinct labels separately.

At an interior point avoiding every breakpoint this works on a small arc and for all nearby shift and label parameters, by local constancy. Compactness of the parameter product yields a uniform positive bound. Now assign distinct Cantor labels r_beta to the countable ordinals, and let G be the Boolean group of finite subsets of omega-one.

For each alpha map G homomorphically to H by sending the generators beta at most alpha to distinct basis vectors and sending beta above alpha to g(r_beta,w(beta,alpha)). Use the topology induced by all these maps. Every countable subgroup is discrete and closed, since a sufficiently high coordinate is injective on its supports together with those of any one exterior point.

Thus all countable sets are closed discrete, and this is an uncountable Hausdorff zero-dimensional topological group. To see hereditary Lindelöfness suppose there is an uncountable right-separated sequence with separating basic cylinders. Thin the supports to a delta-system and translate away the common root, so the supports are pairwise disjoint k-sets with k positive.

Thin also so their increasingly listed labels lie in fixed pairwise disjoint cylinders, possible by countability of finite lists of cylinders. Thin the coordinate sets of the separating cylinders to another delta-system, with fixed values on the root and a fixed list of required values in H on the increasingly listed disjoint l-element petals.

Empty petals are impossible. Thin further so all coordinates in a later petal exceed all ordinals in earlier supports, and all later supports are above earlier petals, by pairwise disjointness. For each petal a, independence gives a finite initial segment of the simultaneous rotations by the z_{a(i)} meeting every product of arcs of the uniformly positive lengths just obtained for the required values, by Kronecker density and compactness.

Thin to one common segment length M. Apply the oscillation theorem to the petals of one uncountable subsequence and the supports of a disjoint uncountable subsequence. Each selected support must be later than the selected petal. The shifts for coordinate i are the initial values w(b_0(j),a(i)). The changing labels at b_m(j) need attention.

To make the same arc work throughout, use the finite open parameter cover from compactness in the uniform observation and a Lebesgue number for it, for each of the finitely many targets. Before applying the oscillation theorem thin the supports once more so the label tuples all lie in the same sufficiently small product of subcylinders.

For fixed shifts the entire collection of parameter tuples then lies in a single cover member for each target. Hence there is a fixed arc per coordinate, simultaneously applicable to every b_m. Some m below M hits all those arcs. The corresponding group element satisfies the petal and root constraints, contradicting right separation.

Such a sequence would arise from any subspace cover without a countable subcover by successively avoiding earlier choices. Thus G is hereditarily Lindelöf, which implies the almost version. A countable network would give a countable dense set, impossible. Translations swap pairs. Countable clopen refinements disjointify by subtracting earlier sets, so every disjoint closed pair can be separated by a clopen partition and all the partition sets in the dimension test can be empty.

### E094

**Proposed construction.**

**Required**  [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

Use Moore's oscillation construction for the L-space. I use its basic simultaneous approximation theorem. There are circle values w(beta,xi) for xi &lt; beta &lt; omega-one such that, for any uncountable pairwise disjoint family of k-element coordinate sets and any uncountable set of row ordinals, one can find a coordinate set a and a row beta above it with w(beta,a(i)) in arbitrarily prescribed nonempty open arcs for all i &lt; k.

This is the single-row case of the oscillation theorem, using the independent circle rotations. Also only countably many distinct initial restrictions to xi &lt; delta occur among beta at least delta, for each countable delta. To recall the latter fact, the standard values are z_xi to the power osc(xi,beta)+1, with oscillation computed by comparing the coherent finite-to-one functions e_xi and e_beta along the finite lower trace L(xi,beta).

At a limit delta and beta above it, sufficiently near delta from below the trace is the ordered concatenation of L(delta,beta) and L(xi,delta), by stabilization of the finite walk to delta and the cofinal growth of the minimum lower trace to delta. There are countably many choices for the first finite trace and for e_beta restricted to delta since this differs only finitely from e_delta.

These determine the oscillation values on that final segment. The rest is countable by induction on delta, allowing countably many cutoffs. At successor stages one adds just one coordinate with countably many possible powers. These are the ordinary lower-triangle values of Moore's construction. Fill in all remaining entries xi at least beta of each row arbitrarily as specified below, and give the resulting set of rows the subspace topology of the circle cube.

The space is hereditarily Lindelöf. Otherwise an uncountable right-separated sequence exists by successively choosing points outside the earlier members of a cover without countable subcover. Choose separating basic cylinders for its terms and thin to a delta-system of finite supports with the same restrictions on the root and the same ordered list of arcs on the petals, using a countable arc base.

If petals are empty this is impossible. Otherwise thin so each next row ordinal is larger than all earlier petal coordinates and each new petal lies above all earlier row ordinals, possible by disjointness. The approximation theorem applied to the petals and rows gives a hit, but could a row hit its own petal?

To preclude this, use the petals of one uncountable subsequence and rows of a disjoint uncountable subsequence. The hit must then be by a later row, a contradiction. Use distinct reserved columns xi at least delta, one for each pair (delta,beta) with beta below the countable ordinal delta, to isolate row beta among the first delta rows, by giving it value 1 and the other early rows value -1.

Such reservations can be made recursively with unboundedly many columns left aside. Hence every countable subset is closed and discrete by applying the reservation also to a proposed exterior point. Every countable set of coordinates has only countably many row patterns, by boundedness and the initial restriction property.

Every continuous map into a second countable metric space depends on countably many coordinates. For each inverse image of a base open use hereditary Lindelöfness to cover it by countably many subordinate cylinders, and collect their coordinates. Thus all such maps have countable range. Regularity and hereditary Lindelöfness imply normality and every open set is a countable union of closed sets by shrinking, so this is perfectly normal.

Countable images are sigma-compact, and there is no injective convergent sequence by discreteness of countable sets. A subspace with a countable k-network has a countable network by the singleton compact test and is therefore separable, hence countable since every countable set is closed. If every point had such a neighbourhood the Lindelöf space would be countable, contrary to the distinct omega-one rows.

Related arguments include [E016](compacta.md#e016).

### F008

**Proposed construction.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Menger](../../../content/properties/menger.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Pointed contractions at every point](../../../content/properties/pointed-contractions.md)

Let G be the positive integers with basic sets of positive integers congruent to a modulo m, with gcd(a,m)=1. Intersections through a point admit a basic refinement using the lcm, and different points can be separated using a large prime. Every multiple of m lies in the closure of this basic set, since any basic modulus at such a multiple is coprime to m, so the two congruences can be solved simultaneously.

Thus finitely many nonempty opens have intersecting closures. In G^N take the subspace of all eventually 1 sequences together with {1,2}^N. The former is countable and the latter uncountable compact, so this is Menger by covering successive compact pieces from successive covers. For finitely many basic cylinders choose in each restricted coordinate a common multiple of the moduli, and put 1 elsewhere.

This point is in all their relative closures, since any finite further restrictions around it can be met separately in each coordinate by an eventually 1 sequence. This proves superconnectedness. It is first countable Hausdorff, so a countable local base at each point has closures intersecting only there. All paths are constant, since every coordinate path has countable compact Hausdorff connected image, hence singleton by separation with real functions. A contraction would supply paths between distinct points.

### F025

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Hurewicz](../../../content/properties/hurewicz.md)

**Excluded**  [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

Use Moore's oscillation theorem for the L-space construction. I use the following form. There are integers o(α,β)≥0 for α&lt;β&lt;ω₁ such that for uncountable pairwise disjoint k-element blocks A and an uncountable set B of ordinals, for every positive N some a∈A and β_0,...,β_{N−1}∈B above a satisfy o(ξ,β_j)=o(ξ,β_0)+j for all ξ∈a.

For each countable δ the vectors (o(ξ,β))_{ξ&lt;δ}, β≥δ, have only countably many values. The latter fact also follows directly for Moore's oscillation from the coherent integer functions e_β and lower traces L(ξ,β). By coherence e_β restricted to δ has only countably many possibilities. For limit δ and each β&gt;δ, on a tail below δ the lower trace is the concatenation of L(δ,β) and L(ξ,δ), by the lower trace concatenation law and min L(ξ,δ) tending to δ.

Thus the oscillation counts comparing e_ξ and e_β there are determined by countable data (the cutoff, finite prefix and e_β restricted to δ). Induct on δ for the earlier segment, with successor steps adding one integer. For each ξ&lt;ω₁ choose a family T_ξ of real frequencies, disjoint and jointly linearly independent together with 1 over the rationals, such that for every sequence of distinct integers m_j some t∈T_ξ has exp(2πi m_j t) not converging to 1.

Indeed for a given sequence almost every t works on [0,1]. On a measurable exceptional set of positive measure dominated convergence would contradict the Riemann–Lebesgue lemma applied to its indicator. Recursively meet the continuum many requirements, excluding the span of the fewer than continuum previous choices.

Give the ξth copy of ℤ the topology induced by all these characters for t∈T_ξ. It is completely regular Hausdorff and convergent sequences are eventually constant by the frequency requirement. In their product take X={x_β : β&lt;ω₁ a successor}, where x_β(ξ)=1+o(ξ,β) for ξ&lt;β and 0 otherwise. Convergence to x_β forces eventual agreement at β and β−1, hence eventual equality.

I claim hereditary Lindelöfness. Otherwise an open cover of a subspace with no countable subcover yields an ω₁-long sequence of distinct points with basic neighbourhoods excluding all later points. Thin the finite coordinate supports together with their point indices to a Δ-system with disjoint increasing tails containing the respective point indices.

Thin again so root coordinate values agree, and the tail lengths, numbers of frequency tests per position and a common positive lower bound for their arc tolerances are fixed. For each such tail the vector of its finitely many frequencies has dense integer orbit on its finite torus by Kronecker's theorem.

By compactness some finite initial segment is a net fine enough that any translate hits the required product of arcs. Thin again to a common length N. Apply the oscillation theorem to these tails and the remaining successor indices. The selected later points have character vectors on that tail forming such a translate, since every integer coordinate there advances by j.

One later point consequently belongs to the earlier basic neighbourhood, a contradiction. Thus X is regular hereditarily Lindelöf, hence hereditarily normal. Each singleton has countable closed pseudocharacter by covering its complement by countably many open sets whose closures miss it and shrinking neighbourhoods of the point away from those sets.

Any infinite compact subset would then be first countable by compactness and have an injective convergent sequence, so X is anticompact. Every countable coordinate projection has countable image by the initial-segment property. For a sequence of open covers take a countable basic subcover refining each.

All involve together countably many coordinates, so enumerate their joint projection and cover the first n values at stage n with finitely many members of the original cover. This gives eventual coverage, with infinitely many distinct unions when no cover admits a finite subcover. Finally even a Gδ-diagonal would yield a countable family of basic opens separating points.

For each diagonal neighbourhood take a countable cover by basic sets whose squares lie in it. The union of the coordinate supports would give an injective countable coordinate projection of uncountable X, impossible. In particular the diagonal is not regular Gδ.

## Proposed obstructions

### D050

**Proposed obstruction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md)

Suppose there is a nonsingleton connected open set C. Normal Hausdorff separation gives a continuous real f nonconstant on C. On C some x is not a point of local constancy, since otherwise all fibres would be open there. Write t=f(x). For the levels S={t} ∪ {t±1/n : n≥1}, let H consist of the points of f⁻¹(S) where f is not locally constant.

It is closed because S is closed and the locally constant locus is open. H has empty interior, since a nonempty open subset would contain a nonempty connected open set with image contained in S, forcing constancy there. Every connected open neighbourhood of x inside C has interval image containing t and another value.

It meets a level t±1/n strictly between those values, and in that neighbourhood the corresponding nonempty proper closed fibre cannot be open by connectedness. A boundary point therefore belongs to H and differs from x. Local connectedness now shows H minus {x} is nowhere dense and not closed, contrary to nodec. Thus all connected open sets have at most one point. Local connectedness gives discreteness and countable closed pseudocharacter.

### D094

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

Strong KC implies T₁ and collectionwise normality implies normality, so the space is functionally Hausdorff. Basic disconnectedness implies the F condition since the open closure of one cozero set misses the other and therefore its closure. In a functionally Hausdorff F-space with countable strong fan tightness no two disjoint subsets of the punctured space at x can both accumulate at x.

Otherwise take countable subwitnesses A,B by the constant sequence version of tightness. By summing bounded nonnegative separating functions with summable positive coefficients obtain a continuous f vanishing at x and positive on A union B. For every n≥1 each of A and B restricted to 0&lt;f&lt;1/n still has x in its closure.

Apply strong fan tightness separately to get selections D,E with x in both closures and only finitely many selected points where f≥ε for any ε&gt;0. The countable selected union can be separated by a continuous map to a metric space, using f and countably many pair-separating functions. In the region where the first coordinate is positive its image is closed discrete, since locally only finitely many selected points occur.

Thus D and E have disjoint open neighbourhoods in the metric target (separate their images within that open region). Their preimages are disjoint cozero sets with x in both closures, impossible. Consequently each nonisolated point has a countable neighbourhood. Indeed take a countable punctured closure witness and the remaining punctured complement cannot accumulate there.

Every compact subset of a countable neighbourhood is countable compact Hausdorff, hence metrizable (use countably many pair-separating functions and compactness). An infinite one would have an injective convergent sequence, whose alternate terms contradict the punctured closure property. Thus each such neighbourhood has the countable singleton k-network.

Related arguments include [D037](sequences.md#d037).

### F054

**Proposed obstruction.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md)

**A simpler obstruction, supplied separately in the discussion.** Regularity, $T_1$ and a local countable network suffice. Given $x$ choose a neighbourhood $U$ with a countable network and an open $V$ with $x\in V\subseteq\overline V\subseteq U$. Then $\overline V\setminus\{x\}$ is Lindelöf, since a countable network restricts to any subspace. For $y$ in this punctured closure, choose disjoint open neighbourhoods of $x$ and $y$. The complement of the closure of the one about $x$ contains $y$. A countable subcover gives open neighbourhoods $W_n$ of $x$ with
$$
\{x\}=\overline V\cap\bigcap_n\overline{W_n}.
$$
If the punctured closure is empty, $\overline V$ alone suffices. Constant sequences show that sequential discreteness implies $T_1$. Collectionwise normality then supplies regularity.

For the two corresponding library arguments, first use Hausdorffness to get [a $G_\delta$ at each point](../../../content/theorems/locally-hausdorff-locally-countable-network-implies-gdelta-points.md). Then [shrink the open neighbourhoods by regularity](../../../content/theorems/regular-t1-gdelta-points-imply-countable-closed-pseudocharacter.md).

**Earlier argument**

Sequential discreteness forces T₁ by applying it to constant sequences. Collectionwise normality separates disjoint closed pairs, so gives regularity here. In a countable-network neighborhood of x, the network members missing x cover all other points, by T₁. To use open complements, first take closures in that neighborhood of these network members, retaining only those whose closures miss x.

They still cover every other point by regularity. Thus x is relatively Gδ and hence Gδ in X by intersecting the ambient open representatives with the interior of the neighborhood. Regularity shrinks each of these countably many opens to a neighborhood with closure inside it.

## Partial results and failed approaches

### A051

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Regular](../../../content/properties/regular.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread.

The dyadic map gives an injective continuous map into Cantor space. Disjoint cozeros have disjoint clopen closures, hence disjoint zero-set supersets. No countable subset is dense since one can surround its points by clopens of total measure less than 1/2 and take the complement of their join. A countable network would give separability. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A030](game.md#a030), [A031](selection.md#a031), [A067](symmetry.md#a067), [A079](selection.md#a079), [A099](disconnection.md#a099).

### A054

**Partial result or failed approach.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Under CH let K be the Stone space of the complete regular-open algebra of Cantor space. This compact crowded extremally disconnected space has a countable π-base from cylinders. Every closed nowhere dense set is contained in the complement of a dense union of those cylinders, so list such forbidden sets in ω₁ stages.

Choose one point per stage avoiding all earlier forbidden sets while visiting each cylinder uncountably often, by Baire category. The dense X retains extremal disconnectedness and countable π-weight. A countable subunion dense in any open union leaves only countably many uncovered boundary points, so X is hereditarily Lindelöf.

Thus all subspaces are regular Lindelöf, hence collectionwise normal, and countably compact subspaces are compact and closed. Hausdorff extremal disconnectedness precludes an injective convergent sequence (take disjoint open neighborhoods of a subsequence then unite alternate sides). A countable network would, after removing the countably many points on the boundaries of the closures of all network members, give a countable base on the uncountable remainder by taking interiors of those closures and using regularity.

This forces an injective convergent sequence. The CH construction does not supply either a ZFC example or an opposite consistency argument.

### A069

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal](../../../content/properties/normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Submetrizable](../../../content/properties/submetrizable.md)

Strong KC makes the space T1, hence normal Hausdorff. Basic disconnectedness and strong fan tightness force the nonisolated set D to be closed discrete. Indeed if x accumulates other nonisolated points, first get countably many of them accumulating at x, then select from decreasing clopen neighborhoods excluding successive finite prefixes.

The selected set still accumulates at x and has finitely many points per successive clopen annulus, giving disjoint clopen neighborhoods V_i for its distinct points b_i. The unions of the punctured V_i over tails accumulate at x; selecting again gives a set accumulating at x but finite in each V_i. Separate those finite sets and b_i in each V_i by disjoint clopens.

This gives disjoint cozero sets with intersecting closures, impossible. Each d in D has a countable clopen neighborhood meeting D only in d by closing countably many isolated points accumulating there inside a small clopen. Disjoint open expansions of D would therefore give a sum of countable blocks and isolated points, hence a coarser metric. I cannot infer such expansions from normality, construct a different global metric injection, or establish consistency of a counterexample.

### A103

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Punctiform](../../../content/properties/punctiform.md) · [strategically Menger](../../../content/properties/strategically-menger.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

A conditional example uses a free selective ultrafilter p on N, available under CH. Take countably many copies of a compact zero-dimensional first countable homogeneous non-second-countable K such as the split circle (each circle point replaced by an adjacent ordered pair, with circular intervals). The split circle has clopen arc bases and rotations and order reversals act transitively, with arbitrarily small clopen split intervals mutually homeomorphic.

Its uncountably many jumps preclude a countable base. Make the proper closed sets those closed on every copy with support outside p, meaning supported on a p-small set of indices. This is hyperconnected, hence basically disconnected, and a union of countably many compact copies, hence strategically Menger.

It has no countable network since a compact Hausdorff space with countable network is metrizable. Any infinite collection of rows has an infinite p-small subcollection, so a compact subset can meet only finitely many rows by taking a closed discrete partial transversal; on finitely many rows the topology is the ordinary sum and is punctiform.

Open sets permit swapping disjoint homeomorphic clopen subintervals around two points within the affected rows, fixing everything else; modifying finitely many rows this way preserves the ideal topology. At x a set accumulates if its trace in x's row accumulates ordinarily or if it meets p-many rows.

Infinitely many ordinary cases suffice by first countability. Otherwise from the remaining sequence of p-large supports choose indices whose range belongs to p by selectivity (take a p-large pseudointersection and thin it to enumerate beyond the respective finite exceptions), choosing points in those rows. I do not know how to eliminate the ultrafilter hypothesis or deduce a consistency obstruction for all such spaces.

### B112

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Zero-dimensionality and Gδ points give regular Hausdorff separation. Groupability gives countable ω-subcovers, hence Lindelöfness by taking finite unions from a cover with no finite subcover. A countable example would be cosmic. An uncountable one must have no injective convergent sequence. With a clopen base, a subsequence of such a sequence could be placed in pairwise disjoint clopens avoiding the limit.

Even and odd unions are disjoint cozero sets by summing small clopen indicators, so basic disconnectedness forces disjoint closures, impossible. The usual Lindelöf P-space examples evade sequences but the points condition would then make them discrete. I cannot turn the global groupable selection into enough local control of accumulating subsets to force a countable network.

### C042

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [F-space](../../../content/properties/f-space.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

In this normal Hausdorff F-space every compact subspace must be finite: an infinite compact Hausdorff subspace with Gδ points is first countable and gives a convergent injective sequence, whose alternating tails can be enclosed in disjoint cozero sets contradicting the F property. Hence any example must be uncountable to fail cosmicity and anticompact. I cannot arrange such F-space neighbourhoods while preserving simultaneous eventual cover selections on all finite powers.

### C066

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

Assuming CH take an uncountable dense Luzin set L in Cantor space meeting every nonempty open uncountably, built by avoiding all previously listed meagre sets at each countable stage. Select one lift over each member in the Stone space of the regular-open algebra of Cantor space, using the ordinary-clopen restriction map.

The selected space X is dense and extremally disconnected, so disjoint cozeros have disjoint clopen closures. Projection gives a Gδ diagonal. Basic clopens [U] contain all lifts over U and project inside cl U. Thus every open subspace is Lindelöf by refining to such clopens and taking countably many ordinary U with the same union.

Missed points project into the nowhere dense boundary and are countable. This gives hereditary collectionwise normality by hereditary Lindelöfness and regularity. For every A choose countably many members with projections dense in the ordinary closure of the projection of A, and add all members projecting to its boundary, again countable.

These are dense in A since above the interior every basic clopen around a point meets that interior on an ordinary open. Thus countable tightness holds. A countable network on a neighbourhood would give one on an uncountable basic open inside. Choose a point there projecting outside the boundaries of the ordinary closures of all projected network members, possible by Luzin.

Whenever a network member contains this point, its projected closure contains the projected point in its ordinary interior. But split successively shrinking ordinary clopen shells around that projected point alternately into two regular opens with complementary algebra elements. The lift chooses one of them. A network member inside this chosen clopen containing the lift would project into the corresponding closed side, which does not contain the projected point in its interior. This is a contradiction. I lack either a ZFC replacement for the Luzin set or a proof of consistency of nonexistence.

### D034

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Monotone normality gives regular Hausdorff separation. In an F-space with that separation an injective convergent sequence is impossible, since disjoint cozero neighbourhoods of an appropriate subsequence can be divided into even and odd unions, both cozero and with the same limit in their closures. Thus there is no copy of a stationary subset of a regular uncountable cardinal: such a subset need not meet ordinals of countable cofinality, but it could have points of uncountable cofinality approached from below, incompatible with Gδ points.

More precisely stationarity meets the club of limit points of the subset, and at such a member either cofinality is countable giving a sequence, or the singleton is not Gδ. The Balogh–Rudin characterization then gives paracompactness. A locally finite refinement and a countable subfamily with dense union reduce to Lindelöfness (each chosen set need not itself meet only countably many other sets, but refine by a star refinement of the cover of neighbourhoods meeting finitely many sets, or use a σ-discrete refinement and check each discrete family).

I do not have a countability argument from the resulting covering and monotone separation properties or an uncountable example.

### D038

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Cozero complemented](../../../content/properties/cozero-complemented.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

For a monotonically normal separable space with no injective convergent sequence I get a countable network. Shrink μ inside its argument. With D countable dense and F a finite subset, intersect all V for which F lies in some μ(y,V). For x in U one such intersection from F inside D intersect μ(x,U) must contain x, else exhaust that trace by finite F_n and take witnesses μ(y_n,V_n) containing F_n with x outside V_n.

They eventually meet every μ(x,W) by density, forcing y_n→x. The resulting network sits inside the corresponding U. Thus a candidate must be nonseparable. A one-point extension of uncountably many isolated points by complements of a countable-set ideal generated by a maximal almost disjoint family gives tightness and no infinite compacta, but fails cozero complementation.

A countable positive set of isolated points is cozero and accumulates at the added point. A complementing cozero would have to contain all remaining isolated points yet omit the added point, impossible since every cozero omitting that point is countable by taking countably many closed levels. I do not know how to distribute the accumulation among many nonisolated points or deduce separability in general.

### E017

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Countable extent](../../../content/properties/countable-extent.md) · [F-space](../../../content/properties/f-space.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

I obtain an example assuming CH. In ordinary Cantor space C choose a dense Luzin set L of size continuum, meeting each nowhere dense set countably, by enumerating closed nowhere dense sets in length omega-one and at each stage avoiding the countably many earlier sets and points, adding a countable dense set as well.

Use the Stone space K of the complete Boolean algebra of regular open sets of C. Its clopen cylinders record membership of a regular open in the ultrafilter. It is extremally disconnected since the closure of a union of cylinders is the cylinder of the Boolean join. Restriction to ordinary clopens maps K onto C, and a cylinder for U contains all fibres over U and projects into the ordinary closure of U.

Choose one ultrafilter over each x in L, or two as specified below, obtaining a dense subspace X of K. Consequently X is extremally disconnected (disjoint relatively open sets lift to disjoint opens by density) and has a countable pi-base from the ordinary cylinders. Every open set of X contains all the chosen points over some ordinary open O, with all other points of the open set projecting into the boundary of O.

Indeed take O to be the union of the regular opens for its constituent cylinders. For an arbitrary family of opens take the corresponding union of ordinary opens. Countably many cover that ordinary union by second countability, and only countably many points over its boundary remain. Thus X is hereditarily Lindelöf, hence hereditarily paracompact, hereditarily collectionwise normal and perfectly normal by regularity.

Singletons are G-deltas and admit countable closed pseudocharacter. A countably compact subspace is Lindelöf and thus compact, and is metrizable by the compact-to-Hausdorff projection when there is just one lift, or first countable by compactness and G-delta points in general. It is finite since no Hausdorff extremally disconnected regular space has an injective convergent sequence (extract terms in disjoint open annuli about the limit and separate the even and odd unions).

Choose two lifts for every x, one containing the union of the even first-difference shells about x and the other containing the odd union. The two regular opens are Boolean complements with boundary just x, so such lifts exist. To obtain failure of delta use two disjoint copies of the one-lift space, choosing the even lift in the first and the odd in the second rather than putting both in the same summand.

Then the pairs of matched points in the product of the two summands are closed and discrete by equal projection and the even-odd separation. Thus the square is not Lindelöf. Delta would imply that every omega-cover has a countable omega-subcover, since the sets each of whose finite subsets are covered within one member of some fixed countable subfamily (allowed to depend on the set) form a family closed under sequential lower limits, by taking the union of the countably many subfamilies.

This implies Lindelöfness of the square. For any open cover of the square take all open U with U squared covered by finitely many members. They cover every finite set in one member by intersecting suitably small rectangles at the finitely many pairs. Either U can be the whole space or use the countable omega-subcover. My construction depends on CH and I lack the opposite consistency direction.

Related arguments include [E010](compacta.md#e010), [E018](diagonal.md#e018), [E024](disconnection.md#e024), [E058](game.md#e058).

### E018

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Countable extent](../../../content/properties/countable-extent.md) · [F-space](../../../content/properties/f-space.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

**Excluded**  [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md)

I obtain an example assuming CH. In ordinary Cantor space C choose a dense Luzin set L of size continuum, meeting each nowhere dense set countably, by enumerating closed nowhere dense sets in length omega-one and at each stage avoiding the countably many earlier sets and points, adding a countable dense set as well.

Use the Stone space K of the complete Boolean algebra of regular open sets of C. Its clopen cylinders record membership of a regular open in the ultrafilter. It is extremally disconnected since the closure of a union of cylinders is the cylinder of the Boolean join. Restriction to ordinary clopens maps K onto C, and a cylinder for U contains all fibres over U and projects into the ordinary closure of U.

Choose one ultrafilter over each x in L, or two as specified below, obtaining a dense subspace X of K. Consequently X is extremally disconnected (disjoint relatively open sets lift to disjoint opens by density) and has a countable pi-base from the ordinary cylinders. Every open set of X contains all the chosen points over some ordinary open O, with all other points of the open set projecting into the boundary of O.

Indeed take O to be the union of the regular opens for its constituent cylinders. For an arbitrary family of opens take the corresponding union of ordinary opens. Countably many cover that ordinary union by second countability, and only countably many points over its boundary remain. Thus X is hereditarily Lindelöf, hence hereditarily paracompact, hereditarily collectionwise normal and perfectly normal by regularity.

Singletons are G-deltas and admit countable closed pseudocharacter. A countably compact subspace is Lindelöf and thus compact, and is metrizable by the compact-to-Hausdorff projection when there is just one lift, or first countable by compactness and G-delta points in general. It is finite since no Hausdorff extremally disconnected regular space has an injective convergent sequence (extract terms in disjoint open annuli about the limit and separate the even and odd unions).

Choose two lifts for every x, one containing the union of the even first-difference shells about x and the other containing the odd union. The two regular opens are Boolean complements with boundary just x, so such lifts exist. The off-diagonal pairs in a common fibre are a closed subset of the deleted square by continuity of projection to C.

They form an uncountable discrete subspace, since the even and odd cylinders in the appropriate order distinguish each pair from every other such pair. This prevents Lindelöfness. I cannot settle existence without the extra assumption or prove consistent nonexistence.

Related arguments include [E010](compacta.md#e010), [E017](diagonal.md#e017), [E024](disconnection.md#e024), [E058](game.md#e058).

### E057

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

Compression and sequential discreteness make compact subsets finite, since a compact subset maps homeomorphically to a metric compactum. Thus a countable k-network here amounts to a countable network. Refining a metric space by deleting countable sets would eliminate sequences and obstruct countable networks, but this fails regularity near a removed countable dense set. The standard one-point ultrafilter example has a countable network. I cannot produce the needed uncountable local obstruction while keeping complete normality and the countable power Lindelöf.

### E104

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Cozero complemented](../../../content/properties/cozero-complemented.md) · [Hurewicz](../../../content/properties/hurewicz.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

A conditional example uses CH. In ordinary Cantor space with fair product measure choose an uncountable set S meeting each null Borel set countably, by enumerating those sets in length omega-one and avoiding all earlier ones and points at each stage. Refine the topology on S as follows. At x allow the removal from a cylinder about x of relatively tiny clopen pieces of its ordinary first-difference shells, requiring the fraction removed in shell n to tend to zero.

These sets are ordinary closed before restriction to S, and clopen in the refined topology because every included shell piece is ordinarily open and finite unions of the removals remain permissible. The result is zero-dimensional Hausdorff and has the ordinary metric as a coarser topology. There is no injective convergent sequence.

Such a sequence would visit infinitely many different shells at its ordinary limit and one can remove a clopen piece of relative measure at most 1/(n+1) about one term in each of these shells. For any family of basic sets take O to be the union of the ordinary interiors of their full Cantor versions.

The uncovered centres are points of density one of O by the vanishing removed fractions, so form a null subset of the complement by the density theorem for binary cylinders. Only countably many such centres are in S. Ordinary second countability therefore gives hereditary Lindelöfness, hence complete normality.

For a sequence of covers first use subordinate basic sets at each point. On turn n choose a finite subfamily whose ordinary interiors miss measure less than 2^(-n) of the corresponding union O_n. Except for the countable union of exceptional centres and a null limsup set meeting S countably, all points are then covered eventually.

Add finite choices covering increasing finite initial segments of the exceptional points. If no cover has a finite subcover the unions must be infinitely many distinct sets by eventual coverage and properness. This proves Hurewicz. Countable tightness follows directly. At x a set missing x adheres if its portions in infinitely many shells have ordinary closures of relative measure bounded below by some fixed positive number.

Indeed otherwise clopen outer approximations in each shell give an allowed exclusion, and the converse follows from the clopen exclusions. Choosing countable ordinarily dense subsets in each shell preserves this criterion. Compact sets are metrizable by projection and therefore finite. Every open set is cozero by hereditary Lindelöfness and the clopen base, so the exterior of a cozero set supplies a complement.

No countable network is possible. Choose x outside the countable set of all ordinary relatively isolated points of members of a proposed countable network. For each member containing x choose another point in it in a previously unused shell at x, possible by ordinary accumulation. A single allowed exclusion taking a tiny clopen piece about each chosen point then gives a neighbourhood of x containing no network member through x. I have not removed CH or established a negative consistency result.

Related arguments include [E099](selection.md#e099).

### F059

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

Taking the product with one point gives Lindelöfness. The space is normal Hausdorff. Disjoint cozero sets have disjoint closures, so a nontrivial convergent sequence is impossible: on its closed compact range plus limit assign alternating positive and negative values tending to zero and extend by Tietze.

A countable space automatically has a countable k-network using finite unions of singleton sets when compact sets are finite, and here countable compact Hausdorff subspaces are metrizable and therefore finite. The one-point Lindelöfization of an uncountable discrete set is a plausible productive F-space but misses countable closed pseudocharacter at the extra point. I cannot eliminate all uncountable candidates or produce a suitable one.

### F086

**Partial result or failed approach.**

**Required**  [$k_2$-Hausdorff](../../../content/properties/k2-hausdorff.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Normal](../../../content/properties/normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [$\Delta$-space](../../../content/properties/delta-set-space.md)

The compact coincidence test implies T₁ by mapping an ordinary convergent sequence constantly to a point except at its limit, if that point has another point in its closure. Normality then gives regularity. A closed neighborhood Y inside a countable k-network neighborhood has a countable network. It is an F-space by Tietze applied to signed differences of nonnegative bounded functions representing disjoint cozero sets.

One obtains a coarser metric by countably many continuous functions separating points, using the Lindelöf off-diagonal of Y² supplied by its countable network. If Y were uncountable, some x would not be metrically isolated in any network member containing x. Pick points from these members in turn, repeating each member for each of two colors, at positive metric distances from x decreasing by at least a factor of three.

Tiny disjoint open distance intervals give two disjoint cozero sets accumulating at x, a contradiction. Thus the space is locally countable. Each countable T₁ patch is Δ by excluding longer finite lists of points once they leave the decreasing sets. I cannot glue these choices globally, since the required open supersets could accumulate from other patches.

### F089

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$k_2$-Hausdorff](../../../content/properties/k2-hausdorff.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md)

**Excluded**  [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

The coincidence test implies T₁, since if x were in the closure of a different singleton y, the map sending the limit of a compact convergent sequence to x and every other point to y would have nonclosed coincidence set with the constant y map. Collectionwise normality therefore gives normal Hausdorffness.

With a countable network a countable family of real functions would separate points, by covering the off-diagonal with countably many open function-separation rectangles. That would give a regular Gδ-diagonal. Thus no Lindelöf example works, and even a disjoint sum of such pieces has a regular Gδ-diagonal. I cannot produce the needed failure of such a decomposition while keeping local countable networks, extremal disconnectedness and collectionwise normality.

### O082

**Partial result or failed approach.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [$k_2$-Hausdorff](../../../content/properties/k2-hausdorff.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

The compact coincidence test implies uniqueness of sequential limits by applying it to the convergent-sequence compactum with the two different candidate endpoint values. This gives T₁. A countable T₁ space has a Gδ diagonal by deleting the countably many off-diagonal pairs, so let κ be uncountable. A countable network gives a finer separable metrizable topology by coding membership in its members as a binary sequence, injectively by T₁.

Choose a countable dense set in that finer topology. Every continuous self-map of X is determined by its restriction there, since every point is a limit of a sequence from this set and limits are unique in the original topology. Hence at most c maps are possible, whereas the Toronto condition realizes every full-sized subset as an image, giving 2^κ≤c. This excludes a candidate under CH. The cardinal inequality alone does not exclude uncountable κ in general. The coding map need not be continuous from X, so it does not supply the missing Gδ diagonal in the original topology.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
