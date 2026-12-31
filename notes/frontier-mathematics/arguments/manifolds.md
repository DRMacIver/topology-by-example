# Charts and one-manifolds

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

The local chart hypotheses do not supply global countability assumptions. Many arguments use the behaviour of the boundary of a chart.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O021

**Example.** [Lean term for this direction](../terms/o016.md#o021).

**Required**  [Contractible](../../../content/properties/contractible.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

Let M be the closed upper half-plane and C a Cantor set in its boundary. Use charts labelled by a family of arbitrary binary functions on C. Identify two chart points of the same M-coordinate whenever their labels agree on C in some neighbourhood of that coordinate. With the quotient topology every chart is open and homeomorphic to M since the agreement locus is open.

There is a continuous projection to M and the charts agree off C. Pushing vertically upward by t for 0≤t≤1 defines a homotopy from the identity into the common interior, since on each open chart one can use ordinary translation in that chart and the formulas agree. Then contract in the interior. Here is the choice of charts.

Start with the zero function and all singleton indicators. The germs of the latter at their respective singleton coordinates give an uncountable discrete subspace, as the corresponding charts isolate them among these germs. Reserve disjoint sets R_α⊂C for α&lt;ω₁, each meeting every nonempty perfect subset of C in c points.

To do this enumerate all triples of a stage, a nonempty perfect set and a repetition index below c in length c, choosing fresh points in those perfect sets. At stage α consider every countable set of existing points over C whose projected closure is uncountable. There are at most c such sets, since the family of all binary functions of countable support has size c, and we only add such functions.

For each choose a fresh point x of R_α in the closure of the projections but outside the projected set. There are c candidates by the perfect set theorem, and choices within the stage are distinct. Choose a sequence of those points whose distinct projections converge to x, passing to pairwise disjoint clopen patches of C about the projections which avoid x and tend to x (every neighbourhood of x contains all but finitely many patches).

Add the chart of the function which agrees on each patch with an existing representative of the corresponding point and is zero elsewhere. Its support is countable. This adds at most one new germ, over x, since away from x the patches are locally finite and clopen. Thus each fibre remains finite, and the designated sequence now converges in that chart.

Take unions at limit stages, and use the final collection of charts. Earlier charts stay open and embedded. An uncountable set with uncountably many points off C has an accumulation point by second countability of the common part. Otherwise its projections over C are uncountable because the fibres are finite. Choose a countable subset whose projections are dense in those projections by second countability. Its members have appeared by some countable stage and their projected closure is uncountable. The construction provides an accumulation point. Hence the space has countable extent, as required.

**Informal check**

Germ equivalence has open agreement loci, so the chart images are open embedded copies of the same half-plane. Translation agrees on overlaps and enters the common interior, giving a contraction. The singleton germs are discrete and uncountable. All stages use at most continuum many countably supported functions.

The patches are locally finite off their selected limit, so each new chart adds at most one germ at a coordinate never selected elsewhere. Fibres stay finite. Any uncountable family over the Cantor set thus has a countable subfamily with uncountable projected closure at some countable stage, and a later chart makes a subsequence converge. The common complement is second countable. This establishes countable extent by a nontrivial transfinite argument.

### O031

**Example.** [Lean term for this direction](../terms/o016.md#o031).

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [K-analytic](../../../content/properties/k-analytic.md)

**Excluded**  [Embeddable in Euclidean space](../../../content/properties/embeddable-in-euclidean-space.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Take the Stone space S of the complete Boolean algebra of regular open subsets of Cantor space C. It is compact Hausdorff extremally disconnected by completeness: the closure of a union of basic clopens is the clopen of their supremum. Every homeomorphism of C induces an automorphism of the algebra and hence acts on S.

Reading the unique cylinder of each length in an ultrafilter defines an equivariant projection S→C for the countable group of finite coordinate bit flips. Let X be the orbit of one point under this group. The projection of the orbit is a countably infinite dense orbit in C. Every nonempty basic Stone clopen contains the clopen of an ordinary cylinder since a nonempty regular open in C contains a cylinder.

Consequently X is dense in S and the nonempty traces of the countably many lifted cylinders form a π-base, giving countable π-character. It is homogeneous by the restricted action and completely normal Hausdorff as a countable regular Hausdorff space (all subspaces are regular Lindelöf). It is K-analytic by enumerating its points as singleton values indexed by the first Baire coordinate.

There is no convergent injective sequence in S. Otherwise recursively choose a subsequence in disjoint clopen neighbourhoods missing its limit, staying off the finitely many earlier clopens each time. The unions of even and odd neighbourhoods have the limit in both closures, impossible by extremal disconnectedness. Thus X has no such sequence, yet has no isolated points since it is an infinite dense orbit in an atomless Stone space. A nondiscrete metrizable space has an injective convergent sequence, so X cannot embed in any Euclidean space.

**Informal check**

Completeness gives the closure formula in the Stone space. Lifted cylinders refine every nonempty basic clopen and meet the orbit by density of the bit-flip orbit below. Transitivity gives homogeneity, countability and regularity give hereditary normality, and the locally constant singleton assignment proves K-analyticity.

Alternating disjoint clopen neighbourhoods would contradict extremal disconnectedness for any injective convergent sequence. Density in the atomless Stone space precludes isolation, so a Euclidean embedding is impossible. The absolute of Cantor space and its action form a specialized example.

### O040

**Example.** [Lean term for this direction](../terms/o034.md#o040).

**Required**  [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Nontrivial point stabilizers](../../../content/properties/nontrivial-point-stabilizers.md)

Use a copy of R as an open base line. Choose a dense sequence of pairs (a_i,b_i) in R squared with all their coordinates distinct modulo Z, by meeting a countable base successively. For each i starting at zero, make a_i a hub with 2i+3 leaves b_ij, one equal to b_i, choosing all extra leaf coordinates in new distinct residue classes.

Repeat these directed stars by all integer translations. For every directed edge (u,v) add one point p_uv with basic neighbourhoods consisting of itself, a short open interval immediately to the left of u and one immediately to the right of v. They are line charts for sufficiently short lengths. Every real continuous function agrees at u, p_uv and v, since the respective points have intersecting neighbourhoods, so by density it is constant everywhere.

Translation by one extends to a fixed-point-free homeomorphism. To recognize the line, count the distinct other points with no disjoint neighbourhoods from a point. At a hub this number is its odd degree, at a leaf it is one, at unused line points zero. At an added point it is two endpoints plus the other added points sharing the hub, an even positive number.

This list follows by taking the intervals arbitrarily short, using disjoint hub and leaf classes. Thus homeomorphisms preserve the line and each hub orbit a_i+Z. On the line the displacement is continuous and integer-valued on a dense set, hence a constant integer. A homeomorphism fixing a line point therefore fixes the line pointwise and fixes every added point by its unique endpoint pair. That point has trivial stabilizer.

**Informal check**

Each added point has an interval chart by omitting its two endpoints and choosing the arcs disjoint. On the line all charts are ordinary, so dimension one works throughout. The inseparability counts are correct, with even positive counts exactly at added points and each hub degree unique up to translation.

Thus an automorphism restricts to a line homeomorphism whose displacement is integer-valued on a dense set, hence a constant integer. Fixing a line point then fixes all of the space by unique endpoint pairs. Translation by one is fixed-point-free. Real functions identify the dense set of endpoint pairs, forcing constancy on the line and then everywhere. This requires a tailored coding by stars.

### O053

**Example.** [Lean term for this direction](../terms/o052.md#o053).

**Required**  [Vanishing Euler characteristic](../../../content/properties/euler-characteristic-zero.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md) · [Simply connected](../../../content/properties/simply-connected.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Use S³ times the closed long ray L, the lexicographic ω₁ × [0,1) with the order topology. L is a one-manifold with boundary at the origin, since each nondegenerate bounded closed initial interval is an order-complete separable linear continuum with endpoints, hence an ordinary closed interval. Thus the product has the required half-space charts in dimension four.

Every compact subset is bounded in the long coordinate by the open initial-ray cover. Each finite collection of singular chains, or a loop, lies in S³ times a bounded closed initial interval, which retracts by deformation onto S³ at the origin. This proves path connectivity, simple connectivity and the same homology as S³, hence Euler characteristic zero.

The product is countably compact because every sequence is contained in such a compact slab, as every countable set of countable ordinals is bounded. It is noncompact by the initial-ray cover. In a countably compact T1 space every closed discrete set is finite, so assigning each point a containing member of that cover witnesses failure of the D property.

**Informal check**

Bounded nontrivial initial intervals of the long ray are ordinary compact arcs, giving fixed four-dimensional half-space charts after taking the product. Points, loops and finite chains are bounded in that coordinate. The slab retractions to the same sphere therefore give simple connectivity and rational homology in degrees zero and three only, with equal ranks. Every countable set lies in a compact slab while the open initial-ray cover has no finite subcover, so no closed discrete kernel can cover for the indicated assignment. The long-ray example and homological argument are beyond immediate checks.

### O098

**Example.** [Lean term for this direction](../terms/o092.md#o098).

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md) · [Pseudocompact](../../../content/properties/pseudocompact.md)

**Excluded**  [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md)

Let C be a Cantor set in the circle. Use one circle chart for every function f:C→{0,1}, with no continuity condition. Identify points with equal circle coordinate x whenever the functions agree on C in some neighbourhood of x. Use the quotient topology. Each chart is open and embedded, since agreement on a neighbourhood is an open condition on the coordinate, and there is a continuous projection to the circle with discrete fibres.

Off C all the charts agree. This gives the local model with n=1. Delete a countable dense subset of the circle off C, lifted uniquely. The remaining circle coordinates form a totally disconnected space and each fibre is discrete, giving the dispersion property. A continuous real function has identical restrictions to all charts by density of the shared coordinates, and is bounded on a single chart.

Given points over distinct coordinates in C tending to a different coordinate x in C, a subsequence lies over pairwise disjoint clopen patches of C avoiding x. One can prescribe a single function on C agreeing on each patch with the corresponding point's representative function. Thus this subsequence converges to the point over x in the new chart.

For any locally finite family, the union over C of the projections of the members at which infinitely many distinct members meet the fibre must be finite. Indeed if infinitely many fibres met infinitely many members, choose distinct such coordinates converging to another coordinate and select one point and a fresh family member at each.

The subsequence property contradicts local finiteness. Consequently in a σ-locally finite family all but countably many fibres over C meet only countably many members. Yet each such fibre is uncountable, since arbitrary binary assignments on a sequence tending to its coordinate give distinct germs modulo eventual agreement. A network must isolate each point within the fibre by using a chart, an impossibility. Every k-network is a network by considering singleton compacts.

**Informal check**

The open germ-agreement loci give embedded circle charts, and the shared dense complement forces all real-valued maps to agree across charts, hence to be bounded. Deleting the unique lifts of a countable dense subset of that complement leaves a totally disconnected base with discrete fibres. The clopen-patch construction puts a subsequence at distinct converging Cantor coordinates into a single chart.

Therefore only finitely many fibres per locally finite layer can meet infinitely many members. Most fibres would then meet only countably many members of a proposed network, although uncountably many distinct germs must each be isolated in their fibre. Singleton compacta reduce the k-network test to this obstruction. This construction is non-immediate.

## Proposed constructions

### B040

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Vanishing Euler characteristic](../../../content/properties/euler-characteristic-zero.md)

Start with the real line and add a point p_ab for each pair of rationals a&lt;b. Its basic neighbourhoods consist of p_ab together with (a-e,a) and (b,b+e), for e positive. The original line is open, and each new chart is an open interval by putting p_ab at zero and translating the two sides. Every continuous real function has equal values at a, p_ab and b by taking the two one-sided limits.

It is constant on the rationals, hence constant everywhere. All cozeros therefore have open closure. Removing all the new points and rationals leaves the totally disconnected irrationals. Attach the points to the line one at a time and consider the increasing sequence of open subspaces so obtained. Each new chart meets the preceding space in two contractible intervals and is contractible.

Mayer–Vietoris gives an injection on H_1 and adds one rational rank since the preceding space is connected. These ranks survive in the full space since every singular chain involves only finitely many new points, the new points forming a closed discrete subset. Thus H_1 is infinite dimensional, precluding vanishing Euler characteristic.

### B060

**Proposed construction.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md)

**Excluded**  [Finitely many homeomorphism orbits](../../../content/properties/finitely-many-orbits.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

Use the disjoint sum of L times [0,1] and one closed orientable surface of each positive genus, where L is the open long line (two copies of the closed long ray joined at their initial point). All are locally modelled on the two-dimensional half-space. The surfaces are pairwise nonhomeomorphic compact components by their homology, so there are infinitely many orbits.

L is countably compact since every countable subset lies in a compact bounded interval. Hence the product with [0,1] is countably compact. It is normal, for example by the theorem that a normal countably paracompact space times the compact unit interval is normal, applied to the normal ordered space L which is countably compact.

In a countably compact T1 space a discrete family of nonempty closed sets is finite, by selecting one point from each. Normality therefore gives collectionwise normality here and componentwise in the sum. In the positive ray let F be the closed set of points (alpha,0) for alpha below omega_1. It is not G-delta.

Any open neighbourhood of F contains a final segment of the ray since an unbounded complement would have an increasing sequence tending to a limit in F. In the product delete F times {0}. The closed sets F times (0,1] and (L minus F) times {0} cannot have disjoint open neighbourhoods. Otherwise the horizontal sections at heights 1/n of the first neighbourhood give open neighbourhoods of F with intersection F. Thus this subspace is not even normal.

### E020

**Proposed construction.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

I construct a non-Hausdorff one-manifold with a dense open compact second countable part B and closed complement the space omega-one of countable ordinals. First prepare B from two circles L,R. Mark countably many points b_n of L with disjoint small interval neighbourhoods, with two sides at each point.

For each pair of sides at distinct marked points prepare a connector. In the two specified side intervals choose small open subintervals, disjoint for all uses of each side, and in R choose an open interval specific to this connector, disjoint from all the other connector intervals. Glue two disjoint subintervals near its ends to the two chosen subintervals of L by homeomorphisms.

Orient the gluings so one can run from the first mark along L to a point of the overlap, continue in R through the middle of the connector, and switch back in the second overlap to approach the other mark along its specified side. These simultaneous countably many choices are possible in disjoint subintervals.

Gluing along open sets by the indicated matching gives open embeddings of both circles, so B is compact and second countable. Each prepared arc has open interior homeomorphic to an interval, as follows locally at the two switch points from the orientations. Any family using each side at most once has mutually disjoint arc interiors. Indeed the L portions use separate sides and the R portions separate intervals, and a used R portion can meet L only in the two designated sides. No interior contains a mark.

Now build an auxiliary locally compact space E on the natural marks and successively adjoined points p_alpha for countable ordinals alpha. Start with discrete marks. At each stage the earlier space remains open. Each new point has a compact clopen neighbourhood V_alpha containing all the ordinal points so far and omitting infinitely many marks.

In addition maintain for V_alpha a linear arrangement as a compact nowhere dense subset of an interval with marked first and last points. Every gap has two marked endpoints and every nonmarked point is approached on both sides by marks. Filling the gaps by the prepared arcs will be its chart. At a stage alpha take the union topology of the earlier open spaces.

The sets of marks omitted by the earlier V_beta have the finite intersection property modulo finite sets, since V_beta minus a later V_gamma is a compact subset of the discrete marks and hence finite. By a countable diagonal choice take two disjoint infinite sets of marks each meeting every old V_beta only finitely.

They are closed discrete in this earlier space. Remove one of them and call the remaining clopen space W. It contains every earlier ordinal point and is noncompact by the other closed discrete set. Adjoin p_alpha as the point of the one-point compactification of W, leaving the removed marks isolated. This gives V_alpha = W union the new point, as required.

To arrange it, partition W into countably infinitely many compact clopen blocks, each a singleton mark or a closed interval of an old arrangement cut at marked endpoints. Such blocks form a base since marks approach every nonmarked point from both sides. Enumerate the countable space, taking a block about each first uncovered point disjoint from the finitely many preceding blocks.

Finitely many would contradict noncompactness. Split the blocks into two infinite sequences and arrange them in separated small closed real intervals tending from the left and right to the new central point p_alpha. This realizes precisely the one-point compactification topology since compact subsets of W meet only finitely many blocks.

Retain the old chart inside each block. Connect adjacent blocks at their exposed marked endpoints by the prepared arcs, using the free side there (at a singleton use the two sides for its two neighbours). Each mark occurs just once and each side at most once in the new chart, including inherited arcs.

Thus all gap fillings together are injective. Extend just beyond the two extreme marked endpoints by short unused side segments. This specifies a chart on an open real interval. At the new point use these interval neighbourhoods. Off the new point it agrees locally with the old topology: inside blocks by inheritance, at marks by the two ordinary sides in L, and inside connectors by their open interval interiors in B.

Consequently one can adjoin the chart along this open overlap, keeping the old manifold open. The intersection with auxiliary points has exactly the specified E topology. The induction starts in the same way with singleton blocks of marks. At limit stages take unions of open charts.

In the final manifold X the marks and ordinal points induce E, and the ordinal points alone have the order topology of omega-one. Indeed each new point on that subspace compactifies the earlier ordinal segment with complements of compact sets as neighbourhood traces, because the earlier ordinal points are closed in W.

This is the usual ordinal successor extension, including an isolated new point when the earlier segment is compact. The union of open initial segments gives the limit topology. The ordinal subspace is closed as its complement is B, and B is dense by the marked approaches. Thus X has a countable pi-base.

The ordinal space is countably compact since every countable subset is bounded in a compact initial segment. The union with compact B is countably compact, hence countably paracompact and limit-point compact. Submetacompactness would pass to the closed ordinal subspace by extending covers with its complement and restricting the refinements.

On omega-one apply it to the bounded open initial segments. For some level the limit ordinals of finite membership there form a stationary set, by countable completeness of the club filter. At each such ordinal lambda choose a member containing a tail (f(lambda),lambda]. Pressing down makes f constant on a stationary subset. One fixed ordinal above the bound and in the stationary subset is then in all the chosen members for larger ordinals there, infinitely many distinct members since each is bounded, contradicting finite membership.

Related arguments include [E088](manifolds.md#e088).

### E088

**Proposed construction.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Limit point compact](../../../content/properties/limit-point-compact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Symmetrizable](../../../content/properties/symmetrizable.md)

I construct a non-Hausdorff one-manifold with a dense open compact second countable part B and closed complement the space omega-one of countable ordinals. First prepare B from two circles L,R. Mark countably many points b_n of L with disjoint small interval neighbourhoods, with two sides at each point.

For each pair of sides at distinct marked points prepare a connector. In the two specified side intervals choose small open subintervals, disjoint for all uses of each side, and in R choose an open interval specific to this connector, disjoint from all the other connector intervals. Glue two disjoint subintervals near its ends to the two chosen subintervals of L by homeomorphisms.

Orient the gluings so one can run from the first mark along L to a point of the overlap, continue in R through the middle of the connector, and switch back in the second overlap to approach the other mark along its specified side. These simultaneous countably many choices are possible in disjoint subintervals.

Gluing along open sets by the indicated matching gives open embeddings of both circles, so B is compact and second countable. Each prepared arc has open interior homeomorphic to an interval, as follows locally at the two switch points from the orientations. Any family using each side at most once has mutually disjoint arc interiors. Indeed the L portions use separate sides and the R portions separate intervals, and a used R portion can meet L only in the two designated sides. No interior contains a mark.

Now build an auxiliary locally compact space E on the natural marks and successively adjoined points p_alpha for countable ordinals alpha. Start with discrete marks. At each stage the earlier space remains open. Each new point has a compact clopen neighbourhood V_alpha containing all the ordinal points so far and omitting infinitely many marks.

In addition maintain for V_alpha a linear arrangement as a compact nowhere dense subset of an interval with marked first and last points. Every gap has two marked endpoints and every nonmarked point is approached on both sides by marks. Filling the gaps by the prepared arcs will be its chart. At a stage alpha take the union topology of the earlier open spaces.

The sets of marks omitted by the earlier V_beta have the finite intersection property modulo finite sets, since V_beta minus a later V_gamma is a compact subset of the discrete marks and hence finite. By a countable diagonal choice take two disjoint infinite sets of marks each meeting every old V_beta only finitely.

They are closed discrete in this earlier space. Remove one of them and call the remaining clopen space W. It contains every earlier ordinal point and is noncompact by the other closed discrete set. Adjoin p_alpha as the point of the one-point compactification of W, leaving the removed marks isolated. This gives V_alpha = W union the new point, as required.

To arrange it, partition W into countably infinitely many compact clopen blocks, each a singleton mark or a closed interval of an old arrangement cut at marked endpoints. Such blocks form a base since marks approach every nonmarked point from both sides. Enumerate the countable space, taking a block about each first uncovered point disjoint from the finitely many preceding blocks.

Finitely many would contradict noncompactness. Split the blocks into two infinite sequences and arrange them in separated small closed real intervals tending from the left and right to the new central point p_alpha. This realizes precisely the one-point compactification topology since compact subsets of W meet only finitely many blocks.

Retain the old chart inside each block. Connect adjacent blocks at their exposed marked endpoints by the prepared arcs, using the free side there (at a singleton use the two sides for its two neighbours). Each mark occurs just once and each side at most once in the new chart, including inherited arcs.

Thus all gap fillings together are injective. Extend just beyond the two extreme marked endpoints by short unused side segments. This specifies a chart on an open real interval. At the new point use these interval neighbourhoods. Off the new point it agrees locally with the old topology: inside blocks by inheritance, at marks by the two ordinary sides in L, and inside connectors by their open interval interiors in B.

Consequently one can adjoin the chart along this open overlap, keeping the old manifold open. The intersection with auxiliary points has exactly the specified E topology. The induction starts in the same way with singleton blocks of marks. At limit stages take unions of open charts.

In the final manifold X the marks and ordinal points induce E, and the ordinal points alone have the order topology of omega-one. Indeed each new point on that subspace compactifies the earlier ordinal segment with complements of compact sets as neighbourhood traces, because the earlier ordinal points are closed in W.

This is the usual ordinal successor extension, including an isolated new point when the earlier segment is compact. The union of open initial segments gives the limit topology. The ordinal subspace is closed as its complement is B, and B is dense by the marked approaches. Thus X has a countable pi-base.

The ordinal space is countably compact since every countable subset is bounded in a compact initial segment. The union with compact B is countably compact, hence countably paracompact and limit-point compact. Symmetrizability passes to a closed subspace by restricting the distance: if the subset ball condition holds for relative openness, adjoin the entire open complement to check it in X.

On omega-one every symmetric ball would be a neighbourhood of its centre. Otherwise first countability gives a sequence outside the ball converging to the centre, and its range would be closed by the ball test because in this Hausdorff space the only extra closure point is the centre, where the original ball misses the range.

For each positive integer m and countable nonzero limit ordinal lambda choose f_m(lambda) below lambda with the tail (f_m(lambda),lambda] inside the radius 1/m ball there. By pressing down, for each m some fixed bound works on an unbounded set of lambdas. A countable ordinal above all the countably many bounds then has unbounded balls of every positive radius by symmetry, contrary to the ball condition for a bounded open neighbourhood.

Related arguments include [E020](manifolds.md#e020).

### F084

**Proposed construction.**

**Required**  [Countably metacompact](../../../content/properties/countably-metacompact.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md)

Let Y be a countable sum of disjoint open intervals I_j, j≥0. Make many charts [0,1] by keeping a new copy of the middle-thirds Cantor set in each and identifying the complementary gaps homeomorphically with Y, one interval per gap. The middle gap always corresponds to I_0. For each infinite coinfinite S⊆{1,2,...} take one chart assigning exactly the indices in S to the gaps on the left of the middle gap.

Use the quotient topology. The charts embed openly because their overlaps are precisely the open Y with the specified transition homeomorphisms. Thus X is locally a half-line. Removing a countable set D of dense rationals in each I_j leaves a totally disconnected space: points remaining in I_j can be separated from every other point by small relatively clopen intervals with ends in D (closed cores are closed in every chart).

The complement of Y is a topological sum of Cantor sets. For a countable open cover U_n choose increasing closed C_n⊆Y exhausting Y, finite unions of compact interval cores. Use U_n minus C_n, which cover X minus Y and are point-finite at all points of Y. On X minus Y these sets may overlap infinitely, so restrict each U_n first to an open set whose trace there is the part assigned to n by a disjoint clopen refinement of the trace cover.

Such a refinement exists separately on each compact zero-dimensional summand by a finite clopen partition, and pieces assigned to the same n can be united. Now the sets are point-finite everywhere. Add a point-finite open refinement on the open metrizable Y to finish. If a σ-locally finite k-network existed, its nonempty traces on Y would form a countable family since Y is Lindelöf.

In the chart for S take the compact arc [0,1/2] inside the open [0,3/5). The trace of any finite network union between these, away from I_0, is exactly the union of the I_j for j in S. Countably many finite unions cannot realize all S.

### F094

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally n-Euclidean](../../../content/properties/locally-n-euclidean.md)

**Excluded**  [Countably metacompact](../../../content/properties/countably-metacompact.md)

Start with the open usual real line. Adjoin distinct points p(a,b,n) for rationals a&lt;b and positive integers n. A neighbourhood base there consists of the point together with (a−ε,a) and (b,b+ε). The evident translation of the two halves gives an open interval chart, so the space is locally 1-Euclidean.

A continuous real function takes the same value at p(a,b,n), a and b by limits along these halves. Hence it is constant on the rationals, on the line by continuity, and on all added points. This gives the F-space condition. Removing the countable set of added points and the rationals leaves the totally disconnected irrationals.

Cover by the increasing open sets U_m consisting of the line and the points with n≤m. For a point-finite open refinement, assign to each member V one m(V) with V⊂U_m(V). For every k, the members with m(V)≥k have union dense open on the line, because covering points p(a,b,k) forces intervals abutting every rational a on the left. Baire's theorem on the line gives a point in these unions for every k, requiring unboundedly many labels and hence infinitely many distinct members, a contradiction.

## Proposed obstructions

### E115

**Proposed obstruction.**

**Required**  [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Locally 1-Euclidean](../../../content/properties/locally-one-euclidean.md) · [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

**Excluded**  [Pointed contractions at every point](../../../content/properties/pointed-contractions.md)

A failure of pointed contractions requires a point. Take an open chart interval U. Since U is Fσ in X, Baire's theorem in U gives a closed subset F of X inside U containing a nonempty open subinterval. A nonconstant continuous bump on U supported in that subinterval extends continuously by zero off F, using the open cover U and X minus F. Two distinct attained values on U have disjoint level sets which are zero sets. No clopen set separates these since U is connected.

### F015

**Proposed obstruction.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Has a σ-point-finite base](../../../content/properties/sigma-point-finite-base.md)

Write the diagonal as the intersection of open relations G_n. Starting with the whole square, recursively choose decreasing symmetric diagonal neighbourhoods R_n contained in G_n with R_{n+1} composed three times contained in R_n, by applying the assumed square-root property twice and symmetrizing. They generate a separated uniformity with countable base, hence a metric d by the uniform metrization theorem.

Its topology is coarser than the given one since the R_n are diagonal neighbourhoods. For each n take a locally finite open cover in this metric of mesh below 1/(n+1), using metric paracompactness, and split each member into its connected components in the original topology. Local Euclidean half-space charts ensure these components are open, and this new layer is point-finite since each point belongs to only one component per original member containing it.

These layers together are a base. For x in an open U choose a chart neighbourhood V through x with compact closure inside U by taking a small relatively open ball whose closed ball remains in the chart and in U. The metric ensures Hausdorffness, hence this compact ball is closed. The boundary of V is compact and misses x, so has positive metric distance from x when nonempty. At sufficiently small mesh the component containing x misses this boundary and therefore cannot leave V, proving the base claim.

### F081

**Proposed obstruction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

In a locally half-line space every open subset injects on H₁ into the whole space. Indeed adjoining an open interval chart (possibly half-open) preserves injectivity by Mayer–Vietoris since the overlap is open in a chart and has zero H₁. For any bounding chain only finitely many additional charts are needed by compactness of its image.

Work in one nonempty component, which is open and path connected. Its H₁ is finitely generated, so take a connected finite union Y of charts carrying all its H₁ by covering representative chains and joining paths. For every connected open Z containing Y and every chart C meeting Z, C∩Z is connected: Mayer–Vietoris would otherwise give new H₁ in Z∪C, impossible by injectivity and surjectivity from Y.

Also any two intersecting charts have at most 1+rank H₁ intersection components, by the same sequence and injectivity. Choose an open interval B in one chart of Y which has a smaller closed subinterval closed also in Y. To do so first avoid the finitely many relative boundaries of the other charts inside this chart, making B either contained in or disjoint from each of them.

A compact subinterval inside B is closed in every chart containing it and misses all the others. Put a continuous triangular bump supported on that subinterval, zero elsewhere on Y. Extend the function to the component, keeping it locally constant outside the relative closure of B in the current domain.

For a new chart C meeting the current connected open Z, its overlap is an interval, and C∩B has only finitely many components. On these components the function is a fixed triangular bump in a monotone change of coordinates, and on intervening intervals it is constant. Hence limits at missing endpoints of the overlap exist.

Extend constantly on either side by those limits. This retains the invariant because on any open chart the closure of B restricts to the relative closure of the finitely many intervals of C∩B. A new endpoint outside that closure has an interval disjoint from B on which the old function is constant near the endpoint, and extension by that constant gives local constancy.

Chain unions preserve continuity and this invariant. Maximality by Zorn and connectedness give the extension throughout. Extend by zero on other components. The positive and negative parts after subtracting an intermediate height have disjoint cozero sets with closures meeting on a slope. This contradicts the F-space property. The empty space is submetacompact.

## Partial results and failed approaches

### A003

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md) · [Pseudocompact](../../../content/properties/pseudocompact.md)

**Excluded**  [ω-bounded](../../../content/properties/omega-bounded.md)

The charts imply T1 and first countability, and hereditary collectionwise normality gives normal Hausdorff. Pseudocompactness then gives countable compactness: an infinite closed discrete sequence would carry an unbounded real function extending by Tietze. A counterexample would thus have a noncompact separable countably compact closed subspace, the closure of a countable set. A long ray does not work because countable subsets are bounded in compact intervals. I cannot show this closure must be compact for such a manifold or construct one with a noncompact closure.

### A072

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md) · [Locally relatively compact](../../../content/properties/locally-relatively-compact.md)

**Excluded**  [Developable](../../../content/properties/developable.md)

With a countable atlas a candidate development would impose at stage n small metric chart neighbourhoods for all the first n charts containing each centre. To control stars one must also keep centres outside a chart from producing sets reaching deep into it, which is not automatic without Hausdorffness.

In the Hausdorff case the usual ccc connected one-manifold alternatives rule out long lines. I tried infinitely many non-Hausdorff branches with shared rational intervals to retain ccc. The straightforward construction of extra origins over a dense subset fails local relative compactness, since the closures of intervals contain infinite closed discrete families of the extra origins. I cannot control both the compact chart closures and the possible extra branches in the general non-Hausdorff case.

### E068

**Partial result or failed approach.** See the [longer treatment](../studies/half-line-spread.md).

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Subparacompact](../../../content/properties/subparacompact.md)

**Earlier argument**

With countable spread every uncountable right-separated sequence would give a hereditarily separable non-Lindelöf subspace. Indeed a nonseparable subspace would contain a left-separated sequence of length omega-one, and thinning its right-separation indices to be increasing yields a discrete subspace.

Right separation is forced by failure of Lindelöfness, although even a Lindelöf conclusion would require checking the open-cover uniqueness condition without assuming Hausdorffness. My countably compact chart construction using a closed copy of the countable ordinals cannot work here since the successor points are an uncountable discrete subspace. A replacement would have to prevent such a discrete family while retaining the chart compatibility and failure of the uniqueness refinements.

### E084

**Partial result or failed approach.** See the [longer treatment](../studies/shrinking-charts.md).

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Locally a Euclidean half-space](../../../content/properties/locally-euclidean-half-space.md)

**Excluded**  [Shrinking](../../../content/properties/shrinking.md)

**Earlier argument**

Local charts give T1 and collectionwise normality therefore gives Hausdorffness, so the non-Hausdorff doubled-chart examples are excluded. A paracompact Hausdorff candidate is shrinking by a locally finite refinement and normality. Thus one needs a nonparacompact manifold with a genuinely nonshrinkable cover. The long-ray obstruction to paracompactness alone does not establish failure of shrinking, which does not require local finiteness. I did not settle whether the manifold and collectionwise normal hypotheses supply that weaker refinement.

### F012

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally an n-dimensional Euclidean half-space](../../../content/properties/locally-n-euclidean-half-space.md)

**Excluded**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md)

