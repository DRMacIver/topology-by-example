# Games and selection principles

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

A rule that can inspect earlier covers does not automatically give a Markov strategy.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O002

**Example.** [Lean term for this direction](../terms/o001.md#o002).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md)

**Excluded**  [2-Markov Menger](../../../content/properties/2-markov-menger.md)

Use the Stone space K of the complete atomless probability algebra of the Cantor space with fair coin measure, modulo null sets. It is extremally disconnected by completeness (the closure of a union of clopens corresponds to their join) and ccc by finite measure. No countable set is dense because for its nth point choose a clopen at the point of measure below 2^(−n−2), using cylinders.

The complement of their join is a nonempty clopen missed by that set. The cylinder coordinates give a continuous surjection q to the Cantor space. Every nonempty clopen has image of positive measure since any cylinder disjoint from the image is disjoint modulo null sets from the corresponding algebra element.

Its compact image thus has continuum size. Delete a countable dense subset of the Cantor space leaving P homeomorphic to Baire space. Take a section over P meeting every nonempty clopen in K by enumerating the at most continuum many algebra elements and picking unused projected values in P at each stage before filling the remaining fibres.

The resulting X is dense, hence ccc, nonseparable and extremally disconnected (disjoint opens of a dense subspace lift to disjoint opens). This gives basic disconnectedness and vacuous countable dense homogeneity. Each subset S of X is realcompact. For each point of K outside S a zero set containing that point misses S, using its q-fibre and, if necessary, a clopen excluding the unique member of S in the fibre.

Thus S is an intersection of cozero subsets of K, each realcompact by the closed graph embedding using reciprocal defining functions into K × ℝ. The diagonal of this intersection is closed in their product, giving realcompactness. Finally X maps continuously onto Baire space, which fails Menger by the covers bounding the nth coordinate on turn n and diagonalizing against finite choices. This rules out even a full-history Menger strategy.

**Informal check**

Completeness and finite measure give extremal disconnectedness and ccc. Small cylinder neighbourhoods with summable measures rule out a countable dense subset. The complement of any clopen image is covered by countably many disjoint-from-image cylinders, so the image has positive measure and continuum size.

The section recursion can meet every clopen while remaining injective under projection. Density transfers ccc and extremal disconnectedness, hence basic disconnectedness, and rules out countable dense subsets of the section. The zero-set separation for arbitrary subsets works even for points in occupied fibres. The reciprocal graphs and closed diagonal establish realcompactness. The coordinate covers pull back to defeat every finite selection and thus every 2-Markov strategy. The measure algebra and section construction are substantial.

### O074

**Example.** [Lean term for this direction](../terms/o068.md#o074).

**Required**  [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Rothberger](../../../content/properties/rothberger.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

**Excluded**  [Markov k-Menger](../../../content/properties/markov-k-menger.md)

Partition a set into continuum many countably infinite blocks. Nonempty opens have complements contained in finite unions of blocks, with no further restriction. Finite permutations preserve this topology, giving strong 2-homogeneity. The first choice from a sequence of covers leaves only countably many points to cover individually.

Each nonempty open is injectively path connected by assigning all interior times to distinct fresh blocks, avoiding the endpoints' blocks, since every proper closed set has finite preimage. For each n use a different block B_n and the family of complements of singletons from B_n. This is a k-cover because compact sets meet each closed discrete block finitely.

For arbitrary finite choices per round the collection of all omitted singleton points meets each block finitely, hence is compact: any nonempty open covers all but finitely many of them. No chosen member contains this compact set. Even the sequence selection principle fails.

**Informal check**

A nonempty first member can be chosen and leaves countably many points, giving Rothberger. Finite permutations realize the required ordered pairs, and fresh blocks inside a nonempty open set supply injective paths whose proper closed inverse images are finite. Each block is closed discrete and hence meets compacta finitely, verifying the singleton-complement k-covers.

For any response, all omitted points together meet each block finitely, so any nonempty member of a cover of that set covers cofinitely many points. This compact set is missed as a whole by every selection, also defeating the empty response. The tailored topology and simultaneous k-cover obstruction are non-immediate.

## Proposed constructions

### B027

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Markov k-Menger](../../../content/properties/markov-k-menger.md)

Let X be an uncountable set containing countably many disjoint countably infinite rows R_n. Nonempty opens are complements of subsets of finitely many rows together with finitely many extra points. All countably many nonempty opens intersect, so real maps are constant and echoing wins the strong Choquet game.

Finitely supported permutations are homeomorphisms, giving bihomogeneity. At x, if some A_n contains x, select it and choose arbitrarily elsewhere. Otherwise each A_n is not covered by finitely many rows and finitely many extra points, so choose a new point outside the first n rows at turn n. These points converge to x, giving countable strong fan tightness.

Compact subsets are exactly those meeting every row finitely. Rows are closed discrete, and one open cover member leaves only finitely many points of any such subset uncovered. To reduce a k-cover consider the compact sets containing the entire outside of the rows and an arbitrary finite set in each row.

They are cofinal and parametrized by a countable product of countable discrete sets, the finite subsets of each row. Containment in a given cover member is open in this parameter space since it is impossible or depends on finitely many rows. Second countability therefore selects a countable k-subcover. At turn n the complements of tails of R_n form a k-cover. Any finite selections miss a common point of that row. One missed point per row forms a compact set contained in no selection, defeating even unrestricted play.

### B050

**Proposed construction.**

**Required**  [Has a countable network](../../../content/properties/countable-network.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [2-Markov Menger](../../../content/properties/2-markov-menger.md)

Let Y be the countable product of real lines with a compatible bounded metric from a weighted sum of truncated coordinate distances. Choose distinct d_n forming a dense sequence with distances from d_n to d_{n+1} tending to zero. This is obtained by visiting a countable base in turn with successively finer finite chains, using path connectedness and small perturbations to avoid repeats.

Add isolated e_n. A base at the points of Y consists of open V in Y augmented by all e_n for which d_n or d_{n+1} lies in V. This is second countable. Continuous real functions agree at d_n,e_n,d_{n+1} for every n, hence are constant by density, giving the zero-set F property. Here is hereditary paracompactness.

In a subspace C union E with C contained in Y and E among the added points, refine any cover at C by countably many open V_i of Y whose augmentations refine the cover on the subspace, with V_i locally finite at each point of C even in Y. Indeed take the open union of all eligible V and use metric paracompactness and second countability there.

Remove from V_i all d_j outside C for j≤i, keeping coverage of C. Each d_j now meets only finitely many V_i. The augmented family on the subspace is locally finite at each e_j, and also at C. At a point of C take a ball meeting only finitely many V_i and augment the ball of half the radius. Any extra intersections come from only finitely many long edges, each incident with only finitely many V_i.

The remaining uncovered e_j can be covered singly, locally finitely since the augmented sets already form a neighbourhood of C. Finally the covers by coordinate bounds |y_n|&lt;m for positive integers m, augmented and with every e_j added to each member, defeat any finite selections by choosing each coordinate larger than all bounds selected on its turn. Thus even unrestricted Menger play fails.

### B058

**Proposed construction.**

**Required**  [Homogeneous](../../../content/properties/homogeneous.md) · [Locally arc connected](../../../content/properties/locally-arc-connected.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

Take a real normed vector space V of uncountable algebraic dimension. Declare the proper closed sets to be the ordinarily closed subsets contained in some finite-dimensional linear subspace. Finite unions and arbitrary nonempty intersections of these sets have the required form. Translations preserve the topology and act transitively.

Each finite-dimensional subspace has its usual topology. In any open set with complement contained in a finite-dimensional F, two distinct points x,y can be joined by the two segments through a point v outside the span of F,x,y. Their interiors avoid F, and the broken line is an embedded arc in a finite-dimensional subspace.

Each closed norm ball is compact in this topology, since after using one nonempty cover member the remainder of the ball is closed bounded in a finite-dimensional space and compact there. Covering successive balls wins the Menger game. Every countable family of nonempty opens has nonempty intersection, since countably many finite-dimensional spaces cannot exhaust V. Hence any point-finite open family has only finitely many nonempty members. The space is noncompact since a closed line is an ordinary noncompact real line, so metacompactness fails.

### B064

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [σ-connected](../../../content/properties/sigma-connected.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

Take disjoint uncountable sets C,D and a point p. Require every nonempty open set to contain all but countably many of C, and if it contains p also all but countably many of D. This defines a topology. Countable sets are closed and discrete, hence every convergent sequence is eventually its limit and every compact set finite.

Well-filteredness follows since a filtered family of finite sets has a least member by taking one of minimum size. Any two nonempty opens meet, so open closures are open. Every proper closed set meets C countably, so no countable partition into more than one closed piece exists. The subspace D is uncountable discrete.

For the k-game ask each turn for one member containing p and finitely many earlier omissions. Each chosen member omits only countably many points. Enumerate each such omission as it arises and at turn n require the first n points of every earlier enumeration, or all of it if shorter. Such a choice is legal since the prescribed set is finite. Each point ever missed is eventually always included, and all others are always included. This wins for all compact subsets.

### B071

**Proposed construction.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Markov k-Menger](../../../content/properties/markov-k-menger.md) · [Totally separated](../../../content/properties/totally-separated.md)

**Excluded**  [Collectionwise Hausdorff](../../../content/properties/collectionwise-hausdorff.md)

Take isolated points (n,m) in countably many rows, a point q_n for each row and one point p. A neighbourhood base of q_n adds to q_n any set in a fixed free ultrafilter on its row. A basic neighbourhood of p includes p and an ultrafilter member in each of cofinitely many rows, with no q_n. Whole rows with their q_n are clopen and the isolated singletons are clopen, giving total separation.

The set of p and all q_n is closed discrete, but every neighbourhood of p meets every neighbourhood of q_n for cofinitely many n, so collectionwise Hausdorffness fails. All compact sets are finite. Infinitely many special points already give an infinite closed discrete set. Among infinitely many isolated points either thin an infinite row to an infinite ultrafilter-small set or choose one per row in infinitely many rows.

Both give closed discrete sets by the bases. Add a disjoint compact Cantor set for cardinal continuum. The Cantor set together with the first n points of the countable part gives an increasing compact exhaustion cofinal for compact subsets. At turn n take a cover member containing that compact set, a winning Markov rule.

### B092

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Locally path connected](../../../content/properties/locally-path-connected.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Symmetrizable](../../../content/properties/symmetrizable.md)

Start with an interval with marked endpoint p. At each step attach countably many new parallel unit arcs from p to a designated old point q≠p, otherwise disjoint. Choose targets fairly so a fixed countable dense subset of every arc except p is eventually treated (dovetail over stage, arc and dense point).

Fix a free ultrafilter on ℕ. At each step an open set must restrict to opens of the old stage and of each new arc. If it contains p it must include the first half [0,1/2) on an ultrafilter-large set of the new arc indices, and if it contains q it must include (1/2,1] on an ultrafilter-large set. These tests define a topology.

On the union use the final topology testing each stage. Old opens extend by including the indicated half on all new arcs at each included endpoint, and disjoint opens can be extended disjointly this way. Each stage is Hausdorff by this extension for old pairs, ordinary interval separation for interior points on a new arc and arbitrary shrinking on a single exceptional arc for a new versus old pair.

Hence so is X. Path components of opens are open. Their restrictions to arcs are open by local path connectivity there, and every required half is joined to its endpoint inside the open set, so the same tests apply. Every continuous real function agrees at p and each q since every two neighbourhoods of them have intersecting closures, at a midpoint of some new arc.

The dense sets on the arcs therefore force constancy, giving basic disconnectedness. A countably compact subset must be in finitely many stages (otherwise a transversal of strictly increasing first stages of appearance is infinite closed discrete by the final topology). Within one batch it meets only finitely many new arc interiors.

Otherwise take one point on each of infinitely many such arcs and thin to an infinite set of indices outside the ultrafilter. This transversal and all its subsets are closed at that stage by the tests, and remain closed at later stages by taking full new interiors in their complements. Thus every countably compact subset is in finitely many compact arcs.

This makes it closed since a finite union of arcs is compact metrizable (a finite compact metric sum maps continuously onto this Hausdorff union). It also gives hemicompactness by enumerating the arcs, hence a winning strategy selecting one cover member containing the initial n+1 arcs on turn n. Finally take one point at parameter 1/4 on each arc of the first batch.

Its closure contains p but it is sequentially closed since a convergent sequence and its limit are compact and meet only finitely many of these points. In a symmetrizable space a nonopen set has a point with witnesses outside it in balls of radii tending to zero, giving a convergent sequence by the open-set test. This excludes symmetrizability.

### B110

**Proposed construction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Has a dispersion point](../../../content/properties/has-dispersion-point.md) · [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Fix a stationary costationary S in ω₁, using the usual stationary splitting theorem. Let T be the tree of nonempty countable closed subsets of ω₁ contained in S, ordered by end extension. Every chain is countable since an unbounded chain would have closed unbounded union in S. A useful fact about cones of extensions is that any countable intersection of dense upward-closed sets in a cone is dense there.

Indeed, starting above any node choose extension functions meeting each such set and going past any prescribed countable ordinal. Take a countable elementary submodel containing the data and starting node with δ its intersection with ω₁ in S, possible by stationarity since these intersections contain a club.

Inside it form a chain meeting the requirements and with maxima cofinal in δ. The union with δ added is the desired extension. Thus a countable union of nowhere dense sets in the cone topology is nowhere dense, since the intersection of the dense open complements of their closures is open as well as dense.

Now make T discrete and add q with neighbourhoods omitting finite unions of chains. This space Y is totally disconnected by its clopen isolated singletons and is strategically Rothberger by covering q then the countable remainder. It has countable strong fan tightness. For sets accumulating at q and missing it, each has arbitrarily large finite antichains by the finite chain decomposition theorem and compactness of finite colourings.

In a block of k successive turns choose k mutually incomparable nodes, one per set. Among incomparable candidates for the next choice each future set can lose unbounded width on restricting to nodes incomparable with a candidate for at most one candidate. Otherwise the future set would be covered by two bounded-width remainders and the nodes comparable with both candidates, which form a chain.

This gives the choices inductively. Use blocks of unbounded lengths. Their union cannot lie in finitely many chains. Cases where q itself can be chosen or the tested point is isolated are immediate. Every compact K in Y meets any chain only finitely because chains are closed discrete. If K_f as in K-analyticity existed, choose f_t with t in K_{f_t}.

Starting with a cone, choose a one-digit prefix whose nodes are dense in a subcone, using the countable-union fact above. Choose such a node there and continue in a cone strictly above it. The nodes of the selected prefix are still dense there, so some one-digit longer extension has nodes dense in a further subcone.

Iteration produces an increasing chain t_n with f_{t_n} converging to f. Removing a tail of this chain gives an open neighbourhood of K_f contradicting upper semicontinuity. Finally adjoin a generic point p to Y, taking the nonempty opens to be {p} union an arbitrary Y-open. This gives a connected space with dispersion point p.

The same strategic choices work, and at points of Y strong fan tightness is inherited unless p itself can be selected, which already suffices. The point p is isolated. K-analyticity would pass to the closed Y by intersecting the compact family with Y and extending each relative open by its open complement outside Y, impossible.

### C019

**Proposed construction.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Weakly Volterra](../../../content/properties/weakly-volterra.md)

Fix a free ultrafilter p on N. Give T = N^{&lt;ω} the topology in which an open set contains p-many immediate successors of each of its nodes. Each descendant cone (including its root) is clopen. An open neighbourhood of a node contains a clopen subtree rooted there, built by retaining at every included node all its successors belonging to the neighbourhood.

The rejected cones and the exterior of the initial cone form the open complement. Thus T is countable regular Hausdorff and hereditarily normal. It is extremally disconnected. Indeed, if a node outside an open U is in its closure, p-many successors are in the closure, since otherwise one could combine open neighbourhoods missing U on p-many successor cones.

Consequently the closure is open. A regular Hausdorff extremally disconnected space admits no nonconstant injective convergent sequence. Thin one to points in pairwise disjoint open sets by successively shrinking a neighbourhood of the limit with closure avoiding the last chosen point, taking later points inside.

The unions of alternate open sets would have closures meeting at the limit. Every countably compact subspace of T is therefore finite, since it would be countable, hence compact, and a countable compact Hausdorff space is first countable (a singleton is Gδ and compactness turns nested closed neighbourhoods shrinking to it into a local base).

Now take uncountably many clopen copies of T and one extra point r whose basic neighbourhoods contain all but countably many whole copies. This is Hausdorff and hereditarily normal. In any subspace with r, a closed set avoiding r lies in countably many copies, where normality separates the two closed sets, and the side containing r can take the entire remaining part.

Without r use the sum. The disjoint open copies preclude a countable network. A countably compact subset meets only finitely many copies, since from infinitely many one could select a sequence in distinct copies with no cluster point, even at r. Its clopen traces are finite, so it is finite and closed.

In the k-game always cover r. Each response may miss points only in countably many copies. Schedule all finite subsets of the countable union of copies so far excepted for inclusion in future responses, using a fixed enumeration of pairs (stage, index) with each request served after its stage. This wins because a finite set's members in never-excepted copies are covered automatically and the rest are eventually scheduled together.

Finally, in all copies take the nodes of even length and separately the nodes of odd length. Each union is dense as every node has successors in each neighbourhood. Each is Gδ since its complement is r together with a countable set per copy, a countable union of closed sets each containing r and at most one point per copy. They are disjoint.

### C063

**Proposed construction.**

**Required**  [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [F-space](../../../content/properties/f-space.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

Let I = N × N be discrete and take its Stone–Čech compactification. In βI put R_n equal to the clopen closure of row n, and C equal to the closed set of ultrafilters whose two coordinate projections are both free. Use X = C union all R_n. Since X is dense in the extremally disconnected βI it is extremally disconnected (closures of relative opens are traces of closures), hence an F-space.

It is Tychonoff σ-compact, hence productively Lindelöf by the compact times Lindelöf theorem. It is Dieudonné complete, for example by the standard theorem that Lindelöf Tychonoff spaces are realcompact, with the induced complete uniformity from a closed embedding in a product of real lines. In the strong Choquet game respond by a clopen neighbourhood of the mark inside the move, additionally inside R_n whenever the mark lies there.

If this ever happens, nested responses have a common point by compactness of that row. If it never happens the nested responses all meet C and compactness of C gives the common point instead. For each column m its clopen closure in βI meets X precisely in the discrete column itself. Thus every compact subset of X meets that column in finitely many points.

At turn m use the k-cover consisting of the complements in X of the column tails {(n,m) : n ≥ j}, j in N. For any responses with cutoffs j_m the closure in βI of the graph {(j_m,m) : m in N} lies in X. Indeed an ultrafilter there with principal column projection is a graph point and otherwise either its row projection is principal or both projections are free. This compact closure is contained in none of the responses. Even a predetermined sequence of covers defeats every strategy.

### C091

**Proposed construction.**

**Required**  [Fully normal](../../../content/properties/fully-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

Use a countable tree T in which each vertex has one parent, countably many numbered children, and all parent rays eventually merge. For example use a doubly infinite spine with the next spine vertex child 0 and attach ordinary countably branching descendant trees at all other slots. Fix a free ultrafilter p on N.

A set is open if at each of its points the indices of children in the set belong to p. Descendant cones including their roots are clopen (omitting one child is harmless), separate points and give Hausdorffness. Within a neighbourhood keep only the descendants reached from its point along paths entirely inside that neighbourhood.

This is open by the child rule and closed since every omitted descendant has a cone missing the retained set and the original cone is clopen. Hence T has a clopen base, is crowded and has Gδ points by countability. A point outside an open O belongs to cl O exactly when p-many children belong to cl O: if p-many children avoid the closure, combine open neighbourhoods of them missing O with the point itself.

For the converse every neighbourhood meets such a child's neighbourhood. Thus closures of opens are open. The space is homogeneous: match the parent rays from any two vertices, at each ancestor using a finite permutation of child slots to match the next vertex, and extend by matching numbered descendant trees on unused slots.

These permutations preserve p. Take the disjoint sum of c copies of T, still homogeneous, crowded, with Gδ points and open closures of opens. Disjoint opens have disjoint clopen closures, which are zero sets. Every open cover admits a partition by clopen sets refining it: in each copy take a countable clopen subcover refining the cover and subtract from each member all predecessors. A disjoint refinement is automatically a point-star refinement, and the sum is T1. Repeating the cover by copies defeats any finite-selection strategy, since countably many copies cannot cover the sum.

Related arguments include [C072](selection.md#c072), [C088](dense.md#c088), [C115](dense.md#c115).

### C093

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [strategically Menger](../../../content/properties/strategically-menger.md)

Write b for the least size of an eventually unbounded family in N^N. Build a ≤\*-increasing unbounded scale (s_α)_{α&lt;b} of strictly increasing functions by dominating all earlier functions and the next member of a fixed unbounded family at each step, with strict eventual growth. Identify them with their ranges in Cantor space and put Z={s_α}∪Fin, adjoining all finite subsets of N.

This space is not σ-compact. An uncountable compact subset would contain a Cantor subset avoiding Fin by the perfect set theorem and ordinary splitting off a countable set. Its increasing enumerations form a compact, hence bounded, set of functions. So its scale indices must be bounded below b by monotonicity and unboundedness, impossible for a Cantor set.

First all finite powers of Z have the stronger eventual finite selection property for arbitrary sequences of covers. Induct on the power k, starting with a singleton. Enumerate a countable subcover for each cover, and let f_x(n) be the least initial length covering the tuple x in each of the first n+1 covers, using that same length in each.

The tests f_x(n)≤l are open. Starting h(0)=0 choose h(j+1)&gt;h(j) so that if all k coordinates miss [h(j),h(j+1)), then f_x(j)≤h(j+1). This follows by taking cylinder neighbourhoods at the finitely many tuples of subsets of [0,h(j)). Choose α so that s_α(m)&gt;h((k+1)(m+1)) infinitely often, by unboundedness.

For any tuple of scale members with indices at least α and each sufficiently large such m, each coordinate has at most m points below h((k+1)(m+1)), indexing from zero. Among the intervals for j from m through (k+1)(m+1)-1 there is one missed by all coordinates. Hence f_x(m)≤h((k+1)(m+1)). Taking the next such m≥n gives a common eventual bound in n.

The remaining tuples are covered by fewer than b slices with one fixed coordinate in Fin or the earlier scale. Each slice has an eventual bound by induction applied to the restricted covers (replace finite selections by initial lengths, taking running maxima to cover also all earlier covers eventually). Those bounds have a common eventual upper bound by definition of b, giving the desired finite selections.

Now take a maximal almost disjoint family M of countably infinite subsets of Z, and let I be the ideal of subsets of finite unions of its members and finite sets. Refine Z to X by basic opens U minus E, U ordinarily open and E∈I. Each countably infinite subset meets some member of M infinitely, and each such intersection is closed discrete, proving anticompactness.

If x is in the closure of every A_n and none contains x, intersect A_n with its nth shrinking ordinary metric neighbourhood of x to get B_n outside I. Call M'∈M good when M' meets every tail union of the B_n in an infinite set. If infinitely many are good, choose distinct points on disjoint infinite collections of turns from each of countably many good members, by scheduling each member repeatedly and taking a fresh point on a later turn.

The resulting range meets infinitely many members infinitely, hence is outside I. If only finitely many are good, choose distinct points each turn avoiding their union. The range is again outside I since it meets each remaining member only finitely. Fill unused turns arbitrarily from B_n. The choices approach x in the ordinary topology and deleting any member of I cannot remove an entire tail, proving strong fan tightness. A turn containing x can instead select it directly.

The eventual finite selection property survives in all finite powers by induction on the power. Refine each cover by basic boxes and replace the boxes by their ordinary open envelopes. Apply the result for Z to those covers. Taking the chosen actual boxes gives eventual coverage except possibly on countably many coordinate slices, from the countably many deleted countable sets.

On each such slice use induction with the given covers, adding on turn n the finite selections for the first n slices. This covers each point eventually. For covers with no finite subcover, the finite unions must take infinitely many values since each is proper, yielding the stated Hurewicz condition.

Finally a winning Menger strategy on X would give one on Z via ordinary covers. In a second countable metric space such a strategy implies σ-compactness: at each finite history intersect over all next covers the closures of the unions of the strategy's replies. This closed intersection is compact since any open cover of it, enlarged by its complement, has an open refinement with each closure inside a member, so the reply to the refinement gives a finite subcover.

Second countability allows countably many next covers to witness the intersection. Branch on those covers at every node, yielding only countably many such compacta. Any point outside them all gives a branch avoiding that point forever. This contradicts the established failure of σ-compactness for Z.

### D065

**Proposed construction.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

**Excluded**  [Locally σ-compact](../../../content/properties/locally-sigma-compact.md)

On an uncountable set take an infinite maximal almost disjoint family M of countably infinite sets. Let I be the ideal generated by M and the finite sets. The nonempty opens are complements of members of I. Transpositions preserve I. Every infinite set has infinite intersection with a member of M, hence contains an infinite closed discrete subset, so compact sets are finite.

Nonempty opens are uncountable and cannot be σ-compact. An I-positive set has a countable positive subset by successively finding infinitely many distinct members of M meeting it infinitely (remove the finite union found so far each time), and retaining those intersections. Since positive sets are dense and ideal sets closed, tightness is countable.

In the game choose a nonempty member each time, requiring it to contain a finite set as follows. Enumerate each chosen member's countable complement as soon as it appears. At time n require the first n entries of all earlier lists, or all if shorter. Any finite set eventually has all its points that ever appear on a list included among these requirements, while its other points are never missed. This is a winning strategy.

### D092

**Proposed construction.**

**Required**  [Nodec](../../../content/properties/nodec.md) · [ω-resolvable](../../../content/properties/omega-resolvable.md) · [Pseudonormal](../../../content/properties/pseudonormal.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

For any dense L in Cantor space C use the following refinement. For each x in L take a remote point p_x in β(C minus {x}) outside C minus {x}. Here I use the van Douwen remote point theorem for nonpseudocompact spaces of countable π-weight, applicable since the punctured Cantor set is a countable topological sum of nonempty clopen compact pieces.

Remoteness means avoiding the Stone–Čech closure of every nowhere dense subset of the punctured space. The extension of the inclusion maps p_x to x, since other points have compact neighbourhoods in the punctured space. Use basic neighbourhoods at x consisting of x and the trace on L of any open neighbourhood of p_x in this compactification.

Away from x the trace is relatively ordinary open, and the extension to C shows that the ordinary topology is included. This gives a Hausdorff regular topology: shrink the compactification neighbourhood to one with closure inside it. Its trace has ordinary closure in C contained in the original trace on the punctured space together with x, as the compactification induces the ordinary punctured topology.

Each nonempty refined open contains a nonempty ordinary open trace by density, so the ordinary countable base traces give a π-base and there are no isolated points. Any refined nowhere dense A is nowhere dense in C since ordinary density in a nonempty open would give refined density there. At x outside A, remoteness gives a basic neighbourhood missing A.

Hence this space is nodec. Use countable dense L. The refinement is regular Lindelöf, hence normal. Colour L by countably many colours each meeting every ordinary basic open, possible by choosing fresh points for all pairs of basic opens and colours. This gives ω-resolvability. For x in cl A minus A, write O=int cl A.

The set A minus O is nowhere dense, hence closed, so each neighbourhood of x meets O. The sets A ∩ B for nonempty π-base members B inside O are infinite by crowdedness and T₁, and each neighbourhood contains one of these sets. This gives Pytkeev. Take a sum of uncountably many copies. It remains normal and hence pseudonormal, and has the three other local or colouring properties by working componentwise. All finite unions of components form a k-cover since a compact set meets finitely many components. Repeating this cover defeats every strategy since countably many choices miss a component.

Related arguments include [D036](assumptions.md#d036).

### F080

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [All compact subsets are countable](../../../content/properties/compact-sets-countable.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz](../../../content/properties/hurewicz.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

Use B=[0,1]×(Q∩[0,1]) with ordinary opens minus countable sets as a base. For each pair of nonempty basic rectangles from a countable base of the ambient square attach one vertex v with footprint a pair of distinct points, one in each rectangle, having irrational second coordinates. Neighborhoods of v are v plus the trace on B of an ε-neighborhood of that pair minus a countable set.

Every nonempty open contains a rectangle trace minus countably many points. The vertex for two such rectangles lies in both closures, proving anti-Urysohn. Countable sets are closed and discrete since each vertex neighborhood can omit all other vertices and arbitrary countably many base points. Thus compact sets are finite.

Enumerate the horizontal segments of B. At stage n cover B by small basic opens of diameter &lt;1/n and add one neighborhood per vertex missing the first n horizontal segments. Distinct base points eventually share no member, nor do a vertex and base point or distinct vertices. The unions of squares of members give a Gδ-diagonal.

For Hurewicz use each nth cover to cover the first n segments apart from countably many points via finite ordinary subcovers of ambient opens. Enumerate the resulting errors over all n together with all vertices, and augment the nth finite selection to cover the first n in this enumeration. This gives eventual coverage and infinitely many distinct unions, since no finite subcover was available.

In a T₁ space a Markov choice can guarantee at most one point at each turn, since two distinct points can be separated by the cover by their singleton complements. A point not guaranteed on any turn can be missed throughout. The space is uncountable, so no such winning strategy exists.

## Proposed obstructions

### A047

**Proposed obstruction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [strategically Menger](../../../content/properties/strategically-menger.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

Hausdorff extremal disconnectedness gives clopen separation of distinct points by closing disjoint neighborhoods. Strategic Menger implies Lindelöf by repeating one cover. Strong fan tightness implies countable tightness. Write I for the isolated points. For each nonisolated x take countably many other points accumulating at x.

By using clopens separating them from x and subtracting earlier pieces, obtain disjoint clopen U_i whose union accumulates at x, with x outside each. Every tail accumulates at x. Strong fan tightness selects D from these tails with x in its closure and only finitely many points per U_i. If x were not in the closure of D ∩ I, it would be in the closure of D minus I.

Replace each U_i by the open U_i minus D. These unions of tails still accumulate at x, as every nonisolated point of the finite removed portion per U_i lies in the closure of what remains there. A second selection gives E disjoint from D accumulating at x and finite per U_i. Use Hausdorff separation of the finitely many points in each U_i to obtain disjoint open expansions of D and E by taking unions across i.

This contradicts extremal disconnectedness. Thus each x is in the closure of a countable subset of I. Each such closure is open and meets I only in that countable subset, so Lindelöfness gives I countable.

For any x, closures of subsets of I are clopen and form the Boolean membership rule of an ultrafilter at x, since I is dense and closures of disjoint opens are disjoint. Distinct x give distinct ultrafilters by clopen separation. If a nonisolated x were in the closure of other nonisolated points, countable tightness gives a countable such family y_j.

Choose clopens containing x and missing y_j respectively, and intersect their successive finite intersections with I. Each such set accumulates at x by density. One point per set can be selected with x in the closure of the range. This range meets the complement of each chosen clopen only finitely often, so its open closure misses each nonisolated y_j, a contradiction. Hence X minus I is closed discrete and Lindelöf, so countable. A countable family of clopens separates all pairs of the countable space X, giving a continuous injection into the separable metrizable Cantor cube.

### A119

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal](../../../content/properties/normal.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [strategically Menger](../../../content/properties/strategically-menger.md)

Let Y be the points whose singletons are closed. Every closed discrete set lies in Y. D and countable extent imply Lindelöfness by assigning a member of any open cover at each point and taking a countable kernel. Every x has y∈Y in the closure of {x}, since otherwise one could assign at every y∈Y a neighborhood missing x, contradicting D.

Such y is unique by normality separating closed singletons. Let r(x)=y. Every clopen set is saturated for r, since x and r(x) belong to exactly the same clopens. At a closed point every neighborhood contains a clopen neighborhood: by normality and Urysohn's lemma use a real function equal to 1 at that point, zero off the given open set, then take the open closure of its set of values above 1/2.

Thus r is a continuous retraction to the Hausdorff clopen-based space Y. Consequently Y is Lindelöf and basically disconnected: extend any real function by r and restrict its cozero closure back to Y (equality follows by continuity of r and the retraction property). It also inherits strong fan tightness as a subspace.

In Y its nonisolated part D' must be discrete. Otherwise at a point x of D' accumulating the rest, take countably many such nonisolated a_i accumulating there by strong fan tightness. Take decreasing clopen neighborhoods U_n of x, U₀=Y, excluding the first n of these points. Choose one a_i in each U_n by strong fan tightness so the selected set B accumulates at x.

The clopen annuli U_n minus U_{n+1} contain B in finite batches and cover it. Use clopens within them to give the distinct b_i in B pairwise disjoint clopen neighborhoods V_i. The unions over i≥n of V_i minus their centers accumulate at x since each center is nonisolated. Select again to obtain F accumulating at x, avoiding b_i and meeting each V_i finitely.

Within each V_i separate b_i and F∩V_i by disjoint clopens. The two corresponding countable unions are disjoint cozero sets with x in both closures, impossible since cozero closures are open. Hence D' is closed discrete and countable by Lindelöfness. Every d in D' has countably many isolated points accumulating at it by tightness in a neighborhood missing other D' points.

Their closure is open by basic disconnectedness and countable because only D' can be added. Y is locally countable, hence countable. The second player can enumerate Y and cover its points in successive rounds. Every open containing r(x) contains x, so this wins on X (also trivially for empty X).

### B022

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

A k-Lindelöf space is Lindelöf, since otherwise the finite unions of members of a bad cover give a k-cover with no countable k-subcover. Pass to the quotient by topological indistinguishability. Regularity makes it regular Hausdorff. Lindelöfness, basic disconnectedness and countable fan tightness pass down since all opens are saturated and closures correspond, and continuous real maps pull back.

Work in this quotient, which is normal by regular Lindelöfness. It has a clopen base by taking a cozero neighbourhood with closure inside any given neighbourhood and applying basic disconnectedness. Furthermore closures of disjoint cozero sets are disjoint, and countable unions of clopens are cozero by a uniformly summable series.

Here is a useful consequence of fan tightness. If x is in the closure of A but outside A, take a countable subset witnessing this by applying fan tightness to the constant sequence. Cover that subset by countably many clopens missing x, disjointifying in order to get C_i. The tails of their union intersected with A still accumulate at x.

Apply fan tightness to these tails. The resulting union D accumulates at x, is contained in A and meets each C_i only finitely. By clopen separation we can give its points d_j pairwise disjoint clopen neighbourhoods V_j avoiding x, by working separately in each C_i. Now let A consist of nonisolated points other than x.

If this construction were possible, every d_j would be nonisolated. By countable tightness and the clopen base, in each V_j choose a countable union U_j of clopens omitting d_j but accumulating at d_j. The unions of U_j for j≥n accumulate at x. Apply fan tightness to them to get a set H accumulating at x and meeting each V_j finitely.

In V_j take a clopen W_j containing those finitely many points but missing d_j. The disjoint cozero sets given by the unions of W_j and of V_j minus W_j respectively have x in both closures, impossible. Thus the nonisolated points form a closed discrete set, countable by Lindelöfness. Every nonisolated point now accumulates a countable set of isolated points by countable tightness and a neighbourhood avoiding the other nonisolated points.

Its closure is open by basic disconnectedness and countable since only nonisolated points can be added. Hence the quotient is locally countable and Lindelöf, so countable. Enumerating its classes in the original space gives a Markov Rothberger strategy by covering the designated class each turn, with the empty case trivial.

### C038

**Proposed obstruction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

In a functionally Hausdorff F-space with countable strong fan tightness no point x can be in the closure of two disjoint subsets A,B of its punctured space. Indeed, applying the fan condition to constant sequences first reduces A and B to countable witnesses. By a uniformly convergent positive weighted sum of separating [0,1]-valued functions get a continuous f with f(x)=0 and f positive on both witnesses.

Apply the fan condition to A intersected with {f &lt; 1/(n+1)} and separately to the analogous sets in B. The two selected sets still both accumulate at x. Their combined f-values are positive with only finitely many selected points above any positive threshold. Thus each distinct value has a small open interval about it, chosen pairwise disjointly, containing only that value among selected values.

At any one value only finitely many points were selected. Separate these points by pairwise disjoint cozero neighbourhoods using finitely many real separating functions, and intersect with the inverse image of that interval. The resulting countable family of cozero neighbourhoods is pairwise disjoint.

Pooling them on each side gives disjoint cozero sets (countable unions are cozero by a uniformly convergent sum of bounded nonnegative functions), both with x in their closure. Disjoint zero-set enlargements are impossible. Consequently at every nonisolated x a countable witness A to accumulation from the punctured space has complement outside A ∪ {x} not accumulating at x, so x has a countable neighbourhood.

This also holds at isolated points. The k-game assumption implies Lindelöfness by using the constant k-cover of finite unions from any open cover without finite subcover. Thus X is countable. On a countable space the second player has a Markov Rothberger strategy by scheduling points and covering the scheduled point each turn, with arbitrary valid choices for the empty space. This contradicts the negative condition.

### D024

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

Every compact subspace is finite. Otherwise take a countable sequence of points in it in pairwise disjoint open sets of the ambient space. These exist by repeatedly splitting an open set meeting the compactum infinitely into two disjoint opens meeting it, retaining an infinite side (one can use a nonisolated point of the compactum and keep its neighbourhood).

For any two disjoint sets of indices the corresponding point sets have disjoint closures by extremal disconnectedness. The sequence thus extends to a continuous injection βω into the compact Hausdorff subspace, since distinct ultrafilters contain disjoint index sets. This contradicts countable tightness, inherited from Pytkeev by taking the union of countably infinite subsets of its witnesses.

In detail βω maps onto the cube 2^ω₁, since this cube has a countable dense set (index coordinates by distinct binary reals, and use all Boolean functions of finite prefixes). The cube fails countable tightness at the all-ones point relative to finite supports. A continuous surjection from a compact countably tight space onto a Hausdorff space preserves countable tightness by taking the closure of the full preimage and using closedness of the projection.

Now at each parameter f some neighbourhood has finite union of the K_g. Otherwise choose g_n→f with points of K_{g_n} all distinct. Their compact sets together with K_f have compact union by the given upper semicontinuity and compactness of the individual sets, impossible. A countable subcover of parameter space gives countable X. Any ω-cover then admits a γ-subcover by covering increasing exhaustive finite sets, adding a missed point for each previously chosen member at each step.

### D041

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [K-analytic](../../../content/properties/k-analytic.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

Pass to the quotient by topological indistinguishability. The inducing uniformity makes the quotient Tychonoff. The open sets are exactly inverse images, so real functions factor, basic disconnectedness passes down, and the images of the given compact sets still witness K-analyticity. Strong fan tightness passes down by taking inverse images, and implies countable tightness.

In this Tychonoff quotient no infinite compact K can occur. Indeed take disjoint open neighborhoods of points x_n of K by repeatedly splitting off a point from a neighborhood of a fixed nonisolated point of K. Shrink these to cozero neighborhoods. Every union of a subfamily is cozero by uniformly summing bounded nonnegative functions with summable coefficients.

Its open closure misses the closure of the complementary subfamily. Thus every binary-valued map on the x_n extends continuously on their compact closure L. The cube 2^ω₁ is separable: assign distinct infinite binary strings to the coordinates and use all functions depending on finite initial segments of the strings.

Map the x_n onto a countable dense set in this cube and extend coordinatewise. Compactness gives a surjection. Countable tightness on L passes to its compact Hausdorff image (lift a set, use closedness to lift a closure point in its closure, then project a countable witness). The all-ones point in the closure of the finite supports contradicts this.

So compact sets are finite. At every f in the K-analytic representation, all nearby K_g must be subsets of K_f. Otherwise select g_n tending to f and x_n in K_{g_n} outside K_f. Eventually they are in every open superset of K_f, excluding each outside point eventually. The empty case is impossible, and for nonempty K_f pass to distinct terms and then infinitely many in one of disjoint neighborhoods of the finitely many members of K_f.

Shrinking this one neighborhood proves convergence to its center, giving an infinite compact set. A countable subcover of the parameter neighborhoods now proves the quotient countable. A Markov strategy enumerates the classes and covers the scheduled class at each turn, with arbitrary choices on unused turns.

### D055

**Proposed obstruction.**

**Required**  [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Strongly star-compact](../../../content/properties/strongly-star-compact.md)

**Excluded**  [strategically Menger](../../../content/properties/strategically-menger.md)

For any open cover take a locally countable open refinement. A finite star kernel for the refinement meets only countably many of its sets, and these cover X. Thus X is Lindelöf. For any open metrizable chart V and any open cover of X, finitely many members cover V. Otherwise enumerate a countable subcover and choose distinct x_n in V avoiding the first n members (the unused part of V must be infinite).

The resulting set D is closed discrete in X since the space is T₁ by local metrizability and every point has a neighbourhood meeting D finitely. Choose pairwise disjoint open neighbourhoods of x_n inside V by the metric, taking radii less than a third of the distance to the remaining points. Together with X minus D these form an open cover for which any star kernel must hit each of the infinitely many disjoint neighbourhoods.

This is impossible. Now enumerate countably many open metrizable charts covering X and on turn n select finitely many sets covering the nth chart. This wins the Menger game. The empty space also admits a win.

### E053

**Proposed obstruction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

The power of exponent one gives Hurewicz, hence Lindelöf by repeating any open cover without a finite subcover. Thus closed discrete sets are countable. The disjoint zero sets in the hypothesis are closed and imply the disjoint-closures condition. I use only functional Hausdorff separation, countable extent, countable strong fan tightness and the disjoint-closures condition on disjoint cozero sets.

Strong fan tightness gives countable tightness by the constant sequence. On any countable set there is a continuous real function on X injective on that set. Indeed take countably many bounded functions separating pairs and sum them with geometric weights times coefficients from the unit interval. In the compact metric coefficient cube the equal-value constraint for any pair is closed nowhere dense, by varying a separating coefficient.

Use Baire. If x adheres to A not containing x, first take a countable witness C, then such a function f on C together with x. Apply strong fan tightness to C intersected with the inverse images of the radius 1/(n+1) intervals about f(x). The chosen set still adheres to x and its distinct values are discrete away from f(x), with no other possible accumulation value.

This works with any prechosen such separating f. Now if x adheres to the other nonisolated points, apply the construction to obtain distinct nonisolated d_n with x in their closure and with pairwise disjoint cozero neighbourhoods U_n obtained from disjoint intervals about their values. For every m, the union of U_n minus their respective centres over n at least m adheres to x.

Indeed the corresponding tail of centres does by T1, and each centre is nonisolated. Strong fan tightness selects a set B adhering to x from these unions, meeting each U_n only finitely and missing the centres. Within each U_n put d_n and the finite set B intersect U_n into disjoint cozero sets by functional separation of finitely many points and intersection with U_n.

Taking the two respective countable unions gives disjoint cozero sets with x in both closures, impossible. Countable unions are cozero by uniformly convergent weighted sums of bounded nonnegative witnesses. The nonisolated points thus form a closed discrete, hence countable, set. For each such point x choose one countable set C_x of other points adhering to x.

It must be the case that C_x together with x is a neighbourhood of x. Otherwise choose a disjoint countable witness D_x outside it. Apply the selection above to both witnesses using the same function injective on their union with x. The two selected sets of values are separated in the punctured real line since their union is discrete there, so disjoint open sets in that line and hence in the real line pull back to disjoint cozero sets whose closures both contain x.

This is again impossible. The complement of the union of these countably many countable neighbourhoods is closed discrete, hence countable. Thus X is countable. On a nonempty countable space fix an enumeration with repetitions if needed and choose on each turn a set containing the corresponding point. This wins strategically. On the empty space any legal choices win as well.

Related arguments include [E042](disconnection.md#e042).

### E074

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

**Excluded**  [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

Realcompactness gives a Tychonoff space. All compact subsets are finite. Otherwise inside an infinite compact K choose countably many distinct d_n with disjoint ambient open neighbourhoods, by successively splitting off one point from a neighbourhood of an accumulation point. In the compact closure C of D={d_n}, pick p outside D.

Every continuous real function on C minus p is bounded: otherwise by density choose distinct d_n with absolute values tending to infinity, and split these alternately into two sets. Each has an accumulation point in C and their closures are disjoint by extremal disconnectedness, so one has an accumulation point other than p, impossible.

Thus C minus p is realcompact and pseudocompact, hence compact (in a closed embedding in a product of real lines all coordinates are bounded, giving a compact box). This contradicts density of D. Now let σ be a winning finite-selection strategy. At each finite history h form K_h in the Stone–Čech compactification by intersecting the closures of the unions of σ's replies to all possible next covers.

For any point outside X there is a cover of X by open sets whose individual closures miss that point, by regularity of the compactification. Since replies are finite, K_h is compact and contained in X, hence finite. Given a neighbourhood W of K_h in X, extend it to an open set of the compactification.

Compactness gives finitely many next covers such that the intersection of their selected unions lies in W. Build a tree of finite histories, starting with the empty history, processing nodes in breadth-first order, one per turn of the k-game. At h choose a member W of the presented k-cover containing K_h.

Attach as children the finitely many extensions just described, including an arbitrary additional extension if necessary to keep the tree going. If some finite F is never contained in a reply, it need not have a single common missed point. To handle this, use the following version of the tree for each positive r, interleaving the countably many trees on disjoint infinite sets of turns.

A node is an r-tuple of histories, initially empty. Choose W containing the union of their finite K's. For each coordinate add children extending just that history by each of its finitely many next covers obtained for W. If F={x_1,…,x_r} is missed throughout, at each node pick i with x_i outside W and a child extending coordinate i whose σ-reply misses x_i.

Along the resulting branch one coordinate is extended infinitely often, giving a play against σ missing its x_i forever. This is impossible. Every compact set is finite, so this strategy wins the k-game. Compact spaces admit no k-cover and cause no exception.

### E120

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [K-analytic](../../../content/properties/k-analytic.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

Functional Hausdorffness implies Hausdorffness. There is no convergent injective sequence. Given one, successively split a neighbourhood of the limit into disjoint open neighbourhoods of the limit and of a new term inside it, continuing inside the former. The resulting disjoint neighbourhoods of selected terms can be grouped in two alternating unions whose closures both contain the limit, contrary to extremal disconnectedness.

Each compact subspace is first countable, since a singleton is Gδ and in a compact Hausdorff space one may nest closed neighbourhoods with this intersection and then use compactness to obtain a local base. Thus each compact subspace is finite. For the K-analytic family, the union of K_g over any compact set of indices is compact.

Indeed select finite subcovers on each fibre and use upper semicontinuity to make them work on neighbourhoods, then compactness of the index set. At every f some neighbourhood has finite union of fibres, since otherwise one could take g_n→f with distinct points in K_{g_n}, contradicting this conclusion for the compact convergent sequence together with its limit. A countable subcover of these neighbourhoods in Baire space shows X countable. Enumerating its points and covering one per turn (arbitrarily if empty) wins the Rothberger game.

### F070

**Proposed obstruction.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Anticompact](../../../content/properties/anticompact.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

Write x≤y if every neighbourhood of x contains y. Each upper cone is finite since it is compact. Each lower cone is a chain modulo indistinguishability, since incomparable a,b below x would be disjoint closed singletons in {a,b,x} whose neighbourhoods both contain x, violating hereditary normality. Thus lower cones are countable, by grouping by the finite upper-cone size, which strictly decreases on strict ascent and has finite equivalence classes.

In any locally finite network layer choose one representative per nonempty member, each occurring only finitely often. For each x choose a neighbourhood meeting only finitely many representatives. Discard those and the countably many representatives below x. The remainder is separated from {x}, so by complete normality there is an open neighbourhood of x whose closure misses that remainder.

Almost Lindelöf now makes the layer countable. Hence X has a countable network. For a point x code the family of its containing network sets by a subset of N. If there are uncountably many codes, some code is nonisolated among them in Cantor space, so a sequence of distinct other codes tends to it. Corresponding points converge to x since each open neighbourhood contains some network member containing x, eventually also containing all those points.

This gives an infinite compact convergent sequence with limit, impossible. Each code class is finite by finiteness of upper cones. Thus X is countable, and choosing a set covering the nth enumerated point wins by a Markov strategy (the empty case is automatic).

## Partial results and failed approaches

### A030

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread.

Every sequence of clopen partition covers with cell measures bounded at turn n by 2^(-n-2) defeats Rothberger selections: the join of all selected clopens has measure at most 1/2, so a nonempty complementary clopen meets X. Every countably compact subspace is compact by hereditary Lindelöfness. An infinite compact subspace would contain a copy of βN: choose countably many points with pairwise disjoint clopen neighbourhoods by repeated splitting, then all partitions of the points have disjoint closures by extremal disconnectedness, identifying their compact closure with βN.

This contradicts |X| = c &lt; 2^c. Thus strong KC holds. Disjoint closed sets can be separated by a clopen partition using a countable clopen refinement of their complementary cover and disjointifying it in order. Thus even empty partitions suffice for the dimension condition, and failure of Rothberger precludes a Markov win. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A031](selection.md#a031), [A051](diagonal.md#a051), [A067](symmetry.md#a067), [A079](selection.md#a079), [A099](disconnection.md#a099).

### A056

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

The strategic property implies Lindelöfness by replacing any cover without a finite subcover by all finite unions of its members, a k-cover, and repeating it. A countable T₁ space is metacompact, by enumerating the points and choosing a cover neighborhood for each point with all earlier points removed.

Strong two-homogeneity forces either T₁ or indiscreteness by transporting any comparable distinct pair, and the latter is compact. Thus an example must be uncountable. Homogeneity and Lindelöfness force every nonempty open to be uncountable, by translating it to cover the space. Hyperconnectedness would therefore survive deletion of any countable set, contrary to dispersion.

A disjoint open pair and strong two-homogeneity now imply Hausdorffness. I cannot rule out or construct such a nonregular Hausdorff example. Refining the Cantor topology by countable deletions loses compact sets and the strategic k-cover condition.

### A088

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Normal](../../../content/properties/normal.md)

**Excluded**  [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

Normality and Gδ singletons give a Tychonoff space. An extremally disconnected space of this kind admits no injective convergent sequence, by passing to disjoint clopen annuli and separating alternating unions. Compact subspaces have Gδ singletons and are therefore first countable by compactness and regularity, so must be finite.

The k-game is consequently the ω-game, and countable spaces have a winning strategy by covering successively larger initial segments of an enumeration. I do not have an uncountable normal example with countable extent and the necessary game obstruction. Taking representatives over the Cantor set in its extremally disconnected absolute gives Gδ points but allows uncountable closed discrete sets.

### C034

**Partial result or failed approach.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [F-space](../../../content/properties/f-space.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

There is a useful restriction on any example. If U={f&gt;0} for continuous nonnegative f, then Y=cl U∖U must be discrete. Otherwise take x nonisolated in Y and, by countable tightness from fan tightness, countable A⊂Y∖{x} accumulating at x. Functional separation and a uniformly converging nonnegative sum give a continuous g:X→[0,1] zero at x and positive on A.

Then x adheres to U∩{0&lt;g&lt;1/n} for each n≥1 by first approximating it by A. Choose finite sets there whose union B still accumulates at x. Choose continuous h:[0,1]→[0,1] with h(0)=0, positive elsewhere, and h(g(b))&lt;f(b) for each b∈B, possible by linear interpolation along the g-values since there are finitely many above every positive threshold.

The disjoint cozero sets {f&gt;h(g)} and {f&lt;h(g)} contain B and A respectively, contradicting the F property. The first power alone is Lindelöf by repeating a cover, so each such closed discrete boundary is countable. This does not give me a gamma subcover from an arbitrary omega-cover: finite-power eventual selections control finite unions but I cannot reduce them to individual members.

Related arguments include [C030](selection.md#c030), [C085](game.md#c085).

### C085

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

There is a useful restriction on any example. If U={f&gt;0} for continuous nonnegative f, then Y=cl U∖U must be discrete. Otherwise take x nonisolated in Y and, by countable tightness from fan tightness, countable A⊂Y∖{x} accumulating at x. Functional separation and a uniformly converging nonnegative sum give a continuous g:X→[0,1] zero at x and positive on A.

Then x adheres to U∩{0&lt;g&lt;1/n} for each n≥1 by first approximating it by A. Choose finite sets there whose union B still accumulates at x. Choose continuous h:[0,1]→[0,1] with h(0)=0, positive elsewhere, and h(g(b))&lt;f(b) for each b∈B, possible by linear interpolation along the g-values since there are finitely many above every positive threshold.

The disjoint cozero sets {f&gt;h(g)} and {f&lt;h(g)} contain B and A respectively, contradicting the F property. Here collectionwise normality and T2 give functional separation, and basic disconnectedness implies F. Each such boundary is countable by collectionwise normality and ccc. In particular X is Lindelöf: take a maximal disjoint family of nonempty cozero sets subordinate to the cover. It is countable and has dense cozero union, leaving only the countable boundary. This does not give a strategy with one choice at each inning, and I cannot decide the required failure.

Related arguments include [C030](selection.md#c030), [C034](game.md#c034).

### C099

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Anticompact](../../../content/properties/anticompact.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

I have a CH construction, without a ZFC replacement or an opposite consistency argument. Start with an uncountable Luzin set L in Cantor space meeting each basic open uncountably, obtained under CH by avoiding the earlier listed meagre sets at each countable stage. Refine its topology through ω₁ stages by declaring extra sets clopen, each the trace of an ordinary open with ordinary boundary at most one point.

Keep all intermediate spaces crowded. At a countable stage the topology is second countable zero-dimensional. Schedule every point x and sequence of countable sets accumulating at x. If it still satisfies the closure requirements there, use a decreasing local base to select one from each so the selected set accumulates at x, and require preservation of this closure in future.

Also schedule killing every injective sequence with proposed limit x. If still converging, make clopen an ordinary open U missing x but containing infinitely many terms, whose boundary is at most x. To do this, take successively smaller ordinary clopen shells about x and put tiny clopen pieces around a subsequence in alternate chosen shells.

In skipped shells preserve witnesses for each previously recorded closure at x in each current basic neighbourhood of x, and also witnesses to nonisolation there. More explicitly enumerate these countable demands repeatedly. After choosing a piece away from x choose a witness distinct from x inside the still untouched smaller ball, then shrink the ball past it before choosing the next piece.

Demands whose selected set contains x are automatic. Other points see no topology change locally. Limit stages preserve every demand since basic neighbourhoods require finitely many tests. In the final space a basic open differs from an ordinary open trace by at most finitely many points and lies over its ordinary closure by crowdedness.

Thus the space is hereditarily Lindelöf by taking a countable subunion of the ordinary opens and covering the countably many points on its boundary by Luzin. It is also hereditarily separable. For each subset take witnesses dense in the ordinary projected closure and add all points on the boundary of that closure.

Basic opens at interior points meet the ordinary dense witnesses. Hence tightness is countable and the recorded sequences give the strong fan condition for all sets. Regularity and hereditary Lindelöfness give hereditary collectionwise normality and almost Lindelöfness. All compacta are finite since the coarser metric metrizes compacta and injective convergent sequences were killed.

Finally a T₁ space with Gδ points where the second player wins the Rothberger game is countable. At each finite history there is a point for which every neighbourhood contains a possible next response, or else one chosen obstructing neighbourhood per point forms a contradictory cover. Branch on covers forcing responses inside each of a countable family of neighbourhoods isolating that point in intersection. Any point missing from this countable tree could be avoided by a whole play, contradicting the strategy. This excludes the strategy here.

### C118

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Locally ccc](../../../content/properties/locally-ccc.md)

**Excluded**  [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

I have a CH construction only, without a ZFC argument or a converse consistency proof. Use the Stone space K of the product probability measure algebra on ω₁ fair bits, compact, ccc and extremally disconnected. Under CH there are ω₁ countably specified Baire sets in all finite powers (use the σ-algebra generated by clopen rectangles).

Choose a sequence X of ω₁ points of K such that every null Baire set in a finite power misses all distinct tuples from a tail of X, and every positive Baire set has a tuple of X in the support of its restricted product measure. Here is the recursion. Enumerate null requirements, closing each under permutations and Fubini reductions to the null sets of prefixes with positive-measure section.

Activate each countable package at a countable stage after all its coordinates are available. At each step choose a finite block of new points, prescribing successively all the positive requirements, each after its support is available. On the Stone algebra of the already available countably many bit coordinates, the tuple can be chosen from the specified positive-measure support inside the positive set, avoiding all previously activated null conditions on distinct tuples of old points since activation and new points.

There are only countably many conditions, and each forbids a null set by the prefix requirements. The support has full measure relative to the positive set by regularity of product measure. Lift the points to K arbitrarily subject to fresh bits. Support continues to hold, since any clopen in a lifted point projects in measure to the set where its conditional probability on the old coordinates is positive.

This last clopen belongs to the old point, and multiplying the positive conditional probabilities across factors shows that a rectangle through the lift still meets the prescribed set in positive measure. Use increasing countable initial coordinate segments exhausting ω₁. Allocate a separate future bit per stage and member of the initial sequence so far, setting it to 1 there and 0 on all other points up to that stage.

This is possible by finite independence from the old algebra at the time each point is lifted. Every countable subset of X is then closed discrete. Also keep the first ω bits distinct by avoiding null equalities. X is dense, hence extremally disconnected, has Gδ points and has full outer measure projection on the first ω bits by the positive-set requirement applied to positive closed sets.

Every countably compact subset is finite. For any cover of X^n refine to traces of clopen rectangles. Countably many attain the supremum measure of all countable subunions. Their complement must be null, since otherwise a tuple from X in its measure support would have a covering rectangle increasing that supremum.

For a sequence of covers choose finite subfamilies leaving summably small measures. Points not eventually covered lie in a null Baire set by the summable estimate, hence in countably many copies of lower powers (repeated coordinates or bounded indices). Induction from the singleton zeroth power handles those copies by adding finite selections for the first m copies at stage m.

This proves the eventual finite-cover property, and for covers with no finite subcover the unions must give an infinite family, since a repeating proper union would miss a point infinitely often. For n = 1 the same supremum argument on arbitrary families of clopens shows hereditary Lindelöfness. Indeed, their countable join is clopen, every member is below it and the difference of the join from the countable subunion is null, hence countable on X.

Thus X is perfectly normal. We obtain complete normality from perfect normality, local ccc from density in K, and basic disconnectedness from extremal disconnectedness. The projected full-outer-measure set cannot admit even a predetermined-sequence k-Rothberger selection. Pull back at stage n all open sets of measure below 2^{−n−2}. This covers all finite sets since they are null and gives proper opens. No selections cover, by summability.

Related arguments include [C028](small-sets.md#c028), [C073](compact-covers.md#c073), [C120](omega-selection.md#c120).

### D025

**Partial result or failed approach.**

**Required**  [Collectionwise Hausdorff](../../../content/properties/collectionwise-hausdorff.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

I can get a conditional example under CH. In Cantor space construct a dense Luzin set L of size ω₁, also requiring for every closed nowhere dense F in any finite power that all tuples of distinct sufficiently late points avoid F. To do so list the countably coded meagre requirements in length ω₁. When introducing a requirement also introduce, for every coordinate choice, the meagre exceptional sets where fixing one variable would leave a nonmeagre section, and continue recursively in lower dimensions by Kuratowski–Ulam.

At each step choose a point in a scheduled cylinder avoiding the countably many previously protected meagre one-variable sets and protecting the remaining sections at it. Cycle the cylinders cofinally. This realizes the tuple condition in order of selection.

Lift each point of L to a regular-open ultrafilter extending its ordinary neighbourhood filter. Give L the clopen tests of membership in each regular open's Boolean-algebra element. This topology contains the old topology, and every nonempty basic open contains the ordinary trace of a nonempty open set, since a finite intersection of tests is a nonzero regular-open element and its ordinary points necessarily pass the test.

The closure of any open is the clopen test of the supremum of its basic tests, by density of ordinary traces and the Boolean operations. Thus it is extremally disconnected Hausdorff. In any family of refined open sets the union of their ordinary interiors is ordinary dense in their union and thus misses in that union at most an ordinary nowhere dense trace, which is countable.

Second countability of the old topology then gives a countable subfamily with the same union. Hence the space is hereditarily Lindelöf and regular, so hereditarily paracompact and hereditarily normal. It has Gδ diagonal by the injection into Cantor space. Compact subsets are finite since they embed as ordinary compacta and extremal disconnectedness precludes injective convergent sequences here (separate alternate terms of a subsequence by disjoint open unions).

All finite powers have the ordinary one-choice covering property. In some innings select open rectangles from cover refinements whose ordinary interiors have dense union in the ordinary ambient power, by enumerating its countable base. The missed tuples lie in a closed nowhere dense set and hence have a repeated coordinate or one of countably many early coordinates.

These sets are covered by countably many copies of lower powers, handled inductively on disjoint infinite sets of remaining innings. Since compacta are finite, partitioning innings among all finite powers and applying this to the covers by powers of the k-cover members even gives one-choice k-selection.

Collectionwise Hausdorffness follows from paracompactness. A Rothberger strategy would make the space countable. At every history some point has every neighbourhood containing a possible response, or a cover by counterexample neighbourhoods is impossible for the strategy to answer. Branch countably there on responses inside neighbourhoods isolating the point by intersection. A point outside the countable tree of designated points can be missed throughout a branch. My Luzin construction uses CH and I have no unconditional argument or model of nonexistence.

Related arguments include [D052](disconnection.md#d052), [D062](disconnection.md#d062), [D071](sequences.md#d071).

### D080

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Star-Lindelöf](../../../content/properties/star-lindelof.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

Assuming an uncountable Q-set Y in Cantor space, take all finite binary strings D isolated and a point for each y in Y, with basic neighbourhoods consisting of y and prefixes of y at lengths belonging to a fixed free ultrafilter. This is Hausdorff and continuously injects into the metric compactification of the binary tree by branches.

An injective convergent sequence to y would eventually have to consist of its prefixes, and one of two disjoint infinite sets of their lengths can be excluded by the ultrafilter. Hence compact and even countably compact subsets are finite by the metric injection. Every subset of D has clopen closure by ultrafilter decisions, giving extremal disconnectedness by density of D.

Disjoint closed sets can be separated by clopens. Partition Y into the required two colours, each a relative Fσ by the Q-set property. Approximate by increasing sequences of closed pieces for the two colours, with ambient representatives. At a string of length n find the earliest piece among the first n pieces whose representative meets the cylinder and use its colour, defaulting arbitrarily.

Along each y the colours eventually agree by closedness of the finitely many earlier contrary pieces. Override the colours at strings lying in either prescribed closed set. At branches of one closed set these overrides for the other occur at ultrafilter-small lengths by closedness. The clopen closure of the first colour of strings separates the two closed sets, giving empty partitions.

X is separable but has an uncountable closed discrete subspace Y, so it is not Lindelöf. Each point has a countable neighbourhood with the singleton k-network by anticompactness. Separability gives star-Lindelöf by picking cover members at a countable dense set, and failure of Lindelöfness defeats strategic Rothberger by a constant cover. The obstruction is that this example uses an uncountable Q-set. In particular normality in a separable space with a closed discrete set of size ω₁ forces 2^{ω₁} ≤ continuum. I cannot eliminate that structure from the example or prove it necessary in every candidate.

Related arguments include [D079](dense.md#d079).

### E002

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Locally ccc](../../../content/properties/locally-ccc.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

The first power is Lindelöf by applying Hurewicz to a repeated cover, so the local ccc assumption gives ccc via a countable cover by ccc open sets. In a Tychonoff ccc space every open set contains a dense cozero set, by a maximal disjoint family of cozero subsets and a countable weighted sum. Basic disconnectedness thus gives extremal disconnectedness.

A compact infinite example would contain a closed copy of βℕ, by taking points from disjoint open sets whose arbitrary disjoint subunions have disjoint closures. This violates hereditary normality. I cannot pass from Hurewicz in finite powers to a winning one-selection strategy in the noncompact case.

### E021

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [k-Menger](../../../content/properties/k-menger.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [R₁](../../../content/properties/r1.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

I get a conditional example assuming CH. In Cantor space K choose a dense set D of ω₁ successive Cohen points along a chain of countable elementary submodels covering all real codes. Include each new point from the next model onward and arrange that the first countably many meet a base. Thus every meagre set of K^k misses all tuples of distinct sufficiently late points, by successive Cohen genericity over the model containing a Borel hull code, for every finite k.

Use one ultrafilter p over zero in the regular open algebra with the following extra property. For every nowhere dense set C missing zero there is a member with closure missing C. List the closed nowhere dense sets minus zero in ω₁ steps. At each stage enumerate the countably many previous filter requirements including all basic clopen neighbourhoods of zero.

For each n choose a nonempty clopen piece within the first n requirements and within distance 1/(n+1) of zero avoiding the current closed nowhere dense set. Their regular open join adds at most zero to their union in its closure and preserves finite intersection, so can be adjoined. Extend to an ultrafilter at the end.

Lift d to d+p using the Cantor Boolean group. Write X for these lifts in the Stone space. The label map is continuous and injective. The lifts are dense, since a regular open B has every label in B represented in its Stone clopen. Thus X is zero-dimensional Hausdorff and extremally disconnected by density in the Stone space of a complete Boolean algebra.

There are no isolated points and no injective convergent sequences, the latter by taking disjoint open annuli for a subsequence and using the disjoint closures of the even and odd unions. Even a countably compact subspace must be finite: the label injection would be a homeomorphism onto a compact metric space, since images of its closed sets are countably compact and hence closed in K.

In each finite power the inverse images of Cantor basic rectangles form a countable π-base. A nowhere dense set projects to a nowhere dense label set: density of labels on an open rectangle would imply density of the lifts on its inverse image by refining any basic Stone box there to an ordinary label rectangle.

In particular all nowhere dense subsets of X are countable, so X is hereditarily Lindelöf (choose countably many open sets dense in the union, and the leftover is nowhere dense). Thus every subspace is regular Lindelöf. Each X^k is Rothberger by induction: on alternate turns cover a countable dense subset.

The remainder is nowhere dense, so by the choice of D is contained in countably many copies of X^(k−1) from early fixed coordinates and coordinate coincidences. Use separate infinite sets of remaining turns on each copy. Every nowhere dense subset A of X is closed, by applying the extra ultrafilter property to its labels translated by any outside label.

If x is in closure A outside A for an arbitrary A, the interior of its closure is clopen by extremal disconnectedness and the part of A outside this interior is nowhere dense and closed. Thus x lies in that interior. Traces of A on π-base members there are infinite and witness Pytkeev. Since compact sets are finite, allocating turns to each finite power and covering by powers of the presented sets gives k-Menger.

No Rothberger strategy wins. At each history some point has all its open neighbourhoods attainable as replies, else the unattainable neighbourhoods form a defeating cover. Choose countably many covers whose replies intersect in just that point, possible by the label map, and recurse in a countable tree. Any point outside the countably many marked ones can be avoided along a branch. I do not have an unconditional construction or an opposite consistency proof.

Related arguments include [E061](compacta.md#e061), [E117](symmetry.md#e117).

### E058

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [strategically Menger](../../../content/properties/strategically-menger.md)

I obtain an example assuming CH. In ordinary Cantor space C choose a dense Luzin set L of size continuum, meeting each nowhere dense set countably, by enumerating closed nowhere dense sets in length omega-one and at each stage avoiding the countably many earlier sets and points, adding a countable dense set as well.

Use the Stone space K of the complete Boolean algebra of regular open sets of C. Its clopen cylinders record membership of a regular open in the ultrafilter. It is extremally disconnected since the closure of a union of cylinders is the cylinder of the Boolean join. Restriction to ordinary clopens maps K onto C, and a cylinder for U contains all fibres over U and projects into the ordinary closure of U.

Choose one ultrafilter over each x in L, or two as specified below, obtaining a dense subspace X of K. Consequently X is extremally disconnected (disjoint relatively open sets lift to disjoint opens by density) and has a countable pi-base from the ordinary cylinders. Every open set of X contains all the chosen points over some ordinary open O, with all other points of the open set projecting into the boundary of O.

Indeed take O to be the union of the regular opens for its constituent cylinders. For an arbitrary family of opens take the corresponding union of ordinary opens. Countably many cover that ordinary union by second countability, and only countably many points over its boundary remain. Thus X is hereditarily Lindelöf, hence hereditarily paracompact, hereditarily collectionwise normal and perfectly normal by regularity.

Singletons are G-deltas and admit countable closed pseudocharacter. A countably compact subspace is Lindelöf and thus compact, and is metrizable by the compact-to-Hausdorff projection when there is just one lift, or first countable by compactness and G-delta points in general. It is finite since no Hausdorff extremally disconnected regular space has an injective convergent sequence (extract terms in disjoint open annuli about the limit and separate the even and odd unions).

With one lift every subspace is regular Lindelöf, hence realcompact. Disjoint cozero sets have disjoint clopen closures. A winning Menger strategy would pass via projection to the metrizable Luzin set L, forcing it to be sigma-compact by the metric Menger game theorem. Every compact subset of L is countable since any uncountable compact set contains an uncountable nowhere dense Cantor subset. I am missing either a construction without CH or a consistency argument for nonexistence.

Related arguments include [E010](compacta.md#e010), [E017](diagonal.md#e017), [E018](diagonal.md#e018), [E024](disconnection.md#e024).

### E093

**Partial result or failed approach.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Normal](../../../content/properties/normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

A Gδ diagonal implies T₁, so normality gives complete regularity. The zero-set separation forbids convergent injective sequences by separating disjoint cozero unions around alternate terms of a subsequence. Compact subspaces with Gδ points are first countable here, hence finite. Consequently the covering hypothesis is just that ω-covers have countable ω-subcovers.

Countable spaces automatically have the γ property by covering increasing finite initial segments. An uncountable space with a countable metric compression and enough clopen separations for the zero-set condition might work, but I cannot show that its finite powers stay Lindelöf or that a bad ω-cover exists.

### E097

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [Locally connected](../../../content/properties/locally-connected.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

k-Menger implies Lindelöf by applying a constant sequence to the finite unions of a cover. The connected components are open and hence countably many. If all continuous real functions were constant on each component, normality would imply pairwise intersection of nonempty closed subsets there. This need not bound the size of a component in the absence of nodec or T₁. Conversely a nonconstant real function gives an interval image on a component, but I do not know how to lift convergent sequences in that interval to X or obtain a winning Rothberger strategy.

### E101

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

A countable k-network is a network by testing singletons. On each such neighbourhood the finer second countable topology generated by the network still has no nonconstant convergent sequences, so is discrete and countable. Thus the space is locally countable. The ccc then implies separability by taking a maximal disjoint family of countable open sets.

Weak infinite dimensionality implies normality by repeating a pair. Hence one needs an uncountable normal separable locally countable space with no nonconstant convergent sequences. I have one conditional example. Assume diamond on ω₁, in particular CH. We construct on ω₁ a zero-dimensional Hausdorff topology with countable open initial segments at limit ordinals.

Start with ω discrete, with its singletons designated clopen. At each countable nonzero limit α extend the topology on α by the block [α,α+ω). At limits of previous stages take the topology with all earlier stages open with their old topologies. Maintain one designated clopen neighbourhood per point, to remain clopen forever, each created at that point’s block and hence bounded below every subsequent block start apart from possibly having supremum equal to it.

Each such set has just one member in its own block. Thus every finite union of earlier designated sets has bounded intersection with α (each set is contained in an earlier initial segment together with one point). At α let D_α be the diamond guess if cofinal in α, and otherwise any cofinal subset of α.

Also schedule all countable subsets F of ω₁, one per stage with F⊂α, possible by CH by assigning distinct sufficiently late stages and allowing empty tasks. At this stage include F as a requirement only if no finite union of previously designated sets contains F. In that case infinitely many points of F remain outside each such union since the designated sets cover.

Enumerate the old designated sets as W_j. For all pairs (i,n) of natural numbers in a single enumeration, choose pairwise disjoint nonempty clopen sets V_{i,n} of the old space, each lying in a finite union of old designated sets, avoiding the first r old sets at step r, and meeting D_α and also the scheduled F if required.

To do so forbid also all finitely many designated sets used to contain earlier choices, pick one point of each requirement outside the forbidden finite union, and take the union of their designated neighbourhoods minus the forbidden union. The V family is locally finite on the old space because every W_j misses all but finitely many choices.

Give p_i=α+i basic neighbourhoods consisting of p_i and the V_{i,n} for n in any member of a fixed free ultrafilter on N. Earlier opens remain open. These new neighbourhoods are clopen by local finiteness and disjointness, old designated sets stay clopen by eventual avoidance, and the full neighbourhood using all n is designated for p_i.

Old points still have clopen bases since a clopen subset of an old designated set stays clopen. This verifies the induction including limit unions, using the permanent clopen neighbourhoods to check closedness. Distinct points separate either at their common stage of introduction or by an earlier designated neighbourhood.

No injective sequence converges to a new point. It would eventually have to fall in its family of blocks V_{i,n} and visit each only finitely often, but one can split the infinitely many visited indices into two infinite parts and use the ultrafilter side to exclude infinitely many terms. The earlier stages are open, so this also proves sequential discreteness in the final T1 space.

The original ω is dense by induction since every new basic neighbourhood meets the preceding stage. All points from α onward lie in the closure of D_α. This holds at the α block by construction, and at each later stage every new neighbourhood contains an earlier point at least α by cofinality of that stage’s D, so induction applies.

Hence every uncountable subset has closure containing a tail, by diamond. Every countable closed set lies in a finite union of designated countable clopens, since otherwise its scheduled requirement would have added an external limit point. For separated sets A,B, if both are countable, use the normality of a countable regular open initial segment containing them (hereditary normality there follows from regular Lindelöfness of every subspace).

If B is uncountable then the closure of A must be countable, since otherwise it would contain a tail and meet B. It therefore lies in a countable clopen, inside which one separates A and the trace of B, assigning the clopen complement to B. The opposite case is symmetric. This proves complete normality.  Separability yields ccc, and countable neighbourhoods have a countable k-network of singletons.

One of any two disjoint closed sets is countable, hence is contained in a countable clopen. Within this countable zero-dimensional space a countable clopen refinement of the cover by their complements disjointifies by successive differences, giving a clopen separator also in the whole space. Thus one can always use empty partitions. The open cover by countable neighbourhoods has no countable subcover so strategic Rothberger fails. This leaves removing the diamond assumption or establishing the opposite consistency direction.

Related arguments include [E119](assumptions.md#e119).

### E103

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

A countable space is strategically Rothberger by enumerating points. For an uncountable Lindelöf space with a single point whose neighbourhoods have countable complement the same strategy works after first covering that point. Thus the obvious one-point Lindelöfization cannot work. Conversely an uncountable Lindelöf space with Gδ points would defeat the strategy by the standard countable tree argument, but I could not obtain this together with anticompactness, countable π-character and Hurewicz in every finite power.

### F016

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Nodec](../../../content/properties/nodec.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

Pytkeev implies T₁ by testing a nonclosed singleton and also countable tightness by taking countably many members of each infinite witness. No injective convergent sequence is possible in a crowded open orbit since its range would be nowhere dense there but not closed after removing the limit. On a crowded orbit disjoint nonempty open families are countable: choosing one point per member gives a discrete nowhere dense set, hence closed by nodec and countable by extent.

A countable dense subunion of any open cover then misses only a nowhere dense boundary, which is countable as well. This reduces the problem to Lindelöf crowded orbits, with no compact infinite subset since a compact Hausdorff perfectly normal space is first countable. A countable space with only finite compact sets gives a winning strategy by enumerating all finite subsets. I cannot prove the orbits countable or supply an uncountable example with the Pytkeev witnesses. Their infinite subsets can lie within individual open layers, so they do not directly give a convergent sequence.

### F020

**Partial result or failed approach.** See the [longer treatment](../studies/diamond-covers.md).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Gerlits–Nagy γ property](../../../content/properties/gamma-space.md)

**Earlier argument**

Shrinking with Gδ points gives a normal T₁ space, and k-Menger implies Lindelöfness using finite unions of each open cover. Basic disconnectedness rules out an injective convergent sequence by taking alternating disjoint cozero pieces about a subsequence. A compact subset here would be first countable by Hausdorff compactness and Gδ points, so all compacta are finite. Thus the desired example would have finite ω-cover selections without γ. A countable space automatically has γ, while the large P-space examples fail Gδ points. I could not settle the uncountable case.

### F034

**Partial result or failed approach.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Lindelöf](../../../content/properties/lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Markov Rothberger](../../../content/properties/markov-rothberger.md)

A Gδ diagonal forces T₁, and a T₁ Markov Rothberger strategy would make the space countable. Indeed in each inning the intersection of all possible responses contains at most one point, by the two-set cover separating any pair, and these intersections must cover. Conversely enumeration suffices. Lindelöfness and normality with the diagonal also give a continuous metric injection, by taking countably many separating neighbourhood functions per diagonal stage.

I could not exclude an uncountable hereditarily collectionwise normal F-space with that compression. Ultrafiltration at a single point is consistent with Gδ points in a countable example, so the zero-set condition does not directly imply discreteness.

### F051

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Regular](../../../content/properties/regular.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

The game strategy gives Lindelöfness by playing finite unions from a cover, unless a finite subcover already exists. Complete normality and extremal disconnectedness imply separated subsets have disjoint closures, so this strong disconnection condition is hereditary. Consequently the natural uncountable one-point Lindelöfification, where the responder covers the special point and then enumerates the exceptions, cannot even occur as a subspace: disjoint uncountable sets of isolated points have intersecting closures.

I do not know whether the game strategy together with hereditary disconnection forces a countable π-base, nor have another strategic example satisfying the symmetry condition.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
