# Homotopy, homology and cell structures

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Watch for the difference between a statement about one path component and a statement about all of them.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O007

**Example.** [Lean term for this direction](../terms/o001.md#o007).

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Paracompact](../../../content/properties/paracompact.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Let K = I ∪ {p} be the one-point compactification of an uncountable discrete set. Use finite-height levels K × {n}, n a natural number, with product topology in which the integers have the zigzag topology. Odd levels are open, and a basic neighbourhood of an even integer includes its adjacent odd integers.

Collapse level 0 to a single vertex with the quotient topology. Adjoin a final level K × {∞}. At (i,∞) for i in I use the i-ray tails starting at any positive odd height. At (p,∞) use tails from a positive odd m having trace K minus F_n at finite height n ≥ m, where F_n are increasing finite subsets of I with F_n = F_{n+1} for n even, and trace K minus their union at infinity.

These are open at all included finite heights by the parity condition and define a base by taking unions of the exclusions in intersections. Each level is Rothberger. At finite heights a set covering p leaves finitely many points of that level, at infinity only countably many. Thus the space is Rothberger by assigning infinitely many innings to each level.

To check paracompactness choose one such basic tail W about (p,∞) refining the given cover. For the countably many excluded final labels i in the union of the F_n, choose subordinate i-ray tails, starting at odd heights at least the first height excluding i and tending to infinity along the enumeration.

For the remaining uncovered points at heights ≥ m use individual i-ray basic finite-height stars inside cover members (at odd n just the point, at even n also the adjacent odd heights). There are only finitely many such stars at each height, and each excluded label needs only finitely many stars. This family is locally finite at finite heights and at individual i-tips.

At the p-tip use a narrower tail excluding the labels of all those extra sets as soon as they occur, advancing the first exclusion to the preceding odd height when necessary. Only finitely many exclusions have begun by any finite height. This leaves only W meeting the narrower tail. The remaining bounded levels have a finite subcover by compactness.

The space is contractible by truncating height. Let r_n cut every higher level down to n at unchanged label, with r_0 constant. These are continuous by the zigzag topology and the tail rules (a neighbourhood of p in K needs only finitely many exclusions). Put the identity at time zero, r_n on (1/(n+2),1/(n+1)), and at each intervening boundary use the pointwise lower specialization map of the adjacent pair, namely the even cutoff.

At time one use r_0. This is continuous across boundaries since each open containing the lower value contains the upper. At time zero finite-height neighbourhoods can be bounded and the defining tails are stable under all truncations above their starting height by monotonicity of F_n. Thus integral homology is that of a point.

The final level is closed and is the one-point Lindelöfification of I. All compact subsets there are finite since every countable subset of I is closed discrete. A K-analytic parametrization would restrict to one there by intersecting the compact values with the closed level. At each parameter f some neighbourhood must have all values contained in the finite value at f.

Otherwise take f_n → f with points in their values outside the value at f. Those countably many points form a closed set disjoint from that value (every countable subset of the level is closed), contradicting upper semicontinuity. Lindelöfness of Baire space would make the whole level countable, impossible.

**Informal check**

The parity rule keeps tail traces open on the zigzag. The levelwise countable remainders give the Rothberger choices. In the refinement each excluded label eventually has its own tail and needs only finitely many stars, with finitely many extra sets beginning at each height. Excluding the labels from the first affected odd level onward gives the asserted local finiteness at the last tip.

Truncations preserve zigzag adjacency, are continuous at the tips by finite exclusions, and preserve basic tails above their starting height. At a jump every open containing the even cutoff also contains the adjacent odd cutoff, validating the homotopy and finite total homology. The closed final level has finite compacta and closed countable subsets, so first countability of the parameter and upper semicontinuity give local finite bounds on values. Lindelöfness then contradicts the size of the level. This is a substantial construction.

### O008

**Example.** [Lean term for this direction](../terms/o001.md#o008).

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Locally simply connected](../../../content/properties/locally-simply-connected.md)

**Excluded**  [Monotonically normal](../../../content/properties/monotonically-normal.md)

Take countably many copies of (0,1] with a common additional root p at height zero. Off p use the disjoint sum topology. For each sequence h∈(0,1/2)^ℕ reserve an infinite set A_h⊂ℕ, pairwise almost disjoint, by coding reals as branches of the countable binary tree. A basic neighbourhood of p consists of p and the intervals (0,r_n) on the respective arms.

Allowed radii are finite minima of the following generators, with arbitrary positive changes on finitely many arms. Include constant radii 1+1/k for positive integers k. For every h and positive k use radii r_n=1/2−(1/2−h_n)k/(k+1) on A_h and 1+1/k elsewhere. In particular each such radius on A_h is strictly above h_n and below 1/2.

This defines a Hausdorff topology by the finite changes. Every basic neighbourhood contains the closure of a smaller one, since one can increase every k, strictly decreasing the radii on all arms, and decrease the finitely many exceptional values separately. Away from p ordinary small intervals have ordinary closures by finite changes.

The space is regular Hausdorff and every subspace is Lindelöf by the countable union of second countable pieces and a point, hence completely normal. Each basic root neighbourhood contracts radially to p. Continuity at p uniformly in the homotopy parameter follows from the downward-closed intervals, and elsewhere it is ordinary continuity on a single arm.

Thus there is a basis of open simply connected sets. Removing p and all rational heights leaves a totally disconnected sum. If a monotone normality operator existed, apply it to the height-1/2 point y_n on each arm with open set the entire punctured arm. Its output contains a point at some height h_n strictly between 0 and 1/2.

Use the generator for that h and k=1 as the root neighbourhood U. The operator's response at the root contains a basic neighbourhood which, for all but finitely many n in A_h, reaches strictly beyond h_n. Indeed only finitely many other almost disjoint sets and finite exceptions occur, and all generators for this same h stay above h_n. Thus the two responses meet, yet p is outside the punctured arm and y_n is outside U. This contradicts the operator condition.

**Informal check**

Finite changes separate the root from arm points and increasing the finitely many generator indices permits closure shrinking. All subspaces are regular Lindelöf, hence normal. Radial contraction is continuous at the root by downward closure and at collapse along each open arm by its positive radius. Removing the root and rational heights gives the required countable deletion. The almost disjoint family leaves infinitely many indices where each generator in the operator's basic reply exceeds the chosen height, contradicting monotone normality. This diagonal construction is non-immediate.

### O016

**Example.** [Lean term for this direction](../terms/o016.md#o016).

**Required**  [Simply connected](../../../content/properties/simply-connected.md) · [strategically Menger](../../../content/properties/strategically-menger.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

Partition a set into more than continuum many countably infinite blocks. Nonempty opens are complements of arbitrary subsets of finite unions of blocks. This is T1 and hyperconnected, so two distinct singleton closed sets witness failure of pseudonormality. An injective sequence in a block has no convergent subsequence since all subsets of the block are closed.

The second player takes any cover member in the first round and enumerates its countable complement to cover in subsequent rounds. Transpositions are homeomorphisms, giving the local requirement on every open set. For a path between any two points, map the interior of the parameter interval injectively into fresh distinct blocks.

Inverse images of proper closed sets are finite. For any loop, take a free null homotopy on the circle times the unit interval, equal to the loop at time zero and constant on each positive-time slice with values in mutually different blocks avoiding the loop. Inverse images of proper closed sets are closed on the zero slice together with finitely many whole positive slices. This gives a disk extension and proves simple connectivity.

**Informal check**

The small sets form an ideal invariant under transpositions. The resulting T1 hyperconnected space fails pseudonormality on two singleton closed sets, and deleting all terms of an injective sequence in a block except a putative limit prevents convergence. For the selection move “any cover member” must mean a nonempty one, since the empty set may belong to a cover.

The stated countable-complement choice always exists, and one point per later round suffices. The path and loop constructions work because a proper closed set involves finitely many blocks. Its inverse image under the loop homotopy is a closed subset of the bottom together with finitely many horizontal slices. Factoring through the cone gives the needed disk filling. This uses a specially constructed topology and homotopy.

### O034

**Example.** [Lean term for this direction](../terms/o034.md#o034).

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Simply connected](../../../content/properties/simply-connected.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Let T be the ordinary geometric rooted binary tree with unit edges and no ends. Assign distinct infinite rays R_α to α in Y = [0,ω₁), possible since there are continuum many rays. Add Y to T, keeping T open. A neighbourhood base at α consists of U ∪ V where U is an ordinal open about α and V is any open set of T containing a tail of R_β for every β in U.

These sets form a base by intersections and induce the original topology on Y. For disjoint countable ordinal neighbourhoods choose disjoint extensions by enumerating their union. For each ray choose its cutoff at least two beyond all branching heights with earlier rays of the opposite set and use the open metric 1/4-tube of that tail.

T and the ends separate by height. Thus X is Hausdorff. Every sequence of points of T converging to α eventually lies on R_α itself and goes to infinite height. Height is clear. Otherwise pass to an off-ray subsequence of strictly increasing unbounded heights. If some ray carries infinitely many of these, pass to them and omit that other endpoint from U.

Every remaining ray then meets the sequence only boundedly. If no ray does, the same boundedness holds without an omission. The subsequence is closed in T by heights, and its open complement contains tails of all required rays, contradicting convergence. The space is path connected by the rays. For a path γ, near any time t with γ(t) = α its interior-tree values lie on the α-ray by the sequence argument.

Its end values there must also eventually be α. Otherwise take t_n tending to t with different end values β_n. The components of γ⁻¹(Y) containing t_n are closed intervals on which γ is constant by total disconnectedness of Y. Their boundaries toward t approach t and can be approximated by times mapping into T.

Near each such boundary these tree values run arbitrarily far out along R_{β_n}. Choosing one beyond its fork from R_α and with time within 1/n of the boundary contradicts the sequence argument at t. Thus locally at each end time the path lies on the corresponding completed ray. At other times it locally lies in a bounded finite subtree.

A finite subcover of the parameter interval shows the image lies in a finite subtree with finitely many completed rays adjoined, a contractible tree (take a sufficiently large finite initial tree and include the finitely many completed rays, each homeomorphic to a closed interval by the tail topology).

Consequently all loops are null. Removing the countably many vertices and rational points on edges leaves a totally disconnected space, since each remaining interior point has arbitrarily small clopen interval neighbourhoods in the remainder, bounded by removed points, and Y is totally disconnected. A countably compact A has A ∩ Y closed in Y by first countability and Hausdorffness, since Y is closed.

In T every limit point of A belongs to A by the same sequence argument using first countability there and uniqueness of cluster points of convergent sequences in a Hausdorff space. At any α outside A take U in Y disjoint from A. On each R_β for β in U, A meets only bounded heights, or a sequence would converge to β forcing β in A.

Thus T minus A contains all required tails and is open in T, giving a neighbourhood disjoint from A. This proves strong KC. Finally the closed subspace Y is countably compact and noncompact, so fails the D property by assigning bounded initial neighbourhoods, since closed discrete subsets are finite. The D property passes to closed subspaces by extending neighbourhood assignments with the open complement outside, so X fails it too.

**Informal check**

At each step in separating countably many rays only finitely many earlier opposite rays matter. The chosen cut makes the corresponding tubes disjoint. An escaping off-ray subsequence is closed in the tree and, after the stated thinning, avoids the tails required in one endpoint neighbourhood. This validates the sequence test.

The endpoint-time components are closed intervals and a boundary toward a different value admits approximating tree times. The resulting off-ray contradiction confines each path to finitely many completed rays and a bounded finite tree. This gives path connectedness and null loops. The deleted dense edge sets leave clopen intervals separating all remaining tree points, while the end space is totally disconnected.

Countable compactness forces all first-countable limits and bounds the occupied heights on every ray with endpoint outside the subspace. The open complement then works at omitted ends. The closed ordinal subspace defeats the D property by its bounded neighbourhood assignment. Several nonroutine arguments are needed.

### O071

**Example.** [Lean term for this direction](../terms/o068.md#o071).

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Locally simply connected](../../../content/properties/locally-simply-connected.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Moore space](../../../content/properties/moore-space.md)

Use the vector space of finite real sequences (eventually zero, indexed from 1), with Euclidean ℓ² norm. Write T_m for the tail beyond m. Give x the basic neighbourhoods of points z satisfying ||z−x|| &lt; r and |z_n−x_n| &lt; h_n + c ||T_m(z−x)|| for every n &gt; m, with r,c positive, each h_n positive, and m a nonnegative integer.

Parameters c ≤ 1 suffice. Increasing m is allowed in refining if one also shrinks r below the finitely many h_n skipped. This gives common refinements. At a point where the indicated tail is nonzero the conditions hold on a metric ball, since only finitely many differences are nonzero and the other coordinates have uniform slack.

Where it vanishes, a smaller ball with the same tail conditions centred at the new point suffices. This verifies the base. The topology is T1 and translations and negation are homeomorphisms, giving pair interchanges. Every basic neighbourhood contains a metric open ball, by first choosing a small nonzero perturbation in one tail coordinate below its h_n.

A countable metric base thus gives countable π-weight. At zero any countable list of basic neighbourhoods misses refining another. In the ith choose a positive multiple a_i of a fresh coordinate vector indexed n_i. With m = 0, c = 1/2 and h at n_i less than a_i/2 all these points are omitted. Hence the space is not first countable and cannot be Moore.

The basic sets are star-shaped about x. The contraction H(z,t) = x + t(z−x) is continuous. For a target basic neighbourhood at H(y,s), refine its tail index m beyond the support of y−x. Then the tail of H(z,t)−H(y,s) is t T_m(z−y), controlled by imposing the same tail inequalities at y, since 0 ≤ t ≤ 1. The norm constraint follows from ordinary norm continuity. This gives local simple connectivity.

For monotone normality let k_x be the last nonzero index (0 for zero). Given U at x choose a basic subset as above with m ≥ k_x and 0 &lt; c ≤ 1. Use as operator a basic neighbourhood with that m, h/2, c/2 and radius b_x less than r/4 and c/16, also less than both |x_{k_x}|/2 and |x_{k_x}|² if x is nonzero.

If the assigned sets at x and y meet at z and k_x = k_y, the larger assigned radius comes from a basic set containing the other centre, since their distance is below twice that radius and its relevant tail is zero. Otherwise assume k_y &gt; k_x, retaining x's parameters. Put d = |y_{k_y}|. Since x vanishes there, d &lt; b_x + d/2, so d &lt; 2b_x. Hence ||y−x|| &lt; b_x + d/2 &lt; r. If k_y ≤ m there is nothing more to prove. Otherwise a = ||T_m(y−x)|| ≥ d, and ||y−z|| &lt; d² &lt; (c/8)a. For n &gt; m, |y_n−x_n| is below h_n/2 + (c/2)(a + ca/8) + ca/8, less than h_n + ca. Thus y belongs to U, as required.

**Informal check**

The tail inequalities admit common refinements. At nonzero tails finite support gives uniform metric slack, producing a countable π-base, while the fresh-coordinate choices defeat every proposed local base and hence every development. Negation and translations interchange any specified pair. Scaling the tail after moving its cutoff past the fixed displacement verifies continuity of the radial contractions, so basic sets are simply connected.

The topology is T1. For equal final supports the norm comparison suffices for the assigned sets. For unequal final indices the last coordinate bounds the smaller error by d², below c times the tail norm divided by eight. The displayed coordinate estimate then puts the higher-index centre in the other original open, verifying the monotone operator. The tailored tail estimates are substantial.

### O118

**Example.** [Lean term for this direction](../terms/o110.md#o118).

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md) · [Weakly locally simply connected](../../../content/properties/weakly-locally-simply-connected.md)

First wedge a closed interval onto a compact cylinder S¹×[0,1] at its bottom endpoint and let p be the free endpoint of the interval. Keep the usual opens off p but use at p a countable base of shrinking interval ends together with all annular bands S¹×J_n for n beyond a growing bound, where the J_n are pairwise disjoint open subintervals of (0,1) with disjoint closures approaching 1.

Call the result Y. These are ordinary open sets, so Y is compact, T₁ and second countable. Every continuous map from a locally connected space into Y is continuous into the original wedge. At a point mapping to p, take a connected neighbourhood mapped into one such basic open. Each individual band is clopen there, forcing the connected image to stay in the interval end.

Thus all singular simplices and homotopies of loops agree with the ordinary ones. Y has the integral homology of the circle and every neighbourhood of p contains an entire essential horizontal circle, so no such neighbourhood is simply connected. Let Z consist of [0,ω₁) with its order topology and a countably infinite set of isolated points.

Opens meeting the ordinal part must also contain cofinitely many isolated points. It is T₁, first countable, sequentially compact (use the ordinal bound for a sequence of ordinals, and any distinct sequence of isolated points converges to every ordinal), and noncompact because the ordinal part is closed.

Its isolated singletons form a countable π-base. Form the cone C on Z by collapsing Z×{1} in Z×[0,1]. The vertex has a base of uniform final strips: for a neighbourhood of the collapsed set, the increasing open sets of points z for which the fibre over z from height 1−1/n through 1 is contained in the neighbourhood cover Z, by the tube lemma.

Countable compactness gives a uniform n. Consequently C is first countable, T₁ and contractible by increasing heights linearly to 1. It is sequentially compact by the product and quotient descriptions, has a countable π-base using the isolated coordinates and rational height intervals below 1, and is noncompact by its closed base.

Take X=Y×C. It is sequentially compact since each factor is (compact first countable suffices for Y), thus countably compact. It cannot be σ-locally compact since σ-compactness gives Lindelöfness, which together with countable compactness would imply compactness. It has countable π-weight by products, and is Pytkeev because in a first countable T₁ space an accumulating set contains an injective sequence converging to the given outside point, whose tails suffice.

It has the homology of Y by the contraction, and any neighbourhood over p contains a horizontal circle at a fixed cone coordinate which remains essential by projection.

**Informal check**

The modified endpoint basis coarsens the compact wedge while preserving first countability and T₁. A connected image containing the endpoint in one such basic open misses each clopen band, so simplices and loop homotopies are unchanged. This gives circle homology and an essential loop in every endpoint neighbourhood.

The ordinal construction is first countable and sequentially compact, with countable dense isolated subset and closed noncompact ordinal part. The tube argument and countable compactness give uniform cone strips, allowing the contraction and first countability. The product is sequentially compact, hence countably compact, and noncompact by projection, excluding σ-compactness. The stated π-bases multiply, convergent sequence tails witness Pytkeev, and projection preserves the obstruction to simply connected neighbourhoods. These are specialized constructions.

### O120

**Example.** [Lean term for this direction](../terms/o110.md#o120).

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Locally connected](../../../content/properties/locally-connected.md)

**Excluded**  [Admits an H-space structure](../../../content/properties/h-space.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

Adjoin an open point p to the Sorgenfrey line S, taking as nonempty opens the unions of p with opens of S. Wedge at p a finite T0 space given by the face poset of a triangulated bouquet of two circles with upward opens, identifying p with a maximal face. Use the final topology. The two pieces are open since p is open on both, and are locally connected (each nonempty open of the first contains p, and minimal neighbourhoods in the poset are connected).

Removing the finite piece leaves the zero-dimensional line. The space is Lindelöf since S is Lindelöf: from a cover by right half-open intervals cover their ordinary interiors countably, and the remaining left endpoints are countable by disjointness of their right intervals. The first piece is path connected by paths jumping immediately to p, and it retracts constantly onto p.

Thus the whole space is path connected and retracts onto the finite piece, whose fundamental group is free of rank two by the finite-poset weak homotopy theorem (its order complex is the barycentric subdivision). This precludes an H-space structure. Finally S is closed and its square has an uncountable closed discrete antidiagonal by the right half-open rectangles.

Thus the square of the whole space is not Lindelöf. Omega-Lindelöfness would imply Lindelöfness of the square, since for any cover of the square each finite F has an open neighbourhood U with U squared covered by finitely many members, by finite intersections of rectangle neighbourhoods of all pairs in F. Unless a finite subcover already exists these U form a proper omega-cover and a countable omega-subcover suffices.

**Informal check**

Both pieces are open at the gluing point, and their connected neighbourhood bases give local connectedness. The half-open cover argument gives Lindelöfness of the line, hence of the union with finitely many extra points. Removing the finite piece leaves precisely the totally disconnected line. The path connected wedge retracts onto the finite piece, whose order complex has free fundamental group of rank two.

The retraction therefore obstructs the abelian fundamental group required of an H-space. The closed Sorgenfrey square has an uncountable closed discrete antidiagonal. Finite rectangle intersections give an omega-cover from a square cover without a finite subcover, and a countable omega-subcover would give a countable square subcover. Thus omega-Lindelöfness fails. This uses the finite-space weak homotopy theorem and a specially chosen wedge.

## Proposed constructions

### A002

**Proposed construction.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Submetacompact](../../../content/properties/submetacompact.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. Pick a sequence of points in distinct levels. The complements of its successive tails form a countable open cover with no finite subcover.

In each of countably many refining open covers choose infinitely many distinct nonempty members. Their combined countably many complements have union of size at most ℵ₁, so a single point lies in infinitely many members of every refinement. This excludes even the sequence of refinements allowed in submetacompactness and in particular excludes countable metacompactness. Arbitrary permutations within levels are homeomorphisms. Pair off the points separately in every level and swap all pairs simultaneously to obtain a fixed-point-free homeomorphism. Acyclicity gives finitely generated total homology.

Related arguments include [A011](toronto.md#a011), [A053](homotopy.md#a053), [A071](homotopy.md#a071), [A100](homotopy.md#a100), [A110](symmetry.md#a110).

### A015

**Proposed construction.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Locally simply connected](../../../content/properties/locally-simply-connected.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [$\alpha_{4}$](../../../content/properties/alpha-4.md)

Let D = ℕ × ℕ and let M be a maximal almost disjoint family of infinite partial transversals of the rows (at most one point per row), by Zorn. In [0,1]^D × [0,1]^M take X the closed convex hull of 0 and v_d = (e_d, (1_{d∈A})_{A∈M}) for d ∈ D. It is compact Hausdorff, with an open convex neighborhood base relative to X, so these neighborhoods contract in themselves by straight lines and are simply connected.

Every row of vertices converges to 0 coordinatewise. Any subset meeting infinitely many rows contains the vertices of an infinite partial transversal, which meets some A ∈ M infinitely often by maximality. The A-coordinate prevents convergence to 0. Thus α₄ fails.

Project to the metrizable first factor. In a fiber over z write r_A = w_A − ∑_{d∈A} z_d, with w the second coordinate. These differences are nonnegative since the inequalities for finite partial sums hold on all generators and hence on X. Also ∑ z_d ≤ 1. For any finite F ⊆ M, let m_d be the number of its members containing d. The inequality ∑_{A∈F} w_A ≤ 1 + ∑_{m_d≥2}(m_d−1) z_d involves only finitely many coordinates by almost disjointness and holds on the generators. Thus ∑_{A∈F} r_A ≤ 1. In each fixed fiber the translated r-coordinates give the product topology and each point has countable support.

Every countably compact subset of a fiber is closed. To approach a closure point, successively approximate its coordinates within 1/n on the first n terms of enumerations of its support and of the supports of the first n already chosen approximants (using all terms for shorter lists). This gives a convergent sequence, whose limit must belong to the subset by countable compactness and Hausdorffness.

Now if B ⊆ X is countably compact and x ∉ B, its intersection with the fiber over x is closed. Take a closed neighborhood of x disjoint from this intersection. Its intersection with B projects to a countably compact, hence closed, metric subset missing the projection of x. This separates x from B, proving strongly KC.

Every nonempty compact subset C of a fiber has a relative Gδ point. Repeatedly restrict the remaining compact set to the exact values of finitely many r-coordinates at a point where their sum is within 1/n of the supremum of the total sum on the remaining set. This is possible by the finite-sum definition of the total.

After the restriction every coordinate outside that finite set is ≤ 1/n. The nested intersection is nonempty and a singleton, determined by countably many coordinate equalities. Finally take a subsequence with convergent projections. Its nonempty compact cluster set lies in one fiber. Choose a relative Gδ point there and use decreasing closed neighborhoods in X whose intersection meets the cluster set only in that point, by regularity.

Take successively later terms inside these neighborhoods. The resulting subsequence converges to the point, since compactness would otherwise give another cluster point outside some neighborhood. This proves sequential compactness and hence countable compactness.

Related arguments include [A006](sequences.md#a006).

### A019

**Proposed construction.**

**Required**  [Locally contractible](../../../content/properties/locally-contractible.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Submetacompact](../../../content/properties/submetacompact.md)

Choose an ordinal γ with ℵ_γ&gt;c. Partition X into rows R_α of sizes ℵ_{γ+α+1} for α&lt;ω₁ and write κ=ℵ_{γ+ω₁}=|X|. The proper closed sets are all sets meeting each row finitely. This is Toronto. Every subset Y of size κ has rows of sizes unbounded in κ, even after discarding any countably many rows, by cardinal arithmetic and cf κ=ω₁.

Inject X into Y by sending each row into a distinct sufficiently large row (choose successively for ω₁ steps). The reverse injection is inclusion. The Cantor–Bernstein bijection, piecewise the first injection and the inverse of the second, thus sends each row into at most two rows and likewise for its inverse, preserving the ideal both ways.

Swapping pairs partitioning each row gives a fixed-point-free homeomorphism. Every nonempty open U has a continuum-sized subset in one row. Contract U by starting at the identity, mapping every point at each interior time to a single point of this subset varying injectively with time, and ending at a fixed point of U.

Each nonempty relative open misses only finitely many interior times and the endpoint maps are continuous, proving continuity. A transversal D is uncountable closed discrete. Cover by X minus D and by the complements of D minus one point for every point of D. Any open refinement covering X has infinitely many nonempty members since each contains at most one point of D.

From each in any sequence of such refinements take countably infinitely many nonempty members. In a fixed uncountable row their combined complements miss some point, since each complement meets the row only finitely. That point belongs to infinitely many members at every stage, contradicting submetacompactness.

Related arguments include [A012](toronto.md#a012), [A058](symmetry.md#a058).

### A033

**Proposed construction.**

**Required**  [Hyperconnected](../../../content/properties/hyperconnected.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [Finitely generated fundamental group](../../../content/properties/finitely-generated-fundamental-group.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md)

First construct a zero-dimensional Hausdorff Rothberger space Z with non-Lindelöf square. Use Moore's oscillation theorem for the coherent finite-to-one e_β and lower traces L(α,β) on ω₁. Its one-column form says that for any uncountable pairwise disjoint family of increasing k-tuples, uncountable B ⊆ ω₁ and n finite there is a tuple a and β_m ∈ B above a, m &lt; n, with osc(a_i,β_m) = osc(a_i,β_0) + m simultaneously for all i.

We also use that the restrictions of these columns to any countable initial segment have only countably many possibilities. Indeed induct on the segment length δ, with successors immediate. At a limit δ, for β &gt; δ on some tail below δ one has L(α,β) = L(δ,β) ∪ L(α,δ) by the lower trace concatenation property (min L(α,δ) tends to δ).

The tail oscillations are determined by this finite L(δ,β), the restriction e_β|δ, and the fixed data at and below δ, since oscillations compare e_α and e_β along that trace. Coherence makes e_β|δ a finite modification of e_δ. Countably many tail cuts and the induction hypothesis suffice, with the remaining β ≤ δ already countable.

Choose θ_ξ real numbers rationally independent together with 1 and put b(ξ,η) equal to the bit testing whether θ_ξ(osc(ξ,η)+1) modulo one lies in the first half circle for ξ &lt; η. Make two spaces of rows indexed by β &lt; ω₁ in the binary cube with two columns h_α,t_α per α &lt; ω₁. In both spaces row β has pair 00 for α &gt; β, 11 at α = β, and for α &lt; β it has h_α = b(2·α,2·β+1). Its t_α is b(2·α+1,2·β+1) in the first space and the complementary bit in the second. The h-coordinates alone distinguish rows.

Each space is hereditarily Lindelöf. Otherwise a right-separated ω₁-sequence would have finite cylinder neighborhoods missing every later row, by recursively taking uncovered points of a cover with no countable subcover. Thin to a Δ-system of defining coordinates with identical root patterns and fixed petal size and pattern in increasing ordinal order (also fixing the h,t types).

Petals are nonempty. Thin further to successive disjoint ordinal blocks consisting of each petal's ordinal coordinates and its row ordinal 2·β+1, possible by disjointness and distinct row ordinals. For each petal the torus rotation by the corresponding θ's is minimal by Kronecker, so compactness supplies a finite n such that n successive iterates from any starting vector hit the open half-circle box required by its pattern, reversing the t-test when appropriate.

Thin to a common n. Apply the oscillation theorem to the blocks, with B the row ordinals, including each row ordinal in its block to force the witnessing rows to come later. One later row then meets the full petal pattern and already meets the shared root, a contradiction. All countable projections are countable by the column restriction fact. For a sequence of covers refine each to a countable cylinder cover by Lindelöfness. Across the sequence only countably many coordinates occur. Enumerate the countably many projected points and cover one at each turn, proving Rothberger.

Let Z be the sum of the two spaces, Rothberger by splitting the turns. In their cross product matched-index pairs form an uncountable closed discrete set. Equality of all h-coordinates gives closedness, and both t_β bits being 1 isolates the matched β pair. Thus Z² is not Lindelöf. If every ω-cover of Z had a countable ω-subcover then Z² would be Lindelöf.

For any cover of Z² take opens U whose squares are covered by finitely many cover members. Each finite set lies in such a U by taking rectangles at all pairs and shrinking the finitely many coordinate neighborhoods. Unless U = Z works outright, these opens form an ω-cover. A countable ω-subcover would suffice to cover the square. Thus Z has an ω-cover with no countable ω-subcover, and so does any space containing Z closed, by adjoining its complement to ambient open representatives.

Let G be the face poset of a countably infinite wedge of triangulated circles with the upward-open topology. Its fundamental group is free of countably infinite rank by McCord's weak equivalence of an Alexandrov poset with its order complex, here the barycentric subdivision of the graph. Take the sum Y of Z and G and an uncountable disjoint D.

On X = Y ⊔ D let nonempty opens have an arbitrary open trace on Y and a cocountable trace on D. Then X is hyperconnected and Y is closed, so Z remains closed and the ω-cover just obtained cannot have a groupable ω-subcover. One cover choice covers all but countably many D points, and Y is Rothberger since G is countable, so splitting remaining turns proves Rothberger for X.

Any path meeting D is constant. Indeed the preimage of D is open, and on any component interval the map to D is constant since each countable subset of D is closed discrete and the interval has a countable dense set. A boundary point of the interval cannot map to Y since a neighborhood there can omit the constant value, nor can it be another component of the open preimage. Thus paths starting in G stay there, and the same follows for based loop homotopies by path connectedness of the parameter square. The fundamental group at a point of G remains infinitely generated.

Related arguments include [A111](omega-selection.md#a111).

### A048

**Proposed construction.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Injectively path connected](../../../content/properties/injectively-path-connected.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Contractible](../../../content/properties/contractible.md) · [Metacompact](../../../content/properties/metacompact.md)

Let M={x∈R^N:(x₁,x₂)≠(0,0)} ordinarily with the product metric. On it take as proper closed sets the ordinarily closed σ-compact sets. This defines a topology since ordinary closed subsets of σ-compact sets are σ-compact. Every ordinary compact is nowhere dense by the free unbounded coordinates of every basic box, and M is Baire, so M is not σ-compact.

The ordinary countable base is a network. The topology is T1 and any countable collection of nonempty opens has nonempty intersection by Baire. A countably infinite ordinary closed discrete set (e.g. with first coordinate running over positive integers and others zero) is closed discrete here. The cover by its complement and the complements of all but one of its points admits no point-finite open refinement: infinitely many nonempty members are necessary and a countably infinite subfamily has common intersection.

All compact subspaces in this topology are ordinarily compact: otherwise a sequence without ordinarily convergent subsequence in the subspace yields an infinite ordinary relatively closed discrete set, which might have limits outside it. To handle missing limits, if a sequence converges ordinarily to a missing point, adjoining that point gives an ordinary compact, closed here, with unchanged ordinary topology since all its ordinarily closed subsets are compact.

Its intersection with the putative compact would have to be closed in that compact metric set, impossible. If there is no such missing limit the subspace is ordinarily closed, so a sequence without convergent subsequence yields an infinite ordinary closed discrete set, still closed discrete here, impossible.

Thus maps from compact spaces into this space are ordinarily continuous, since the image is ordinary compact with unchanged topology. An ordinary coordinate circle cannot be contracted even here, by applying this to any homotopy on the compact cylinder and using ordinary projection to the circle. Each nonempty open U is ordinarily path connected by polygonal arcs: given distinct x,y therein, choose z outside the affine line through them, outside the rays from x or y through M minus U extended beyond the forbidden point, and outside the sets where the first two coordinates are collinear with those of x or y.

The rays together are σ-compact in R^N as continuous images of σ-compact sets times [1,∞), and the remaining excluded sets are nowhere dense, so Baire gives z. Both segments then lie in U and form an injective path. Finally all ordinary homeomorphisms preserve the new topology. Two points joined in U can be moved to one another by a finite composition of ordinary homeomorphisms supported in U: cover the polygon by ordinary basic convex cylinders contained in U and subdivide the path into finitely many subarcs each in one cylinder.

To move two points in one cylinder, use finite-dimensional homeomorphisms supported inside its base box to carry one finite projection to the other (small successive ball motions inside the box), then translate the remaining coordinates by their required difference times a continuous bump on the base box equal to 1 at the destination and zero outside the box. These are homeomorphisms and fix the complement. This gives strong local homogeneity on the whole base of nonempty opens.

### A053

**Proposed construction.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. For any point x and countable list of nonempty opens, choose one point other than x in each listed set, using pairwise distinct levels.

This is possible because every nonempty open misses only finitely many points per level. The chosen points form a closed set missing x. Its complement defeats the putative local π-base, so even countable π-character fails. A transversal picking one point per level is uncountable closed discrete, since all its subsets are closed. This excludes Lindelöfness (use the complement and opens isolating each transversal point), hence also σ-compactness. The space itself thus witnesses failure of hereditary Lindelöfness. Acyclicity gives finitely generated total homology.

Related arguments include [A002](homotopy.md#a002), [A011](toronto.md#a011), [A071](homotopy.md#a071), [A100](homotopy.md#a100), [A110](symmetry.md#a110).

### A063

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [ω-Menger](../../../content/properties/omega-menger.md) · [Well-based](../../../content/properties/well-based.md)

Use countably many open branches Y_n, each the ordinal ω₁ with every point replaced by a fibre of cardinality greater than the continuum and opens pulled back from the downward-closed sets. Add p with basic neighborhoods {p}∪⋃_{n∈A}Y_n for A in a free ultrafilter on N. The nested opens in each branch give ccc for the whole and force continuous real functions to be constant on each branch.

The closure of any union of branches includes p exactly for an ultrafilter-large index set, in which case it is open. This proves basic disconnectedness, also when a cozero set already contains p. In any subspace each branch portion is hyperconnected, so at most one discrete-family member meets it. Without p in the subspace expand by entire branch portions.

With p present choose a basic neighborhood meeting at most one member. Reserve its branch portions and p for that member if it exists, and assign remaining portions as before. This gives disjoint open expansions. A well-ordered decreasing base at p would induce such a base of index sets in the ultrafilter.

Their intersection is empty, so taking one omission per integer gives a countable cofinal family (a bound would force an empty member). A countable decreasing ultrafilter base is impossible by choosing two fresh points in each member and separating the resulting two sequences into complementary sets. Finally all points off a fixed branch together with a bounded initial segment of that branch form, as the bound varies, an ω-cover with no countable subcover by regularity of ω₁.

### A071

**Proposed construction.**

**Required**  [Simply connected](../../../content/properties/simply-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Finite homeomorphism group](../../../content/properties/finite-homeomorphism-group.md) · [$k_{\omega,1}$-space](../../../content/properties/k-omega-1-space.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. A transversal picking one point per level is uncountable closed discrete, since all its subsets are closed.

This excludes Lindelöfness (use the complement and opens isolating each transversal point), hence also σ-compactness. In particular there is no increasing countable compact exhaustion as required for a k_{ω,1}-space. Arbitrary permutations within levels are homeomorphisms. Already the transpositions in one level give infinitely many homeomorphisms.

Related arguments include [A002](homotopy.md#a002), [A011](toronto.md#a011), [A053](homotopy.md#a053), [A100](homotopy.md#a100), [A110](symmetry.md#a110).

### A100

**Proposed construction.**

**Required**  [Nontrivial point stabilizers](../../../content/properties/nontrivial-point-stabilizers.md) · [Simply connected](../../../content/properties/simply-connected.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

Take κ = beth_{ω₁} and a disjoint union X of levels X_i (i &lt; ω₁) of sizes beth_{i+2}. The proper closed sets are exactly the sets meeting each level finitely, an ideal. Each such set has size at most ℵ₁. If Y ⊆ X has size κ, the sizes of Y_i = Y ∩ X_i are unbounded in κ even after omitting countably many levels, since cf κ = ω₁ and κ &gt; ℵ₁.

Build a bijection X → Y by recursion on i &lt; ω₁. Match all still unmatched points of X_i to distinct points of an untouched Y_j of sufficient size with j &gt; i. Next match all still unmatched points of Y_i to distinct points of an untouched X_j of sufficient size with j &gt; i. Only countably many levels have been touched at each step.

Every level on either side is matched to at most two opposite levels. Thus the bijection and its inverse preserve the ideal, proving Toronto. Any map S^n → X continuous on the sphere extends over the disk for n ≥ 0 by mapping the open interior injectively into one fixed level, of size at least continuum.

The inverse image of each proper closed set is a closed part of the boundary together with finitely many interior points. This proves path connectedness and vanishing of all homotopy groups, hence integral and rational acyclicity by Hurewicz. A transversal picking one point per level is uncountable closed discrete, since all its subsets are closed.

This excludes Lindelöfness (use the complement and opens isolating each transversal point), hence also σ-compactness. Arbitrary permutations within levels are homeomorphisms. For every point a transposition of two other points in one level fixes it and is nonidentity.

Related arguments include [A002](homotopy.md#a002), [A011](toronto.md#a011), [A053](homotopy.md#a053), [A071](homotopy.md#a071), [A110](symmetry.md#a110).

### A105

**Proposed construction.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable-dimensional](../../../content/properties/countable-dimensional.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md) · [Torsion-free fundamental group](../../../content/properties/torsion-free-fundamental-group.md)

Take the finite topological sum of the Sorgenfrey line, the Hilbert cube, the real projective plane and the ordinary rationals. All are Hausdorff and hereditarily collectionwise normal, since the first is a generalized ordered space, hence monotonically normal, and the others are metric. These properties pass to sums.

The projective plane gives a basepoint with fundamental group of order two. The Hilbert cube is not countable-dimensional by the classical dimension theorem for the Hilbert cube, and countable-dimensionality is hereditary by restricting the clopen bases. All summands are separable, and the rationals constitute exactly the locally countable points.

Two countable dense sets taking identical dense traces on the other summands but taking all versus all except one rational cannot be interchanged by a homeomorphism. Finally the square contains the Sorgenfrey square as a closed subspace with its uncountable closed discrete antidiagonal (use lower-limit rectangles), so is not Lindelöf.

If every ω-cover had a countable ω-subcover, the square would be Lindelöf. Given a cover of the square, consider opens U with U² finitely covered. Every finite set lies in such a U by taking small rectangles at all its ordered pairs and intersecting the finitely many requirements on each point. Unless the square is already finitely covered, the U form an ω-cover, and a countable ω-subcover gives a countable subcover of the square.

### B002

**Proposed construction.**

**Required**  [Arc connected](../../../content/properties/arc-connected.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md)

Suspend the compact split interval D, the lexicographic double of [0,1], by collapsing each end of D times [0,1] to its own pole. The quotient is compact Hausdorff. Distinct points lie on meridians and can be joined by an arc along one meridian or two segments through a common pole. D is hereditarily Lindelöf since its two layers are lower and upper limit intervals.

For the lower limit line any family of basic intervals [a,b) has the union of their ordinary interiors covered by countably many of them, and the leftover left endpoints have pairwise disjoint right intervals, hence are countable. Reflection gives the other layer. Product with a second countable space preserves hereditary Lindelöfness by grouping rectangles by the countable base, as do continuous images.

Thus every open set of the quotient is a countable union of closed sets by regularity, proving perfect normality. Its equator cannot have countable network since in the lower limit layer network members inside [x,1] containing x must have distinct minima for distinct x. The two complements of the poles are contractible and their intersection retracts onto D. Mayer–Vietoris identifies H_1 with reduced H_0(D), of infinite rank since clopen cuts separate the points of D.

### B037

**Proposed construction.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Abelian fundamental group](../../../content/properties/abelian-fundamental-group.md)

Take the full lexicographic binary order K on strings of length ω₁ and delete all points which are not limits of any sequence of distinct points. K is compact by order completeness (successively choose bits of a supremum by the remaining upper bounds, or use the first differing bit cut). Every sequence has a monotone subsequence, and a strictly monotone one converges to a retained point.

The deleted points are dense because every nonempty open interval containing a binary cylinder contains a string with both bits cofinal in ω₁, of uncountable cofinality from either side. Every nonempty open set contains a cylinder, since around any point one may fix a countable initial segment past the first differences with finitely many order bounds.

Retained points are dense as well, by taking the limit of a strictly increasing sequence inside such a closed cylinder. Thus the retained subspace L is sequentially compact and nowhere locally compact, since a compact subset is closed in K. As a subspace of a linearly ordered space it is hereditarily collectionwise normal by monotone normality.

Take the Alexandroff duplicate of the figure eight B with each isolated upper point replaced by a copy L_b of L. The copies are open and at b in the base B use neighbourhoods consisting of an open U about b in B and every L_c for c in U except b. Projection retracts onto B, so the fundamental group contains the nonabelian free group on two generators.

For a sequence take a subsequence with base projections converging in B. If projections are distinct it converges to the corresponding base point, and for constant projection use sequential compactness of the copy or a constant subsequence. Each copy is clopen and their union dense, so a compact set with interior would yield one in a copy.

For any subspace and discrete closed family, separate its traces on the base by pairwise disjoint open sets in that base subspace. For each base point in a family member take a basic neighbourhood in the subspace meeting only that member and with its indexing open set in B lying in a disjoint ambient expansion of the corresponding base trace.

Such expansions exist because the base traces are separated as a discrete family in their union, for instance take the points strictly closer to that trace than to the union of all others in a metric on B. Take unions by member. A copy met by such a neighbourhood is included in full relative to the subspace, and meets at most the assigned member. In each untouched copy separate the family by collectionwise normality. Combining the resulting opens gives the required disjoint expansions.

### B044

**Proposed construction.**

**Required**  [Connected](../../../content/properties/connected.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Let C be a countable product of circles with a chosen point t. Adjoin a chain of points indexed by 0&lt;α&lt;ω₁, identifying level 0 with t. Use the topology in which the C trace is open and the chain trace is any downward closed initial segment including level 0 when nonempty. Thus every nonempty open meets C in an open subset, and a countable base of C minus t gives a π-base.

Each initial segment through α is compact since a single neighbourhood of α contains it. Countable subsets of X therefore lie in compact sets by adding C, giving countable compactness. Compact sets are bounded in the chain by the open cover of C with successively longer bounded initial segments, so no countable union of them covers X.

The space is connected since the chain and C are connected and meet. Collapsing the chain to t is a continuous retraction. H₁ of C surjects onto ℤⁿ for every finite n by the coordinate retractions, so H₁ of X cannot be finitely generated. For hereditary collectionwise normality fix a subspace S. If it has no chain point it is metric.

Otherwise collapse its chain points to t to obtain the metric subspace M of C consisting of t and the remaining points. The projection is continuous. The image of any discrete closed family in S is a discrete closed family in M with disjoint members. At t use a neighbourhood of any present chain point, whose C trace is a neighbourhood of t restricted to the other points, and shrink as needed.

More precisely, at most one member can contain chain points since any two chain points are comparable. If one does, take a neighbourhood of its chain point meeting no other member. If none does, any chain point has a neighbourhood missing the entire family by closedness of the union. Away from t the assertion follows by ignoring t. Disjoint open expansions in the metric space pull back to the required expansions.

### B093

**Proposed construction.**

**Required**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md) · [Torsion homeomorphism group](../../../content/properties/torsion-homeomorphism-group.md)

Take a strictly increasing sequence of infinite cardinals k_i greater than continuum indexed by i below omega_1 and let k be their supremum. Partition a set X of size k into blocks B_i of sizes k_i. Proper closed sets are all sets meeting every block finitely. A compact set must be supported on finitely many blocks, since an infinite transversal is closed discrete.

Conversely each block is cofinite and compact. Even relative compactness requires finite support, since the complement of a countably infinite transversal in the given set, together with open sets isolating each transversal point from the others, gives a countercover. Thus no countable union suffices.

For any Y of size k the sizes of its intersections with blocks are unbounded in k. Recursively inject whole blocks B_i into distinct Y-blocks large enough, obtaining an injection X to Y. The reverse inclusion and this injection give by Cantor–Bernstein a bijection composed piecewise of that injection and the identity.

Images and preimages of each block meet only finitely many blocks, so the bijection is a homeomorphism. Infinite-order permutations within a block also act. Fix p and assign distinct points h(x,t) in the block of x to all pairs x different from p and 0&lt;t&lt;1, possible blockwise by cardinality. Set h(x,0)=x, h(x,1)=p and h(p,t)=p.

For a proper closed set its inverse image, apart from the closed terminal face and constant p-line when applicable, has finitely many points per block times the interval. Its projection is closed discrete with closed finite time fibres, so this part is closed. This is a contraction, hence the integral homology is finitely generated in total.

### B100

**Proposed construction.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [F-space](../../../content/properties/f-space.md) · [Semilocally contractible](../../../content/properties/semilocally-contractible.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countable homeomorphism group](../../../content/properties/countable-homeomorphism-group.md)

Let P be [0,ω₁]² with the upper right corner removed, collapsing the top edge to A and the right edge to B separately. It is Hausdorff. The opposite strict order regions separate the edges, and bounded rectangles separate interior points from them. Write I=[0,ω₁)² for the interior part. Every real continuous function on P has equal values at A,B.

Otherwise choose open inverse images of two intervals with disjoint closures around those values. Starting at a countable ordinal, alternately increase the second and first coordinates strictly beyond both current coordinates to land in the corresponding edge neighbourhood. Both subsequences converge to the diagonal pair of their common countable supremum, impossible.

P and I are sequentially compact by monotone subsequence extraction (for P use a constant subsequence at an edge or pass to I). Take Y the subspace of (P×[0,1])^ℕ with at least one P-coordinate different from B. Map it onto X with quotient topology by this rule. For y=((q_i,t_i)) let n be the first index with q_n≠B and λ the product t_0⋯t_n.

Output p if q_n=A or λ=0. Otherwise output (q_n,λ,z), where z is the unchanged infinite tail after n. All interior q, positive λ≤1 and tails including all-B tails are allowed. Every point has a representative in the sequentially compact subspace q_0 in I∪{A}, hence X is sequentially compact by coordinate diagonalization.

To check Hausdorffness, for two ordinary outputs choose disjoint open boxes D,E around their normalized triples (q,λ,z), keeping their first coordinates in bounded open parts of I and weights bounded below away from zero. Choose an open neighbourhood W of B avoiding those first-coordinate parts. Lift a box to the open union in Y over m≥0 where q_i lies in W for i&lt;m and (q_m,t_0⋯t_m,tail after m) belongs to the box.

These unions are saturated, since stripping an initial string of B's and multiplying the weights leaves the test unchanged, and a representative of p never passes it. They are disjoint since witnesses at different indices would put a tested first coordinate in W. For p versus an ordinary output use E as above with weights &gt;δ&gt;0, choose disjoint open collars of A and B away from E's bounded first-coordinate part, and use the B collar as W.

Use for D all triples with first coordinate different from B and either in the A collar or of weight &lt;δ. Its same open lift contains every representative of p at the first non-B test. It misses the E lift, since a test of weight &lt;δ keeps later weights &lt;δ and the A collar misses W. This proves separation.

Every continuous real function on X is constant, because for an ordinary x prefacing a fixed representative by (q,1) gives a continuous map from P taking A to p and B to x. Thus X is an F-space, and sequential compactness gives countable compactness. Multiplying the initial weight t_0 by a parameter u∈[0,1] induces a contraction from the identity at 1 to p at 0.

This is well defined by the product rule for weights and jointly continuous since a quotient map times the identity of a locally compact Hausdorff interval remains quotient. This gives semilocal contractibility. Raising every weight to the same positive real exponent respects the identification and is invertible by the reciprocal exponent. These quotient homeomorphisms are pairwise distinct, as seen on an output of weight 1/2.

Related arguments include [B119](sequences.md#b119).

### C064

**Proposed construction.**

**Required**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Contractible](../../../content/properties/contractible.md)

Let K be the Stone space of the complete atomless Boolean algebra of regular open sets of the Cantor space. K is compact Hausdorff with no isolated points and is extremally disconnected. Indeed, the closure of any union of basic clopens is the clopen of the join, since every nonzero element below the join meets a summand.

The algebra has size at most c, so choose a dense set of size at most c by meeting its nonempty clopens. For ω₁ stages adjoin one cluster point in K of every sequence of points chosen so far, taking unions at limits. The union S has size at most c by c^ℵ₀ = c and is countably compact since every sequence appears at a bounded stage.

It is dense, hence has no isolated points and is extremally disconnected. For an open U in K, the closure in S of U intersected with S is the trace of its closure in K. Take the disjoint sum of S and a singleton. The finite sum retains countable compactness, Hausdorffness, the bound on size and extremal disconnectedness. The unique isolated point is fixed by every homeomorphism. The sum is disconnected and so cannot be contractible.

### F103

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Weakly locally simply connected](../../../content/properties/weakly-locally-simply-connected.md)

Let G be the positive integers with basic sets of numbers congruent to a mod m, gcd(a,m)=1. Use lcm to refine intersections and a large prime to separate distinct integers. Each multiple of m is in the closure of the indicated class by the Chinese remainder theorem, since an allowed modulus at the multiple is coprime to m.

In G^N take X consisting of eventually 1 sequences and all sequences from {1,2}^N. This is uncountable and σ-compact. Increasing compact pieces exhausting X can be covered by respective finite selections, giving Hurewicz since each point belongs eventually and a finite family of proper unions could not do that.

For two basic cylinders choose common multiples in their finitely many restricted coordinates and 1 elsewhere. Every basic neighbourhood of the resulting point meets each cylinder in an eventually 1 sequence using the congruence test, proving anti-Urysohn. A countable Hausdorff space has Gδ diagonal by deleting all distinct pairs one at a time, so the countable product and X inherit this property.

First countability and Hausdorffness imply every countably compact subspace is closed, since a sequence therein approaching an outside point could have no cluster point therein. Every path has singleton coordinate images (a nondegenerate connected compact Hausdorff space is uncountable by continuous real separation). No point is isolated, by the unrestricted coordinates, so no neighbourhood can be path connected.

## Proposed obstructions

### C113

**Proposed obstruction.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

**Excluded**  [Strictly Fréchet–Urysohn](../../../content/properties/strictly-frechet-urysohn.md)

Finite generation of H_0 gives finitely many path components. Let D be a countable dispersion set. First, every closed Gδ F missing D is compact metrizable. Indeed normality gives a nonnegative continuous f with F=f^{-1}(0) by summing scaled Urysohn functions, and set E_n={f≤1/n}, n≥1. The components of E_n meeting F are countable in number.

Any nonsingleton such component meets D, and if x∈F belongs to a nonsingleton path component of X, following a path from x until it first leaves a small neighbourhood inside E_n gives a nondegenerate connected subset of E_n containing x (if the path stays inside, use its whole image). Thus singleton components here are limited by the number of singleton path components.

For each pair of distinct components at the same level meeting F take a continuous real function separating them by normality since components of the closed E_n are closed. These countably many functions separate points of F: two unseparated points would lie together in nested closed connected components whose intersection is connected and lies in F.

For connectedness, a separation of the intersection can be expanded to disjoint ambient opens by normality, and some component must be contained in their union by countable compactness, impossible. As F misses D it is totally disconnected. The functions therefore inject F continuously into a countable product of intervals.

This is a closed embedding with compact image since closed subsets of F are countably compact and metric countably compact sets are compact. Now for arbitrary x choose a closed Gδ F containing x missing D minus {x}, by separating x individually from those countably many points. If x∈D, F is still totally disconnected: for y∈F distinct from x choose a continuous g with g(y)=1 and g(x)=0.

The closed Gδ F∩{g≥1/2} misses D, thus is compact metric and totally disconnected, hence zero-dimensional. A clopen neighbourhood of y in it contained in {g&gt;1/2} is clopen in F and omits x. Together with total disconnectedness off x this proves the assertion. The component argument now gives a metric embedding of this F as well. Consequently {x} is Gδ in X for every x. Regularity and countable compactness make decreasing closed neighbourhoods intersecting in {x} a countable local base. Choosing from each A_n within its nth basic neighbourhood proves strict Fréchet–Urysohn.

## Partial results and failed approaches

### A092

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Admits an H-space structure](../../../content/properties/h-space.md) · [Lindelöf](../../../content/properties/lindelof.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

Countable sets closed implies every compact subspace is finite, so paths and homotopies of points are constant. In particular the two H-space translations by the basepoint must be the identity exactly. The finite-support Boolean group on uncountably many coordinates with arbitrary countable restrictions has a strict unit, no isolated points, and countable subsets closed.

It is Lindelöf using finite powers of the one-point Lindelöfization. But no point is Gδ. Adding a coarser metric code to distinguish points risks an uncountable closed discrete set: if uncountably many singleton generators have code outside a fixed neighbourhood of zero, their only possible extra limit before the refinement was zero, and that limit is now excluded. I have no way to retain Lindelöfness and complete normality while supplying Gδ points.

### A094

**Partial result or failed approach.**

**Required**  [Open path components](../../../content/properties/open-path-components.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Submetacompact](../../../content/properties/submetacompact.md)

In an infinite example, if there are as many singleton path components as points then they form a discrete subspace of full cardinality by openness, forcing discreteness. Otherwise the union of the nonsingleton components has full cardinality and no isolated points, so the whole space has none. Every nonempty open must then have small complement, since adjoining one point to a full-size complement would produce an isolated point.

Hence the space is hyperconnected and the open path components give just one component. The remaining obstacle is achieving non-finitely generated higher homology. In particular if there is a subset of continuum size meeting every proper closed set finitely, then every sphere map extends across the disk by injecting the interior into that subset. This gives acyclicity by Hurewicz, ruling out the level constructions where proper closed sets are finite in each large level. I cannot establish such a filling for arbitrary Toronto spaces.

### D067

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Separable](../../../content/properties/separable.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Pseudometrizable](../../../content/properties/pseudometrizable.md)

Finite generation of H₀ forces only finitely many path components. Homogeneity then makes each point lie on a nonconstant path if the space is infinite. A split circle has many of the desired compactness, order separation and homogeneity features but has infinitely many singleton path components. Taking a product with a path connected factor keeps that obstruction. I do not know how to make the nonmetrizable homogeneous example have finitely generated H₀ while preserving hereditary normality and sequential compactness.

### O054

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countably compact](../../../content/properties/countably-compact.md)

**Excluded**  [Dispersion-free](../../../content/properties/dispersion-free.md) · [Finitely generated total homology](../../../content/properties/finitely-generated-homology.md)

Writing p for the dispersion point, X minus p has only singleton connected subsets and is thus T1. In the compact Hausdorff case a nontrivial continuum has no such p, by boundary bumping applied to a closed neighbourhood of another point missing p. The obvious particular-point examples in the absence of T1 instead have a contraction to the distinguished point and hence finitely generated homology. I could not extend the compact separation of components by clopens to countable compactness and complete normality, or rule out examples with many path components under the possible non-T1 attachments of p.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