Dimension zero gives a discrete space, countable by countable extent and hence almost hereditarily Lindelöf. In dimensions at least two a small convex open ball inside a chart remains path connected with multiple points after any countable deletion, by joining through an intermediate point avoiding countably many lines.

In dimension one the dispersion set must be dense since every nonempty open contains an interval. The unresolved case is therefore a separable locally interval-like space with countable extent, possibly non-Hausdorff. A countable choice of charts with dense union only gives closure of a union, not coverage by individual closures, and I cannot bridge that gap.

### F057

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Finite-dimensional](../../../content/properties/finite-dimensional.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Has a σ-point-finite base](../../../content/properties/sigma-point-finite-base.md)

A maximal disjoint family of interval charts is countable by ccc and its union is dense, so the space is separable. In a separable space a point-finite open family is countable by counting incidences at a countable dense set; the forbidden base would therefore be equivalent to second countability. The usual non-Hausdorff line with uncountably many origins fails the prescribed dimension bound.

For any m partition the origins into m nonempty groups and cover with the m opens consisting of the punctured line and one group. Every shrinking still has all m members meeting near zero. I cannot prove this obstruction for every non-second-countable example or construct one avoiding it.

### F066

**Partial result or failed approach.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

The almost hereditary covering condition implies ccc by applying it to disjoint opens. Since charts are separable, a maximal disjoint family of charts then gives a separable dense open subspace. In the Hausdorff case local compactness gives regularity, so shrinking before applying the condition gives Lindelöfness, hence a countable base from charts.

