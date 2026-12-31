# Sequences, tightness and fans

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Local selection arguments here often reduce to a countable witness. Be careful about when repetitions in a sequence are allowed.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O096

**Example.** [Lean term for this direction](../terms/o092.md#o096).

**Required**  [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md)

Use the wedge at a common root of countably many unit intervals rooted at 0 and the compact cone on the split interval rooted at the cone vertex. Give it the quotient topology from the disjoint sum. The split interval L=[0,1]×{0,1} in lexicographic order is compact by order completeness, totally separated by the cuts between adjacent twins, and has no countable network.

Indeed on the upper copy a network member refining a right half-interval at its left endpoint must have that endpoint as its minimum. Each copy is hereditarily separable and hereditarily Lindelöf, since in either one-sided interval topology an arbitrary family of basic intervals covers its ordinary interiors using countably many members and leaves only countably many covered endpoints outside these interiors (their corresponding interiors are disjoint, apart from possible isolated extremes).

The same shows separability on subspaces by taking a countable ordinary dense subset and including the countably many relatively one-sided isolated points. These hereditary properties persist on multiplying by a second countable space, by considering each basic set in the second coordinate separately and applying the property to the corresponding first-coordinate projection, and pass through quotients and countable unions.

Thus X is hereditarily separable and hereditarily Lindelöf. It is regular Hausdorff by shrinking neighbourhoods independently on the compact Hausdorff summands at the root and away from it within one summand. It follows that X is normal and every open set is a countable union of closed sets by regularity and hereditary Lindelöfness. The base of the cone retains L, excluding cosmicity. The added intervals minus their roots witness failure of countable strong fan tightness since any single choices are avoided by independent initial intervals at the root.

For any self-map moving the root, take the unit spoke from the root containing its image. Along that spoke the image until the first return to the root stays on the same spoke, since off the root the summands are separated and projection to the totally disconnected L is continuous in the cone. The radial height of the image, continuous on the whole space, starts positive and is at most the parameter at that first return or at parameter 1 if no return occurs. The intermediate value theorem gives a fixed point.

**Informal check**

The two one-sided copies have the stated hereditary countability properties by the interval argument. A countable base in the second factor, followed by the quotient and countable sum, preserves these properties. Independent shrinking at the wedge point gives regularity, so hereditary Lindelöfness yields perfect normality.

The base still contains the split interval, whose one-sided minimum argument obstructs a countable network. Independent interval choices at the root witness failure of strong fan tightness. Until its first return to the root the image of the chosen spoke stays in that spoke by connectedness and total disconnectedness of the labels. The height comparison forces equality at positive height. The cone and fixed-point argument are non-immediate.

### O119

**Example.** [Lean term for this direction](../terms/o110.md#o119).

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

**Excluded**  [Strongly KC](../../../content/properties/strongly-kc.md) · [Weight at most $\mathfrak{c}$](../../../content/properties/weight-at-most-c.md)

Let A be the one-point compactification of a discrete set I of size greater than the continuum. Form the compact Hausdorff cone Y on A by collapsing A × {0} in A × [0,1]. Double the endpoint e = (i,1) for one isolated i, using two open copies of Y identified on Y minus {e}. The union is compact, so the strategic k-Rothberger game is vacuous.

It is locally Hausdorff and the unmodified copy of Y is compact but not closed, since the other endpoint belongs to its closure. Both copies are connected and intersect. Removing the apex disconnects by separating a ray at an isolated j different from i. The endpoints indexed by I form a discrete subspace, forcing weight greater than the continuum.

Strong fan tightness is local. In Y the apex has a countable base by compactness of A, as do points on isolated rays. At (∞,t), t positive, choose from the nth accumulating set a point at positive height within 1/(n+1) of t avoiding all previously chosen isolated coordinates, which is possible by the cofinite neighbourhoods. This sequence converges. At first countable points use a decreasing base. Open copies transfer the assertion to the doubled space.

**Informal check**

The two compact open Hausdorff copies meet along the punctured cone, yielding compactness and connectedness while either copy is nonclosed at the opposite endpoint. Compactness leaves no legal proper k-cover. Deleting the apex separates an untouched isolated ray, and the discrete endpoint subspace bounds the weight below by the large index cardinal.

At the exceptional positive-height ray the successive choices avoid repeated isolated labels and control heights, so every cofinite-by-interval neighbourhood eventually contains them. First countability elsewhere and restriction to the open copies complete strong fan tightness. This uses a modified large cone and a separate selection argument.

## Proposed constructions

### A006

**Proposed construction.**

**Required**  [$LC$](../../../content/properties/lc.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [$\alpha_{4}$](../../../content/properties/alpha-4.md)

Let D = ℕ × ℕ and let M be a maximal almost disjoint family of infinite partial transversals of the rows (at most one point per row), by Zorn. In [0,1]^D × [0,1]^M take X the closed convex hull of 0 and v_d = (e_d, (1_{d∈A})_{A∈M}) for d ∈ D. It is compact Hausdorff, with an open convex neighborhood base relative to X, so these neighborhoods contract in themselves by straight lines and are simply connected.

Every row of vertices converges to 0 coordinatewise. Any subset meeting infinitely many rows contains the vertices of an infinite partial transversal, which meets some A ∈ M infinitely often by maximality. The A-coordinate prevents convergence to 0. Thus α₄ fails.

Project to the metrizable first factor. In a fiber over z write r_A = w_A − ∑_{d∈A} z_d, with w the second coordinate. These differences are nonnegative since the inequalities for finite partial sums hold on all generators and hence on X. Also ∑ z_d ≤ 1. For any finite F ⊆ M, let m_d be the number of its members containing d. The inequality ∑_{A∈F} w_A ≤ 1 + ∑_{m_d≥2}(m_d−1) z_d involves only finitely many coordinates by almost disjointness and holds on the generators. Thus ∑_{A∈F} r_A ≤ 1. In each fixed fiber the translated r-coordinates give the product topology and each point has countable support.

Every countably compact subset of a fiber is closed. To approach a closure point, successively approximate its coordinates within 1/n on the first n terms of enumerations of its support and of the supports of the first n already chosen approximants (using all terms for shorter lists). This gives a convergent sequence, whose limit must belong to the subset by countable compactness and Hausdorffness.

Now if B ⊆ X is countably compact and x ∉ B, its intersection with the fiber over x is closed. Take a closed neighborhood of x disjoint from this intersection. Its intersection with B projects to a countably compact, hence closed, metric subset missing the projection of x. This separates x from B, proving strongly KC.

Every nonempty compact subset C of a fiber has a relative Gδ point. Repeatedly restrict the remaining compact set to the exact values of finitely many r-coordinates at a point where their sum is within 1/n of the supremum of the total sum on the remaining set. This is possible by the finite-sum definition of the total.

After the restriction every coordinate outside that finite set is ≤ 1/n. The nested intersection is nonempty and a singleton, determined by countably many coordinate equalities. Finally take a subsequence with convergent projections. Its nonempty compact cluster set lies in one fiber. Choose a relative Gδ point there and use decreasing closed neighborhoods in X whose intersection meets the cluster set only in that point, by regularity.

Take successively later terms inside these neighborhoods. The resulting subsequence converges to the point, since compactness would otherwise give another cluster point outside some neighborhood. This proves sequential compactness and hence countable compactness.

Related arguments include [A015](homotopy.md#a015).

### A060

**Proposed construction.**

**Required**  [Homogeneous](../../../content/properties/homogeneous.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Sequential](../../../content/properties/sequential.md)

**Excluded**  [Fréchet–Urysohn](../../../content/properties/frechet-urysohn.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

Use S, the Sorgenfrey line with base [x,y). It is homogeneous and Lindelöf: choose one basic interval per point refining a cover, cover the union of their ordinary interiors by countably many of these, and the remaining left endpoints are countable since their right-hand interiors are pairwise disjoint.

S² has the uncountable closed discrete antidiagonal (use coordinate sums), hence is not Lindelöf. Let G be the group of finite subsets of N under symmetric difference, with final topology from K_m={F:|F|≤m} carrying the compact metric subspace topology from 2^N. This topology is sequential by the metric closed-set tests, and translations are homeomorphisms since on K_m they are ordinary continuous maps into some K_{m+r}.

Each convergent sequence is bounded in size: otherwise a subsequence of strictly increasing sizes missing the limit is closed by the K_m tests. Partition N into an infinite set of markers a_n and infinite disjoint pools P_n, n≥1. Let A consist of {a_n} united with n points of P_n, for all n. Each {a_n} is in its closure by moving the n points out to infinity, and these singletons converge to the empty set.

No sequence from A converges to the empty set because bounded size forces one of finitely many markers, and the topology refines the product topology. Now give S×G the topology of sequentially open sets for the ordinary product. This preserves exactly its convergent sequences, is sequential, and preserves the transitive translations.

The slices S×{g} keep their topology because S is first countable, hence the space is Lindelöf by countable union. The G slice also keeps its topology because G is sequential, giving the non-Fréchet witness. If every ω-cover had a countable ω-subcover the square would be Lindelöf: for each finite F choose an open U containing it whose square is covered by finitely many members of a given square cover (take a cover box around each ordered pair from F, at each point intersect the coordinate neighborhoods for all its occurrences in those pairs, and unite the resulting neighborhoods).

If U can be the whole space we are done, otherwise apply the ω-subcover property and combine the finite families. This contradicts the continuous projection of the square onto S².

### B083

**Proposed construction.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Inject ω₁ into the real line. Call a subset small when it is a finite union of pieces on each of which the injection is strictly increasing or decreasing in ordinal order. All such pieces are countable by separability of the real order. Use complements of small sets as the nonempty opens. Finitely supported permutations preserve the ideal, giving strong 2-homogeneity.

Countably many nonempty opens have a common point, so simply echoing wins strong Choquet, and no such family can refine the complement of a common point. Every infinite subset has an infinite small subset by the monotone subsequence theorem, necessarily closed discrete. Thus compact subsets are finite, and any nonempty filtered family of compact saturated sets has a least member by taking a member of minimum size.

For fan tightness at x, if no A_n includes x, each is nonsmall. Choose a finite subset of A_n not coverable by n+1 monotone pieces. Such a witness exists by compactness of the product of finite colour sets, colouring each point by a piece and direction and forbidding inconsistent pairs. If every finite subset were coverable with n+1 pieces then all of A_n would be.

The union of the chosen sets is nonsmall and hence dense. If x belongs to any A_n simply select it. For ω-Rothberger divide the turns into countably many infinite rounds. Select arbitrarily in the first. In each subsequent round handle every finite subset of the countable union of complements of earlier selections, one per turn. The part of any given finite set ever omitted has appeared among the complements by a finite round. A later selection covers that part, and automatically the rest.

### B103

**Proposed construction.**

**Required**  [Second category](../../../content/properties/second-category.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Strongly connected](../../../content/properties/strongly-connected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [First countable](../../../content/properties/first-countable.md)

On the ordinals below κ=c⁺ introduce one partial binary coordinate per unordered pair of points. Initially set opposite bits in that coordinate on disjoint bounded ordinal-open neighbourhoods of the two points. Realize every countable assignment on coordinates at a fresh successor ordinal higher than all initial bounds of those coordinates, assigning just the requested additional bits there.

This recursion is possible because there are κ requests, by boundedness of countable subsets of κ and c^ℵ₀=c. Leave other entries undefined. Now use the topology of finite positive bit prescriptions, requiring the listed coordinates to be defined with the specified values. It separates points by construction and is coarser than the ordinal topology, since each bit set is ordinal-open.

Thus it is sequentially compact by the constant or increasing subsequence argument and boundedness of countable suprema. Each countable list of dense open sets can be met by a nested sequence of basic prescriptions extending each other, whose countable union is realized. Thus it is of second category.

For any two basic opens a limit ordinal above the initial bounds of their coordinates is in both closures. Indeed its entries there are undefined, so any finite neighbourhood prescription is compatible with each open separately. Hence all continuous real functions are constant, as disjoint closed neighbourhoods of different values are impossible.

Finally if x had a decreasing countable neighbourhood base U_n, take an open V about another point with x outside its closure by Hausdorffness. Pick y_n in the intersection of the closures of U_n and V. A convergent subsequence has limit y in the closure of V distinct from x. Disjoint open neighbourhoods of x and y then contradict both eventual membership near y and membership in the closures of the shrinking U_n.

### B119

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Injectively path connected](../../../content/properties/injectively-path-connected.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Let P be [0,ω₁]² with the upper right corner removed, collapsing the top edge to A and the right edge to B separately. It is Hausdorff. The opposite strict order regions separate the edges, and bounded rectangles separate interior points from them. Write I=[0,ω₁)² for the interior part. Every real continuous function on P has equal values at A,B.

Otherwise choose open inverse images of two intervals with disjoint closures around those values. Starting at a countable ordinal, alternately increase the second and first coordinates strictly beyond both current coordinates to land in the corresponding edge neighbourhood. Both subsequences converge to the diagonal pair of their common countable supremum, impossible.

P and I are sequentially compact by monotone subsequence extraction (for P use a constant subsequence at an edge or pass to I). Take Y the subspace of (P×[0,1])^ℕ with at least one P-coordinate different from B. Map it onto X with quotient topology by this rule. For y=((q_i,t_i)) let n be the first index with q_n≠B and λ the product t_0⋯t_n.

Output p if q_n=A or λ=0. Otherwise output (q_n,λ,z), where z is the unchanged infinite tail after n. All interior q, positive λ≤1 and tails including all-B tails are allowed. Every point has a representative in the sequentially compact subspace q_0 in I∪{A}, hence X is sequentially compact by coordinate diagonalization.

To check Hausdorffness, for two ordinary outputs choose disjoint open boxes D,E around their normalized triples (q,λ,z), keeping their first coordinates in bounded open parts of I and weights bounded below away from zero. Choose an open neighbourhood W of B avoiding those first-coordinate parts. Lift a box to the open union in Y over m≥0 where q_i lies in W for i&lt;m and (q_m,t_0⋯t_m,tail after m) belongs to the box.

These unions are saturated, since stripping an initial string of B's and multiplying the weights leaves the test unchanged, and a representative of p never passes it. They are disjoint since witnesses at different indices would put a tested first coordinate in W. For p versus an ordinary output use E as above with weights &gt;δ&gt;0, choose disjoint open collars of A and B away from E's bounded first-coordinate part, and use the B collar as W.

Use for D all triples with first coordinate different from B and either in the A collar or of weight &lt;δ. Its same open lift contains every representative of p at the first non-B test. It misses the E lift, since a test of weight &lt;δ keeps later weights &lt;δ and the A collar misses W. This proves separation.

Every continuous real function on X is constant, because for an ordinary x prefacing a fixed representative by (q,1) gives a continuous map from P taking A to p and B to x. Consequently X is basically disconnected. For each fixed pair (q,z) the outputs with that pair form together with p an injective continuous interval parametrized by weight, using p at zero, directly by the quotient map.

Different such intervals intersect only at p, so join points along one or concatenate two subintervals through p to obtain an injective path. To see noncompactness take outputs with q=(ξ,0) for ξ&lt;ω₁, weight 1 and constant tail (B,1). They form a closed copy of [0,ω₁). Indeed for any relatively closed set of indices the corresponding inverse image in Y consists of strings with every weight 1, exactly one non-B coordinate and that coordinate in the specified part of the bottom edge.

This is closed in Y, since an all-B string is excluded and the specified bottom-edge part is closed off B. The parametrization is continuous by taking n=0. Thus X is noncompact. A countably compact T₁ D-space would be compact since every closed discrete subspace is finite, and assigning one cover member per point would give a finite subcover.

Related arguments include [B100](homotopy.md#b100).

### C002

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Metacompact](../../../content/properties/metacompact.md)

**Excluded**  [$G_\delta$ space](../../../content/properties/gdelta-space.md)

Let K be the compact lexicographically ordered split interval [0,1]×{0,1} with the two isolated extremes removed. It is Hausdorff and first countable, with a countable π-base consisting of inverse images of rational intervals in (0,1) under the coordinate projection. Take M=K²×R and the open core Y=K²×Q in the space to be constructed.

For each pair of members of the countable product π-base of M choose a fresh point of each member outside Y, with all these chosen points distinct, and introduce one new point b for the pair of chosen points. Its basic neighbourhoods consist of b and the trace on Y of the union of neighbourhoods in M of its two chosen points.

No other new points belong to them. This is first countable and Hausdorff by disjoint neighbourhoods of distinct finite sets of centers in M, so countable local bases witness the closed pseudocharacter. Each nonempty open set contains the trace of a π-base member, since Y is dense in M and dense in the constructed space.

The b for a given pair of such members lies in both closures. For any open cover enumerate the new points and choose at the nth a refining basic neighbourhood missing the first n rational levels of Y. These choices are point finite. On the open metrizable-factor product Y, regular and Lindelöf as a countable union of compact Hausdorff levels, take a locally finite open refinement of the restricted cover.

Together the two families are point finite. Finally K² is not a Gδ space. Over the closed antidiagonal x+y=1 in the coordinate square, take the uncountable set of pairs of upper copies of interior coordinates. This set is relatively open and discrete there, by one-sided intervals looking to the right in both factors. It cannot be Fσ there, since closed subsets contained in it are compact discrete and finite. The Gδ-space property is hereditary, and Y contains a copy of K².

### C071

**Proposed construction.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Scattered](../../../content/properties/scattered.md)

Let D be Cantor space as a set and let I consist of sets having only finitely many accumulation points in its usual compact metric topology. This ideal contains only countable sets (the isolated part of any set is countable). Make D discrete and add p with neighbourhoods omitting members of I. This Hausdorff space Y is monotonically normal by assigning singletons at isolated points and U itself at p.

It has countable tightness since infinitely many distinct usual accumulation points are witnessed by countably many converging sequences. It is anticompact since every infinite subset of D contains an infinite member of I by usual sequential compactness, and that member is closed discrete in Y. It cannot be Lindelöf Σ.

Indeed each compactum in such a presentation would be finite. If all finite intersections of the countably many network sets containing one nonempty K were infinite, distinct choices from successive initial intersections would eventually be in every open superset of K. The sequence together with K would then be infinite compact.

Hence finite intersections which are finite would cover Y, impossible. Take X=Y ⊔ [0,1], still monotonically normal and countably tight, now nonscattered. Closed subspaces inherit Lindelöf Σ by intersecting the covering compacta and network and adding the open complement to test neighbourhoods, so X still fails it.

In the k-game always choose one member containing [0,1], p and a prescribed finite subset of D. Each complement is countable. Schedule every finite subset of the union of past complements eventually, by enumerating the finite subsets of the first n complements at stage n and using a pairing schedule with tasks performed later than their creation. A finite subset of D has its portion in the eventual union covered in one such turn, and its remaining points belong to every chosen set. All compact sets are therefore covered in the required single-member sense.

### C087

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [KC](../../../content/properties/kc-space.md) · [Menger](../../../content/properties/menger.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

On R let the proper closed sets be the ideal of subsets with countable usual closure. All nonempty opens are cocountable and dense, giving anti-Urysohn and Menger (start with one nonempty selection and cover remaining points one at a time). Every subset outside the ideal contains a countable usually dense subset, still outside the ideal and therefore dense in this topology.

This gives countable tightness. Every infinite subset contains a sequence of distinct points with countable usual closure, either converging or escaping to infinity. Its range is closed discrete in the new topology, so no infinite subset is compact. Finite sets are closed, proving KC. Every point-finite open family is finite, since countably many nonempty opens have a common point. The cover by complements of tails of the natural numbers has no finite subcover, hence no point-finite refinement.

### D060

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

Use the remote point theorem of van Douwen and Chae–Smith: a nonpseudocompact Tychonoff space of countable π-weight has a point of its Stone–Čech remainder outside the closure of every nowhere dense subset. Let D be countable dense in the Cantor space K. For each x in D apply this to Y_x = K minus x, which is second countable and has an unbounded reciprocal-distance function.

Choose such a point p_x. Its image under the extension to K is x, since all other points have compact neighborhoods within Y_x. For each regular open W in K let W\* consist of the x in D with p_x in the Stone–Čech closure of W intersected with Y_x. This rule preserves finite Boolean operations: boundaries are nowhere dense, and for closed sets of a normal space the intersection of their Stone–Čech closures is the closure of the intersection (by normal separation away from an open neighborhood of the intersection).

Thus at each point exactly one side of a regular-open split is chosen and the test respects intersections. Also W intersected with D is contained in W\*, which is contained in the ordinary closure of W. Give D the topology with these sets as clopen base. It is Hausdorff, crowded, and extremally disconnected: the closure of a union of W_i\* is the star of the interior of the ordinary closure of the union of the W_i, since every basic neighborhood meeting this star meets some W_i\* by ordinary density.

Any A in D ordinarily nowhere dense in K is closed in this topology. For x outside A, the closure of A in βY_x misses p_x. Choose a neighborhood of p_x with closure disjoint from that closure. Its trace on Y_x is open in K and regularizing it in K gives W with x in W\* and ordinary closure missing A. Now if x accumulates A without belonging to it, every basic W\* about x has A intersected with W\* somewhere dense in K by the preceding observation.

Since W\* is contained in the ordinary closure of W, some ordinary cylinder inside W meets A infinitely. The countable list of all infinite intersections of A with ordinary cylinders therefore witnesses Pytkeev. Finally take an uncountable disjoint topological sum of copies of D. Pytkeev and extremal disconnectedness hold componentwise and there are no isolated points. Each subspace is a sum of regular second countable or countable regular pieces, hence paracompact Hausdorff and collectionwise normal. The finite unions of whole components form a k-cover from which no countable choices cover the points.

### D070

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Has a countable network](../../../content/properties/countable-network.md)

Use a set of cardinality greater than the continuum with the topology of complements of the ideal I generated by the finite sets and a maximal almost disjoint family M of countably infinite subsets (also include the empty open). Nonempty opens are co-countable and dense. It is T₁, so a countable network would distinguish all points by membership patterns and bound its size by the continuum.

Every infinite subset contains an infinite closed discrete countable subset of some M-member. Thus countably compact sets are finite and closed. Every I-positive set meets infinitely many M-members infinitely, by repeatedly applying maximality outside finitely many members. The union of countably many such intersections is a countable positive, hence dense, subset.

Ideal sets are closed, proving countable tightness. In a cover of the deleted square choose one nonempty basic rectangle trace in a member. Its complement lies in countably many horizontal and vertical lines because the factors are co-countable. Each such line with its diagonal point removed is Lindelöf since all nonempty relative opens are co-countable, giving a countable subcover.

### D117

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Let D be an uncountable vector space over the two-element field and X its countable direct sum. Take the group topology generated by the discrete coordinate maps and all algebraic linear functionals X→F₂. It is Hausdorff and homogeneous by translations, with no countable neighbourhoods since finitely many linear equations on an unrestricted later coordinate leave uncountably many solutions.

Any injective sequence has a linearly independent subsequence, and an alternating assignment on it extends to a linear functional. Thus it cannot converge. Every convergent sequence is eventually its limit by Hausdorffness and this exclusion. Compact subsets embed by the identity in the metrizable product of discrete D's, so are finite.

The sets of vectors supported in the first n coordinates are closed discrete (fix the first n entries to meet at most one such vector). Their singleton families form a σ-locally finite k-network. Every subspace admits pairwise disjoint clopen refinements of open covers. At each point choose a relative basic clopen neighbourhood refining the cover and prescribing the first n coordinates, with n past its support.

Within any fixed n these are disjoint, with at most one per length-n prefix, and their union is clopen by the clopen partition into prefixes. Subtract all earlier levels from each level's sets. This gives hereditary paracompactness and, for X, a point-star refinement as required for full normality together with T₁.

Finally for countable tightness translate the closure point to zero. For each n let the test parameters be n-tuples of linear functionals. They form a compact space as the linearity equations are closed in a product of finite spaces. For each a of the given subset vanishing in the first n coordinates, the parameters all of whose functionals vanish on a form a clopen set. These cover the parameter space by closure at zero. Retain finitely many such a by compactness and take the countable union over n. This still meets every basic neighbourhood of zero.

Related arguments include [D098](symmetry.md#d098).

## Proposed obstructions

### A044

**Proposed obstruction.**

**Required**  [Has closed retracts](../../../content/properties/closed-retracts.md) · [Collectionwise Hausdorff](../../../content/properties/collectionwise-hausdorff.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md)

**Excluded**  [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

Singletons are retracts and thus closed. Every two-point set is closed discrete, so the space is Hausdorff. Extremal disconnectedness gives clopens separating points by closing one of two disjoint neighborhoods. Write D for the nonisolated points. Suppose x∈D is in the closure of D minus x. Constant-sequence fan tightness gives countably many a_j there accumulating at x.

Take decreasing clopen neighborhoods U_n of x excluding the first n of them, and use fan tightness on {a_j}∩U_n to get a set B accumulating at x and discrete: around each a_j only finitely many early selections need be excluded as a neighborhood misses all later ones. Enumerate B without repetitions as b_i and give these points disjoint clopen neighborhoods V_i missing x.

For this take the finite batches in successive disjoint clopen annuli. Indeed B is contained in U₀ (take U₀=X), misses the intersection, and is finite outside each U_n. Thus each annulus U_n minus U_{n+1} contains only finitely many centers, separable there by clopens. For each n the union of the V_i minus their centers over i≥n accumulates at x because all centers are nonisolated.

Fan tightness gives F accumulating at x meeting each V_i finitely and avoiding b_i. Separate each such finite set and b_i by disjoint opens inside V_i, and unite the corresponding sides. The two disjoint opens have x in both closures, impossible. Thus D is closed discrete. k-Lindelöf implies Lindelöf by taking finite unions of a given open cover (unless already finitely coverable), so D is countable.

For each d∈D take an open neighborhood avoiding the others. Countable tightness gives countably many isolated points there accumulating at d. Their closure is open and contains only them and possibly points of D, so is countable. Together with the isolated singletons this shows local countability, hence countability by Lindelöfness. Countably many clopens separating pairs now give a continuous injection into the separable metric Cantor cube.

### A046

**Proposed obstruction.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

In an extremally disconnected space two points with disjoint open neighborhoods are separated by a clopen. Thus any equivalence class of points with identical clopen memberships is closed and discrete by local Hausdorffness. A relatively compact part A as in the question meets each such class finitely: cover by the complement and neighborhoods isolating its individual points.

Suppose A infinite. It therefore meets infinitely many classes and we can choose disjoint clopens C_n meeting A by repeatedly splitting a clopen meeting infinitely many classes into two nonempty-on-A clopens and retaining a side meeting infinitely many classes for the next split. Map X continuously into 2^{ω₁} so that C_n map to the n-th member of a countable dense family of binary vectors.

Such a family exists: identify the coordinates with distinct binary reals and take vectors of membership in each clopen of Cantor space. For each coordinate use as its 1-set the clopen closure of the union of C_n with corresponding bit 1, valid by disjointness and extremal disconnectedness. For any relatively compact A and continuous f to a Hausdorff target, every point in the closure of f(A) lies in f(X): otherwise choose neighborhoods at each x whose images avoid a neighborhood of the missing point, and use a finite subfamily covering A.

Thus this map is onto. Lift the vectors v_α characteristic of initial segments [0,α), α&lt;ω₁. Uncountably many chosen lifts lie in a single relatively compact part by the countable covering assumption. The all-ones vector lies in the closure of their images by unboundedness. There is a point over it in the closure of those lifts: if none, cover points outside that closure by its complement and points in it by neighborhoods whose images avoid neighborhoods of all-ones, then use a finite subfamily covering the part as before.

Countable tightness now gives a countable subset of lifts whose images accumulate at all-ones, impossible since their initial segments are bounded. Hence all parts are finite and X countable. Excluding countable infinity leaves a finite locally Hausdorff space, T1 and discrete, which is CGWH.

### C022

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

Monotone normality gives hereditary normality and Hausdorffness by restricting the operator to subspaces (lift open neighbourhoods to ambient ones) and taking unions of its values avoiding the opposite closed set. No infinite compact subset exists. Otherwise choose countably many points d_n of that compact set in pairwise disjoint ambient opens U_n, by repeatedly splitting off an open piece from an infinite remainder near a cluster point.

For each member A of a continuum-sized almost disjoint family of infinite subsets of N (use branches of the binary tree coded by initial segments), take a cluster point p_A of the corresponding d_n in the compact set. Extremal disconnectedness ensures the open closure of the union of U_n for n in A contains p_A but none of the other p_B, using disjoint tails.

The subspace of all d_n and p_A has a closed discrete set of size continuum, the p_A, and countable dense set of d_n. Normality would extend every binary assignment on that closed discrete set to a real continuous function by Urysohn's lemma, impossible by cardinality since the functions are determined on the countable dense set.

Now all covering compacta of the Lindelöf Σ presentation are finite. For each nonempty such K, some finite intersection of the countable network sets containing K must be finite. Otherwise choosing distinct points from successive initial intersections gives a sequence eventually in every open superset of K.

Separating the finitely many points by disjoint open sets, an infinite subsequence in one such set converges to its distinguished point (shrink just that one set). This contradicts absence of infinite compact subsets. Thus X is a countable union of finite sets. Being not countably infinite it is finite Hausdorff, so has the Pytkeev property vacuously.

### C109

**Proposed obstruction.**

**Required**  [Locally path connected](../../../content/properties/locally-path-connected.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Selectively sequentially pseudocompact](../../../content/properties/selectively-sequentially-pseudocompact.md)

**Excluded**  [Strongly Fréchet–Urysohn](../../../content/properties/strongly-frechet-urysohn.md)

Monotone normality gives hereditary normal Hausdorffness by restricting the operator to subspaces and taking unions of its values avoiding an opposite closed set. Selective sequential pseudocompactness makes every real continuous function bounded, by testing open inverse images of increasing lower bounds on its absolute value. Thus X is countably compact: otherwise a sequence with no cluster point gives a countable infinite closed discrete subset, on which an unbounded real function extends by the Tietze extension theorem.

Use the Balogh–Rudin covering theorem for monotonically normal spaces: every open cover has a σ-disjoint open partial refinement with remainder a discrete union of closed subspaces homeomorphic to stationary subsets of regular uncountable cardinals. In particular, every separable monotonically normal space is Lindelöf.

Each disjoint family of nonempty opens is countable, and so is each discrete subspace since the monotone operator expands point-isolating neighbourhoods into pairwise disjoint opens. This rules out each stationary remainder piece, which contains an uncountable discrete subspace by recursively picking ordinals beyond all earlier ones and their supremum. Consequently closures of separable subspaces in X are compact, being separable, closed countably compact, and Lindelöf.

Fix x and decreasing sets A_n with x in every closure. Apply the covering theorem in X minus {x} to opens whose X-closures miss x. Let V be its σ-disjoint partial refinement, with totally disconnected remainder R. For each member V choose a continuous f_V:X→[0,1] vanishing at x and equal to one on its closure.

Recursively choose a path P_n from x to a_n∈A_n in an arbitrarily prescribed open neighbourhood of x, possible by local path connectedness. After each path list the countably many V meeting it, countable by separability of the path and σ-disjointness. At turn n≥1 prescribe the intersection of {f_V&lt;1/n} for the first n entries of each earlier list.

The closure L of all paths is compact by the preceding paragraph. The intersection K of the closed tail unions (closures of ⋃_{n≥m}P_n) is a connected compact set containing x, since the paths share x. Every V meeting L meets some path by openness in X, and the corresponding f_V vanishes on K by construction.

Hence K minus {x} is contained in R, so is totally disconnected. A nonempty locally compact Hausdorff totally disconnected space has compact open neighbourhoods, which here would be clopen in K and miss x. Thus K={x}. Compactness of L forces the paths eventually into each neighbourhood of x, yielding a_n→x. This is strong Fréchet–Urysohn.

### D037

**Proposed obstruction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Lindelöf $G_\delta$ modification](../../../content/properties/lindelof-gdelta-modification.md)

The zero-set condition implies disjoint closures of disjoint cozero sets since the containing zero sets are closed. In a functionally Hausdorff F-space with countable strong fan tightness no two disjoint subsets of the punctured space at x can both accumulate at x. Otherwise take countable subwitnesses A,B by the constant sequence version of tightness.

By summing bounded nonnegative separating functions with summable positive coefficients obtain a continuous f vanishing at x and positive on A union B. For every n≥1 each of A and B restricted to 0&lt;f&lt;1/n still has x in its closure. Apply strong fan tightness separately to get selections D,E with x in both closures and only finitely many selected points where f≥ε for any ε&gt;0.

The countable selected union can be separated by a continuous map to a metric space, using f and countably many pair-separating functions. In the region where the first coordinate is positive its image is closed discrete, since locally only finitely many selected points occur. Thus D and E have disjoint open neighbourhoods in the metric target (separate their images within that open region).

Their preimages are disjoint cozero sets with x in both closures, impossible. Consequently each nonisolated point has a countable neighbourhood. Indeed take a countable punctured closure witness and the remaining punctured complement cannot accumulate there. Also k-Rothberger implies Lindelöf. A cover with no finite subcover gives a k-cover by finite unions, and the constant game sequence yields a countable subcover after expanding the unions. A locally countable Lindelöf space is countable, so its Gδ modification remains Lindelöf.

Related arguments include [D094](diagonal.md#d094).

### F019

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Urysohn](../../../content/properties/urysohn.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Urysohn gives T₁ and hereditary collectionwise normality gives hereditary normality by applying it to two disjoint closed sets. In particular the space is completely regular. If K were infinite compact, find disjoint cozero sets U_n meeting it, by repeatedly splitting an open region meeting K infinitely into two disjoint open parts, one meeting K infinitely (keep a neighbourhood of a cluster point) and shrinking the other to a cozero set.

Choose d_n in K∩U_n. For any A⊂ℕ the union of U_n over A is cozero by a uniformly convergent sum of bounded nonnegative functions. Its closure is clopen, and disjoint index sets have disjoint such closures since each union misses the other's open closure. For continuum many infinite pairwise almost disjoint A (the finite prefixes of distinct binary branches), pick a cluster point p_A of the corresponding d_n in K.

It lies outside D={d_n}, lies in the clopen closure for A, and misses that for each other branch since deleting finitely many indices does not affect clustering. Thus in D∪{p_A} the points p_A form a closed discrete set of size continuum, with D countable dense. Normality would extend every binary assignment on this closed discrete set to a continuous real function by Urysohn's lemma, impossible since D determines such functions.

All compact sets are therefore finite and there is no injective convergent sequence. Now take a compact K of the Lindelöf Σ cover. If no finite intersection of network members containing K is finite, choose distinct points successively from the first n such members intersected together. The sequence is eventually in every open neighbourhood of K.

As K is finite in a Hausdorff space, pass to a subsequence in one of finitely many disjoint open neighbourhoods of its points. It converges to that point by shrinking just its neighbourhood in the union. This is impossible, so K is contained in a finite such intersection of finite size. There are only countably many intersections, whence the space is countable.

A countable strongly Choquet T₁ space has dense isolated points, since on an open set without isolated points the first player could avoid the successive points of an enumeration, defeating any replies. The isolated singletons thus give a countable π-base.

## Partial results and failed approaches

### A041

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

The Pytkeev condition forces T1 by applying it to singletons. In the regular extremally disconnected setting every discrete subset must be closed. Otherwise at a new closure point take the countably many infinite subsets supplied by Pytkeev, and recursively choose two fresh points of each. The two chosen countable sets both accumulate at the point, yet their union is discrete and admits pairwise disjoint neighbourhoods by regular shrinking in order.

The unions on the two sides have disjoint closures by extremal disconnectedness, a contradiction. Hence every compact subset is finite and k-covers become ω-covers. What I lack is either a one-choice argument from the chain condition and Pytkeev for arbitrary non-discrete subsets, or a crowded example with a failing sequence of ω-covers.

### A052

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Hausdorff](../../../content/properties/t2.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

If the space were completely regular it would be finite. A nontrivially convergent injective sequence admits pairwise disjoint cozero neighbourhoods of its terms after leaving out the limit, by successive shrinking in the regular space. The even and odd unions would be disjoint cozeros with intersecting closures, impossible.

Sequential compactness then excludes every infinite subset. The stated T2 assumption does not supply these cozero neighbourhoods. I could not upgrade countable tightness and sequential compactness to the needed functional separation, or build a Hausdorff nonregular example avoiding it.

### A070

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Reznichenko forces T₁ and countable tightness. Collectionwise normality hence gives a Tychonoff space. Any countable discrete subspace D must be closed. In the open subspace obtained by deleting its accumulation points the singletons of D are a discrete closed family, so have pairwise disjoint open expansions by hereditary collectionwise normality.

If x were in the closure outside D, take the disjoint finite blocks supplied by Reznichenko. Choose cozero neighborhoods of their points inside the respective expansions. The unions over even and odd blocks are disjoint cozero sets, using summable bounded defining functions, with x in both closures, contrary to the F-condition. Thus all discrete subsets are closed by countable tightness and countable by the chain condition and collectionwise normality. I cannot pass from this to ω-Rothberger because the finite blocks witnessing accumulation for an arbitrary subset need not form a discrete set.

### B056

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Pseudonormal](../../../content/properties/pseudonormal.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

**Excluded**  [$G_\delta$ points](../../../content/properties/gdelta-points.md)

Reznichenko forces T₁ by testing a singleton, and pseudonormality then gives regular Hausdorff separation. Every discrete subspace must be closed. Otherwise at a limit point outside it take the required disjoint finite blocks. Their countable union is discrete, so its points admit pairwise disjoint open expansions by enumerating them, taking neighbourhoods with closures missing all the other points and avoiding earlier closures.

The unions of the expansions over even and odd blocks are disjoint opens whose closures both contain the tested point, contradicting extremal disconnectedness. The obstruction to extending this argument is that blocks from a general accumulating set need not form a discrete subspace. In particular taking them from a countable union of clopen annuli does not ensure finite intersections with each annulus.

### C013

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Projectively Menger](../../../content/properties/projectively-menger.md)

Reznichenko implies T1 because no singleton could have an extra closure point witnessed by disjoint finite groups. Thus hereditary collectionwise normality implies Tychonoff. No countable discrete set can have an outside accumulation point: apply Reznichenko, choose pairwise disjoint cozero neighbourhoods of the discrete points by successively avoiding earlier closures and shrinking to exclude all other points of the set.

The unions over alternating finite groups are disjoint cozero sets whose closures both contain the point. However, the countable witness obtained from Reznichenko for an arbitrary set need not be discrete. I cannot force a discrete witness even using a non-Menger metric image.

### C025

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [F-space](../../../content/properties/f-space.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Countable](../../../content/properties/countable.md)

Removing indistinguishable multiplicities cannot by itself give uncountability, since at most countably many points can lie in nonsingleton classes if the complement of a countable set is totally disconnected. For a Tychonoff candidate, countable tightness and the F property force compact subsets finite: an infinite compact subset contains βN by splitting off points in disjoint cozero sets and separating complementary subsequences by their closures, whereas βN has uncountable tightness.

Thus k-Rothberger would amount to omega-Rothberger. I cannot produce an uncountable countably tight regular F example satisfying that selection condition or show it forces countability.

### C098

**Partial result or failed approach.**

**Required**  [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

An infinite compact subset is impossible: functional Hausdorffness gives a continuous injection into a cube, hence an infinite compact subset supplies infinitely many points in disjoint cozero neighbourhoods. Their closure contains βN by separation of complementary subsequences, conflicting with countable tightness from Pytkeev (choose countably many points from each witness).

For a countable discrete set accumulating outside itself in a completely regular candidate, one could split the infinitely many points in each Pytkeev witness simultaneously into two colours and separate the resulting sets by disjoint cozero unions, a contradiction. I cannot get the needed discrete set from a general Pytkeev witness, and functional separation alone need not give cozero neighbourhood bases.

### D071

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

I can get a conditional example under CH. In Cantor space construct a dense Luzin set L of size ω₁, also requiring for every closed nowhere dense F in any finite power that all tuples of distinct sufficiently late points avoid F. To do so list the countably coded meagre requirements in length ω₁. When introducing a requirement also introduce, for every coordinate choice, the meagre exceptional sets where fixing one variable would leave a nonmeagre section, and continue recursively in lower dimensions by Kuratowski–Ulam.

At each step choose a point in a scheduled cylinder avoiding the countably many previously protected meagre one-variable sets and protecting the remaining sections at it. Cycle the cylinders cofinally. This realizes the tuple condition in order of selection.

Lift each point of L to a regular-open ultrafilter extending its ordinary neighbourhood filter. Give L the clopen tests of membership in each regular open's Boolean-algebra element. This topology contains the old topology, and every nonempty basic open contains the ordinary trace of a nonempty open set, since a finite intersection of tests is a nonzero regular-open element and its ordinary points necessarily pass the test.

The closure of any open is the clopen test of the supremum of its basic tests, by density of ordinary traces and the Boolean operations. Thus it is extremally disconnected Hausdorff. In any family of refined open sets the union of their ordinary interiors is ordinary dense in their union and thus misses in that union at most an ordinary nowhere dense trace, which is countable.

Second countability of the old topology then gives a countable subfamily with the same union. Hence the space is hereditarily Lindelöf and regular, so hereditarily paracompact and hereditarily normal. It has Gδ diagonal by the injection into Cantor space. Compact subsets are finite since they embed as ordinary compacta and extremal disconnectedness precludes injective convergent sequences here (separate alternate terms of a subsequence by disjoint open unions).

For the additional Pytkeev property the lifts can be chosen under CH so every ordinary nowhere dense trace is closed discrete. Interleave the assignment of the regular-open tests with a list of all ordinary closed nowhere dense F. At F there are countably many previously assigned tests, imposing at each point a proper filter together with its ordinary neighbourhoods.

For every x in the countable trace of F and each finite filter condition there, repeatedly choose pairwise disjoint clopen cylinders avoiding F in the corresponding ordinary open, tending in distance to x as the request index increases. This is possible because x is in the ordinary closure of each such condition and finitely many earlier cylinders miss x.

For each x the union of its cylinders has boundary contained in {x}. Its regularization can be assigned positive at x and negative at the other trace points, consistently for all x, since each previous finite condition at x meets its own union arbitrarily close to x; elsewhere choose any consistent extension.

Other regular opens can be assigned successively by arbitrary filter extensions. This makes the space nodec. Given x in cl A outside A, the intersection of A with any open neighbourhood of x is not nowhere dense, since otherwise it would be closed. Thus within that neighbourhood some ordinary basic open has infinitely many A-points, by the ordinary π-base and crowdedness.

Enumerating all such infinite basic traces on A gives Pytkeev. The space cannot be K-analytic, since upper semicontinuous compact values with no infinite compact union are locally of finite union on a metrizable parameter space (otherwise use a converging parameter sequence with infinitely many distinct selected points). Lindelöfness of the parameter would make the space countable. I cannot settle the other consistency direction or obtain this in ZFC.

Related arguments include [D025](game.md#d025), [D052](disconnection.md#d052), [D062](disconnection.md#d062).

### E030

**Partial result or failed approach.**

**Required**  [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

The Pytkeev condition rules out a countable discrete approach via disjoint cozero neighbourhoods. Indeed if A is such a set and x adheres to it from outside, split the countably many infinite Pytkeev witnesses simultaneously into two colours by choosing fresh points for each witness. Each colour then adheres to x, but the two countable unions of the cozero neighbourhoods are disjoint cozero sets, contradicting the zero-set condition.

In particular no injective sequence converges, since a continuous real function separating the countably many terms and limit can be obtained by a generic convergent weighted sum of pair-separating functions, and one can pass to terms in disjoint real intervals. The obstruction is that Pytkeev witnesses for a general adherence need not contain a family of points admitting disjoint cozero neighbourhoods and still accumulating at the same point. I cannot make that step or construct a k-Rothberger example with the required game failure.

### E059

**Partial result or failed approach.**

**Required**  [Reznichenko property](../../../content/properties/reznichenko.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [$k_2$-space](../../../content/properties/k2-space.md)

The finite-block requirement excludes nonclosed singletons and implies countable tightness by taking the union of the blocks. The partition requirement implies normality by repetition, so the desired space would be Hausdorff. In particular it cannot be sequential since the compact-domain tests include convergent sequences.

Even more, if a set A passed the compact tests without being closed then A itself would be sequentially compact: any sequence in it has a convergent subsequence and the compact set of that subsequence with its limit forces the limit into A. At an exterior closure point one has finite subsets of A meeting each neighbourhood eventually, but there need not be a choice of one point from each tending to that point. I do not know how to force such a selection or construct a normal example realizing this obstruction.

### E065

**Partial result or failed approach.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [k-Menger](../../../content/properties/k-menger.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md)

Pytkeev implies T1, hence normality gives Hausdorffness. A countable example is impossible since every subset would be a countable union of singletons and the same holds for its complement. The familiar metrizable connected examples with a dispersion point run into a k-Menger obstruction. In a metric space, if no neighbourhood at x has compact closure, choose for each n an infinite closed discrete set D_n within distance 1/(n+1) of x using noncompact smaller closed balls.

The complements of single points of D_n form a k-cover. For arbitrary finite selections the omitted single points from all the selected complements, together with x, form a compact set contained in none of the selected members. Thus k-Menger would force local compactness there. I cannot extend this shrinking-neighbourhood argument to just the Pytkeev property or find a different biconnected example.

### E071

**Partial result or failed approach.**

**Required**  [Arc connected](../../../content/properties/arc-connected.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Locally relatively compact](../../../content/properties/locally-relatively-compact.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md)

In a countably compact space a discrete family of nonempty closed sets must be finite, by choosing a sequence in distinct members and taking a cluster point. Hence the target obstruction is nonnormality. The plank [0,ω₁) × [0,ω₁] illustrates the obstruction via the diagonal and the upper edge but has uncountable tightness there. Passing to long intervals could give arcs without repairing that issue. Removing the upper end loses the pair of closed sets. I cannot preserve the obstruction while achieving local compactness and countable tightness together.

### E107

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Weakly σ-discrete](../../../content/properties/weakly-sigma-discrete.md)

The k-selection property implies Lindelöfness using finite unions of open covers without finite subcovers. The zero-set separation makes the space sequentially discrete: for an injective convergent sequence use countably many functions distinguishing its limit from the terms, giving a continuous map to a metric cube; extract a subsequence with strictly decreasing positive image distances to the limit, then use alternate disjoint open annuli to get cozero sets with a common closure point.

Countable tightness cannot simply replace sequences here, as a countable ultrafilter space demonstrates. I have no uncountable example defeating the discrete decomposition or proof that these covers force it.

### O004

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Regular](../../../content/properties/regular.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

Reznichenko gives T1 since a singleton cannot provide infinitely many disjoint nonempty finite blocks. Every continuous real function would have finite image. Otherwise pick points with values in pairwise disjoint open intervals, one per interval. A cluster point of these points exists by countable compactness and is not one of the chosen points.

Reznichenko blocks about it, split into even and odd blocks, give disjoint cozero sets by taking inverse images of the corresponding unions of intervals. Both closures contain the cluster point, contradicting basic disconnectedness. In a completely regular space infinitely many disjoint open sets would give a function of infinite image by summing scaled bumps. I could not justify that separation step from the stated regularity or find an example with a degenerate real-function algebra.

### O015

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

The absence of injective convergent sequences forces every point to lie below only finitely many points in specialization order, since a sequence chosen from its common neighbourhood intersection would converge. In the T1 case hereditary collectionwise normality gives regularity, and a relatively compact set then has compact closure by first refining an arbitrary cover by opens with subordinate closures.

This forces σ-compactness there. If the compact pieces were all finite the space would be countable, and countable dense homogeneity applied to X and X minus a nonisolated point would force discreteness, giving the forbidden fan tightness. I cannot exclude large compact pieces without sequences or bypass the issue using finite non-T1 specializations.

### O045

**Partial result or failed approach.**

**Required**  [Has closed retracts](../../../content/properties/closed-retracts.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md) · [Countably infinite](../../../content/properties/countably-infinite.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Closed retracts forces T1 by constant maps. The desired space is then sequentially discrete, and cannot be finite since finite T1 spaces are CGWH. I tried constructing successive discrete layers in which each layer is relatively compact by assigning limits for all free ultrafilters to points on the next one.

Tall dual ideals can suppress convergent sequences, but an iterated ultrafilter limit on a higher layer can coincide on the bottom layer with an already assigned ultrafilter. Moving that earlier point to the later limit while fixing the rest can then be a continuous retraction onto a nonclosed subset. I could not obtain the needed control of retracts together with countable tightness.

### O097

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [σ-space](../../../content/properties/sigma-space.md)

In a nondiscrete example countable strong fan tightness gives a nonisolated x accumulating on a countable set A missing it. Reapply the selection property to A intersected with decreasing neighbourhoods of x whose closures eventually exclude each member of A. The resulting countable set B still accumulates at x and is discrete since each of its points is away from a tail.

By regularity one can put pairwise disjoint cozero neighbourhoods around this countable discrete set by successively avoiding previous closures and all other B-points. Basic disconnectedness then makes the trace at x on B a free ultrafilter, since complementary parts of B have disjoint closures via those cozero neighbourhoods.

Selection from decreasing ultrafilter members must give a range still in that ultrafilter, in particular an ultrafilter pseudointersection. I do not know how to obtain the necessary ultrafilters in ZFC or assemble a non-σ-space satisfying hereditary collectionwise normality even assuming such filters.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