A T₁ space with countable network is D by scanning the network and selecting an uncovered point in a network member whose assigned neighbourhood contains that member whenever possible. Later choices miss the assigned open and the eventual cover makes the selected set closed discrete. In the general case chart closures can contain other inseparable points. I cannot get a countable network there or force a non-D closed subspace while retaining the covering condition.

### F071

**Partial result or failed approach.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Countably metacompact](../../../content/properties/countably-metacompact.md) · [Locally n-Euclidean](../../../content/properties/locally-n-euclidean.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

The almost hereditary condition supplies countably many coordinate charts with dense union, by applying it to the chart cover. For a Hausdorff manifold one can shrink charts to compact closures inside the given members and obtain actual Lindelöfness, hence submetacompactness. Hausdorffness is missing.

In a line with uncountably many origins sharing a single punctured line, the open punctured line can be exhausted by countably many closed cores and one can shrink each origin neighbourhood off each successive core. This already yields a sequence of the required refinements. In more complicated branching examples it is unclear how to replace the cores or retain countable metacompactness.

### F077

**Partial result or failed approach.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md)

Disjoint cozero sets have disjoint closures, so a continuous real function must be constant on each interval chart. Otherwise choose a level strictly between two attained values that is not the value on any open constant subinterval, possible since there are countably many such values. The upper and lower opens then have intersecting closures within the intervening interval by connectedness.

A finite chart cover is impossible: inside one chart choose a small interval avoiding the relative boundaries of the finitely many charts, so each chart either contains the interval or misses it. A compactly supported bump there extends continuously by zero on every chart. I cannot pass from countable compactness to this finite-chart obstruction, nor exhibit countably compact non-Hausdorff components having only constant real functions.

### F093

**Partial result or failed approach.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Unique path class](../../../content/properties/unique-path-class.md)

A Hausdorff interval patch separated pointwise from its exterior would allow a nonconstant real bump, contradicting cozero separation by alternating open intervals of values. More precisely in a chart U the points inseparable from some distinct partner form a relatively closed set. All such partners lie outside U, and the inseparability relation is closed.

For a convergent sequence of these points take a cluster point of the partners in the closed countably compact complement to obtain a partner at the limit. First countability proves relative closedness. If a patch had no partners, a small compact subinterval there would be closed in X by finite separation from each external point, giving the bump.

Thus every point would need a partner. Gluing extra interval origins to force equality of real values can achieve this obstruction locally but the added origins in my construction have an infinite closed discrete subset, violating countable compactness. I do not know whether countable compactness forces a patch without partners.

### F095

**Partial result or failed approach.**

**Required**  [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md)

**Excluded**  [Second countable](../../../content/properties/second-countable.md)

The dispersion set is dense because every nonempty chart open contains a nondegenerate interval. A separable Hausdorff one-manifold with boundary would be second countable by the classification of connected one-manifolds and the countability of the component family. The line with uncountably many origins is separable and non-second-countable but fails countable paracompactness.

Partition the origins into infinitely many groups and use one open for each group together with the punctured line. A refining cover must have infinitely many distinct opens containing origins and each meets every neighborhood of each origin. I cannot either rule out all non-Hausdorff branching examples or obtain a countably paracompact one.

### F114

**Partial result or failed approach.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally 1-Euclidean](../../../content/properties/locally-one-euclidean.md)

**Excluded**  [Developable](../../../content/properties/developable.md)

A finite interval atlas gives a development: at each point intersect small metric balls of radius 1/n in every chart containing it, and use these neighborhoods for the nth cover. If such a neighborhood contains a fixed x it has diameter at most 2/n in a chart containing x, and finitely many charts give uniform control.

Thus an example must be noncompact. Almost hereditary Lindelöfness implies ccc by applying the definition to a disjoint open family, so the space is separable by taking countable dense subsets of maximal disjoint charts. Countable compactness rules out infinitely many isolated duplicate origins forming a closed discrete subspace. I cannot get a finite atlas or a development from the remaining weaker coverage by closures.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
