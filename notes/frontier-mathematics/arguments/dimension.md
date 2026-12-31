# Dimension and refinements

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

When reading dimension estimates check the covers allowed in the definition and whether the argument uses normality or Hausdorffness.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O036

**Impossibility.** [Lean term for this direction](../terms/o034.md#o036).

**Required**  [K-analytic](../../../content/properties/k-analytic.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Countable-dimensional](../../../content/properties/countable-dimensional.md)

Strong KC gives T1. In any compact subspace K, removing a point p preserves countable compactness. Indeed if a sequence in the remainder has no cluster there, each closed complement in K of a neighbourhood of p is compact and must contain only finitely many terms. The sequence would converge to p, which sequential discreteness forbids.

Thus K minus p is closed by strong KC, making K discrete and finite. For a K-analytic presentation, the union of the values over every compact parameter set is compact by upper semicontinuity and a finite-subcover argument (first cover each compact value finitely, then cover the parameters finitely).

Around each parameter some neighbourhood therefore has finite union of values. Otherwise pick distinct values at parameters tending to it, contradicting the preceding fact on that convergent sequence together with its limit. A countable subcover of Baire space now makes X countable, hence countable-dimensional by singletons.

**Informal check**

The complement of any open neighbourhood of the deleted point is compact inside K. Infinitely many terms there would give a cluster point in the puncture. Without such a cluster point the sequence would converge to the deleted point, impossible. Strong KC now closes each puncture so K is compact discrete, hence finite.

Upper semicontinuity gives compact unions over compact parameter sets, so infinitely many image points in every basic neighbourhood would yield an infinite such union along a convergent sequence with its limit. A countable parameter subcover gives countably many points and hence a decomposition by zero-dimensional subspaces. The separate puncture and parameter-space reductions require an argument beyond a direct definitional implication.

### O080

**Example.** [Lean term for this direction](../terms/o080.md#o080).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

**Excluded**  [Finite-dimensional](../../../content/properties/finite-dimensional.md)

For each integer m≥2 partition ℝ into m sets D_i meeting every nonempty perfect set. This is done by listing the c many such sets, picking m fresh distinct points at every step and distributing the remaining points arbitrarily. Each D_i is nonmeagre on every open interval since a comeagre set there contains a Cantor set.

Form a space with isolated points the tuples x in ∏ D_i, and vertices (i,t) for t in D_i. A basic neighbourhood of (i,t) contains just this vertex and the tuples with x_i=t and all other x_j in (t−ε,t+ε)∩G_j for prescribed dense open G_j in ℝ. These form a base and are clopen. Other vertices of index i have other slices, and at a vertex of different index one can exclude the value t in coordinate i by a dense open condition.

Thus the space is zero-dimensional Hausdorff. At a vertex v=(i,t) in the closure of A missing v, list the infinite intersections of A with the slice x_i=t restricted to rational open boxes in the remaining coordinates. Every basic neighbourhood contains such an intersection. Otherwise, writing O_j=(t−ε,t+ε)∩G_j for its bounded open constraints, every compact subbox or compact subset of ∏ O_j would meet the slice of A only finitely, by finite covering with rational boxes inside it.

Assign each tuple in this neighbourhood belonging to A to a coordinate j≠i minimizing the distance of x_j to ℝ minus O_j. For each δ&gt;0 only finitely many tuples have this minimum at least δ by compactness of the truncated product. Hence for each j the assigned coordinate values form a locally finite set inside O_j, nowhere dense in ℝ since their other limit points are on the boundary of O_j.

Removing their closures from the respective G_j gives a neighbourhood missing A, impossible. Thus the countable list witnesses Pytkeev. Taking a fresh point from each of the first n listed infinite sets at step n (repeating the list if finite) gives disjoint finite blocks witnessing Reznichenko. No injective sequence converges to a vertex.

Eventually its terms would be tuples on that slice, and in any one of the other coordinates a subsequence converges in the extended real line. The closure of those subsequence values in ℝ is nowhere dense and can be avoided by a basic neighbourhood. Hence the space is sequentially discrete by T₁. Each compact set has finitely many vertices since they form a closed discrete subspace.

If it had infinitely many isolated tuples, separate the finitely many vertices by disjoint clopen neighbourhoods. Outside them the compact remainder is discrete and finite, and in a neighbourhood with infinitely many tuples any injective sequence of such tuples converges to its unique vertex, since every closed compact remainder off that vertex there is finite.

This proves anticompactness. The m opens consisting of all tuples together with the vertices of one index each have no open shrinking of order below m. In any shrinking each vertex must retain a basic neighbourhood, fixing a radius and finitely many dense open conditions. Successively restrict to a nonempty interval on which, for each i, a set E_i of labels t in D_i with radii bounded below by some common positive constant is nonmeagre in every subinterval.

Indeed at each step one of the countably many radius bounds 1/k is met on a nonmeagre subset of the current interval. Remove the union of all rational subintervals where that subset is meagre, then choose an open subinterval of the remaining part, available by nonmeagreness. Finally take an interval of diameter smaller than all chosen bounds.

Tuples of labels from E_i in this interval satisfying all the mutual dense open conditions are dense in the product of the intervals. Induct on the number of indices. For the induction step choose countably many mutually admissible tuples dense in the preceding product. In any desired subinterval choose the new label from its E_i satisfying the countably many dense open conditions imposed on it by those tuples.

Its own conditions on the preceding coordinates are open dense, so one of the countably many tuples meets them inside any prescribed box. This proves the induction, and the resulting isolated tuple lies in all m shrinking members. These spaces admit a complete uniformity. Take the uniformity generated by all clopen partitions (same cell entourages) together with the Euclidean distance under the continuous map sending an isolated tuple to itself and (i,t) to the constant tuple t.

It induces the given topology by the clopen basis. A Cauchy filter has a limit under this map in ℝ^m. If that limit is off the diagonal, the filter contains a set of isolated tuples over a small closed ball disjoint from the diagonal. This set is clopen and can be partitioned into singletons, forcing convergence.

For a diagonal limit t let i be the unique index with t∈D_i. For any b∈D_i unequal to t, the cut at coordinate i and value b, using the image coordinates and the inequality ≤, is clopen. Only the vertex (i,b) can have equality among vertices, and its entire slice has equality. Choose nested intervals with such endpoints decreasing to {t}.

The differences of their inverse-image cuts form clopen annuli, and the remaining slice x_i=t, including its one vertex, is itself clopen. The partition into these annuli, exterior and slice forces the filter into the slice by its Euclidean limit. If it does not converge to its vertex, some basic clopen neighbourhood of that vertex fails to belong to the filter.

By the corresponding two-cell partition the filter then contains its complement in the slice, a clopen set of isolated points, forcing a singleton by another partition. This proves completeness. Take the disjoint topological sum over m. The selection and sequence properties persist on open summands and compact sets meet only finitely many summands.

A complete uniformity on the sum is obtained by separating the summands and using their uniformities independently. The finite covers above extend to the sum by adjoining the other summands to one member. Restriction then shows that no finite dimension bound works.

**Informal check**

The slice neighbourhoods are clopen by excluding a single different coordinate value. If a neighbourhood contained no infinite rational-box trace, compact subsets of its constraint box would meet the slice finitely. The minimum-distance assignment then gives locally finite coordinate sets inside the bounded open constraints, with only boundary accumulation elsewhere.

Avoiding their closures contradicts accumulation and justifies the finite-block selection. Compacta have finitely many vertices and an infinite compactum would force an injective sequence at one vertex, excluded by subsequence avoidance. The nonmeagreness interval restriction and induction with countably many dense admissible tuples correctly force an m-fold intersection in every shrinking.

For completeness, a Cauchy filter chooses a cell of each clopen partition. The Euclidean limit off the diagonal forces a discrete cell refined into singletons. On the diagonal the nested clopen cuts isolate the slice in a partition and the remaining test forces convergence. Summation separates components, preserving the positive properties and all dimension obstructions. This is a substantial construction.

Related arguments include [O103](dimension.md#o103).

### O103

**Example.** [Lean term for this direction](../terms/o092.md#o103).

**Required**  [Pytkeev property](../../../content/properties/pytkeev.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Finite-dimensional](../../../content/properties/finite-dimensional.md)

For each integer m≥2 partition ℝ into m sets D_i meeting every nonempty perfect set. This is done by listing the c many such sets, picking m fresh distinct points at every step and distributing the remaining points arbitrarily. Each D_i is nonmeagre on every open interval since a comeagre set there contains a Cantor set.

Form a space with isolated points the tuples x in ∏ D_i, and vertices (i,t) for t in D_i. A basic neighbourhood of (i,t) contains just this vertex and the tuples with x_i=t and all other x_j in (t−ε,t+ε)∩G_j for prescribed dense open G_j in ℝ. These form a base and are clopen. Other vertices of index i have other slices, and at a vertex of different index one can exclude the value t in coordinate i by a dense open condition.

Thus the space is zero-dimensional Hausdorff. At a vertex v=(i,t) in the closure of A missing v, list the infinite intersections of A with the slice x_i=t restricted to rational open boxes in the remaining coordinates. Every basic neighbourhood contains such an intersection. Otherwise, writing O_j=(t−ε,t+ε)∩G_j for its bounded open constraints, every compact subbox or compact subset of ∏ O_j would meet the slice of A only finitely, by finite covering with rational boxes inside it.

Assign each tuple in this neighbourhood belonging to A to a coordinate j≠i minimizing the distance of x_j to ℝ minus O_j. For each δ&gt;0 only finitely many tuples have this minimum at least δ by compactness of the truncated product. Hence for each j the assigned coordinate values form a locally finite set inside O_j, nowhere dense in ℝ since their other limit points are on the boundary of O_j.

Removing their closures from the respective G_j gives a neighbourhood missing A, impossible. Thus the countable list witnesses Pytkeev. Taking a fresh point from each of the first n listed infinite sets at step n (repeating the list if finite) gives disjoint finite blocks witnessing Reznichenko. No injective sequence converges to a vertex.

Eventually its terms would be tuples on that slice, and in any one of the other coordinates a subsequence converges in the extended real line. The closure of those subsequence values in ℝ is nowhere dense and can be avoided by a basic neighbourhood. Hence the space is sequentially discrete by T₁. Each compact set has finitely many vertices since they form a closed discrete subspace.

If it had infinitely many isolated tuples, separate the finitely many vertices by disjoint clopen neighbourhoods. Outside them the compact remainder is discrete and finite, and in a neighbourhood with infinitely many tuples any injective sequence of such tuples converges to its unique vertex, since every closed compact remainder off that vertex there is finite.

This proves anticompactness. The m opens consisting of all tuples together with the vertices of one index each have no open shrinking of order below m. In any shrinking each vertex must retain a basic neighbourhood, fixing a radius and finitely many dense open conditions. Successively restrict to a nonempty interval on which, for each i, a set E_i of labels t in D_i with radii bounded below by some common positive constant is nonmeagre in every subinterval.

Indeed at each step one of the countably many radius bounds 1/k is met on a nonmeagre subset of the current interval. Remove the union of all rational subintervals where that subset is meagre, then choose an open subinterval of the remaining part, available by nonmeagreness. Finally take an interval of diameter smaller than all chosen bounds.

Tuples of labels from E_i in this interval satisfying all the mutual dense open conditions are dense in the product of the intervals. Induct on the number of indices. For the induction step choose countably many mutually admissible tuples dense in the preceding product. In any desired subinterval choose the new label from its E_i satisfying the countably many dense open conditions imposed on it by those tuples.

Its own conditions on the preceding coordinates are open dense, so one of the countably many tuples meets them inside any prescribed box. This proves the induction, and the resulting isolated tuple lies in all m shrinking members. Take the disjoint topological sum over m. The selection and sequence properties persist on open summands and compact sets meet only finitely many summands. The finite covers above extend to the sum by adjoining the other summands to one member. Restriction then shows that no finite dimension bound works.

**Informal check**

A slice neighbourhood is clopen because a different coordinate index can forbid its fixed label, and same-index vertices have disjoint slices. Failure to find an infinite rational-box trace inside a basic neighbourhood makes the trace finite on every compact part of the constraint product. The minimum-distance assignment yields locally finite coordinate values in the factors, whose closures are nowhere dense, contradicting accumulation.

This supplies the countable Pytkeev family. Avoiding a coordinate subsequence with nowhere dense closure prevents injective convergence. Nonmeagreness of the labels gives uniform lower radii after interval restriction. At each induction step a countable dense list of compatible tuples imposes only countably many dense open requirements on the next label, whose own requirements can be met by a tuple in the list. This forces arbitrarily high multiplicity on the sum. The argument is non-immediate.

Related arguments include [O080](dimension.md#o080).

### O108

**Example.** [Lean term for this direction](../terms/o092.md#o108).

**Required**  [Has a closed discrete subset of cardinality $\mathfrak{c}$](../../../content/properties/closed-discrete-continuum.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

On the countable tree of finite rational strings, declare U open if at each node in U the labels of children omitted from U form a nowhere dense subset of the usual rationals. This defines a T1 topology, without isolated points. Cones of descendants including their root are clopen. Inside any open set about a node take its descendants reached by paths staying in the set.

This is clopen, since within the cone its complement consists of entire excluded subcones. No injective sequence can converge to a node. Eventually it must be in its cone, and if infinitely many terms fall under one child that subcone can be excluded. Otherwise pass to a subsequence with different child labels forming a nowhere dense set (take a strictly monotone subsequence), and omit all those subcones.

T1 then gives sequential discreteness. For A accumulating at x outside A, every open neighbourhood U of x contains a node z in U minus A at which the labels of A-children are somewhere dense, since otherwise U minus A is open. Use as a countable candidate family all infinite subsets consisting of A-children of a node with labels in one rational basic interval, taking all such children for each node and interval.

In an interval where the A-labels at z are dense, shrink to a nonempty basic interval avoiding the nowhere dense omitted labels of U. This gives one candidate inside U, proving Pytkeev. Take the topological sum of continuum many copies. The local properties persist and one point per copy gives the required closed discrete set. Each copy separates disjoint closed sets by a clopen set since a countable clopen cover refining the two complements can be disjointified by subtracting earlier members. Combining over the copies yields a clopen separation, so every partition in the dimension test can be empty.

**Informal check**

Finite unions of nowhere dense omissions are allowed, and following paths within an open gives the clopen base with no isolated points. Repeating a child cone or thinning to a nowhere dense monotone set of child labels excludes any injective convergent sequence, which suffices in T1. If all A-child sets at points of an open outside A were nowhere dense, deleting A would leave an open neighbourhood of the accumulation point.

The dense interval at a witnessing node gives an infinite candidate inside the original open from the stated countable list. The sum supplies the closed discrete transversal and preserves those local properties. Countable clopen disjointification separately on the summands permits empty partitions for all pairs. The tree topology and Pytkeev verification are nonroutine.

## Proposed constructions

### A073

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Monotonically normal](../../../content/properties/monotonically-normal.md)

Use Moore's oscillation lemma on ω₁, in its one-column form. For every uncountable pairwise disjoint family of increasing k-tuples, uncountable B ⊆ ω₁ and n &lt; ω, there are a tuple a and β_m ∈ B above a for m &lt; n with osc(a_i,β_m) = osc(a_i,β_0) + m simultaneously for all i. Choose real numbers θ_α rationally independent together with 1.

At coordinate α let the binary value of row β &gt; α be given by whether the fractional part of θ_α(osc(α,β)+1) lies in the first half circle. For β ≤ α prescribe value 1 precisely at β = d(α), where d(α) ≤ α is arranged to take each value unboundedly often (partition ω₁ into ω₁ unbounded sets and discard initial segments, assigning unused arguments value 0). Give the rows the subspace topology of the binary cube. Thus distinct rows are separated, every countable set is closed by using a coordinate above it distinguishing any given outside row, and the space is zero-dimensional.

If an uncountable set of rows were discrete, choose finite basic isolating patterns. Thin to an uncountable Δ-system with identical patterns on the root and equal-size disjoint petals bearing the same pattern in increasing order. Empty petals are impossible. For each petal the rotation by the tuple of its θ's is minimal on the finite torus by Kronecker's theorem, so by compactness some finite number of consecutive iterates from every starting vector hits the product of the open half circles prescribed by the pattern.

Thin again to a common bound n. Thin to successive disjoint blocks each comprising a petal and its row index, and to a fixed block size. Indeed at each countable stage omit rows below or equal to the previous bound and petals meeting that countable initial segment, leaving uncountably many choices. Apply the oscillation lemma to these blocks and the remaining row indices B. All the β_m are later than the row belonging to the chosen petal because its index belongs to the block. Some β_m realizes the entire isolating pattern by the rotation bound and the shared root, a contradiction.

Finally pick a nonisolated x, which exists by countable spread. A monotone normal operator would permit recursively choosing y_α ≠ x in μ(x,X minus the previously chosen points) for α &lt; ω₁. The neighborhoods μ(y_α,X minus x and the earlier points) exclude all earlier points and by the operator property miss every later y_β. This gives an uncountable discrete set.

### B020

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Build a binary matrix with continuum many rows and columns realizing every prescribed binary pattern on countably many rows by a column and conversely. Start with continuum many indices of each kind. At each successor stage add a row for every countable pattern on old columns and a column for every countable pattern on old rows, filling unspecified entries arbitrarily.

Take unions to stage omega_1. Each stage costs at most continuum many indices and any countable set of indices is bounded in the construction. The rows are distinct and form a dense subspace X of the binary product over the columns. It has a clopen base and is ccc by the finite delta-system argument for cylinders, since compatible cylinders meet X.

Countable sets are closed because a single column can separate any outside row from them. Thus X is nonseparable and cannot have a countable network. In the strong Choquet game reply by a basic cylinder about each marked point inside the proposed open set, retaining previous finite constraints. The union of the constraints is realized by a row, as required.

### B072

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Separable](../../../content/properties/separable.md)

Use the Stone space of the complete Boolean algebra of Lebesgue measurable sets modulo null sets on [0,1]. Completeness follows since any family has a countable subfamily of maximal union measure, by approaching the supremum of measures of countable unions, and its union represents the join. Choose for each x an ultrafilter u_x extending the filter of sets of density one at x, with density relative to [0,1].

These are distinct and the map u_x to x is continuous for the ordinary interval topology by using smaller intervals with closure inside a prescribed neighbourhood. Thus their subspace X has G-delta diagonal. The representatives are dense by the Lebesgue density theorem. The Stone space is zero-dimensional, ccc by finite measure, and extremally disconnected since the closure of a union of basic clopens is the clopen corresponding to their join.

The dense subspace inherits these properties, using that disjoint relatively open sets lift to disjoint opens by density. The ccc gives weak Lindelöfness by taking a maximal disjoint family of nonempty open refinements. Given countably many chosen points, ordinary neighbourhoods of their images of total measure less than 1/2 leave a positive Boolean element whose nonempty basic open avoids them, proving nonseparability.

## Proposed obstructions

### A043

**Proposed obstruction.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

**Excluded**  [Finite-dimensional](../../../content/properties/finite-dimensional.md)

Complete normality gives normality. Let q:X→Y be the evaluation image under all continuous real functions in their product, so Y is Hausdorff. This is a closed surjection: if a fibre misses a closed set, separate the closed fibre and that set by a continuous real function by Urysohn's lemma, using its coordinate on Y.

In each fibre any two nonempty relatively closed sets intersect, by the same lemma since the fibre is closed and real functions are constant on it. Thus each fibre is connected and every finite open cover of it has a member containing it. Preimages of connected subsets of Y are connected, since the restricted surjection is closed with connected fibres.

Hence Y is biconnected. It is normal by separating inverse images and using the closed map. There is a strategy on Y for selecting finite subfamilies of successive k-covers that guarantees point coverage. Pull each cover back to X, where it is a k-cover because compacta have compact images, and play the corresponding selections of the given strategy.

Point coverage follows by surjectivity. In particular Y is Lindelöf by repeating finite unions of an arbitrary open cover having no finite subcover. A connected space with two disjoint nondegenerate connected sets A,B admits a forbidden partition: take the component C of A in the complement of B. Its complement is connected, since in any separation there the side D missing B could be adjoined to C while preserving connectedness.

Indeed any separation of C∪D would have a side E disjoint from C and hence contained in D, clopen in the whole space: its closure lies in C∪D as D is closed off C, and its points avoid the closure of the other side of the separation of the complement of C. This contradicts connectedness. Consequently every compact subset K of Y is zero-dimensional.

Otherwise a nondegenerate compact connected component would contain two disjoint nondegenerate connected sets: in each of two disjoint closed neighborhoods in that continuum the component of an interior point meets the boundary, since otherwise compactness and equality of components with quasi-components in compact Hausdorff spaces give a clopen neighborhood avoiding the boundary, clopen also in the continuum.

The same quasi-component theorem gives the clopen base for K. Thus for any disjoint closed A,B of Y and any compact K one can choose opens U,V with disjoint closures containing A,B respectively and covering K: first separate their traces by a clopen partition of K, adjoin its pieces to A,B, and use normality.

If Y is compact this already separates by a clopen. Otherwise use the strategy for k-covers with point coverage as above. At a finite history s put K_s equal to the intersection over possible next covers of the closures of the unions of the finitely selected members. This is compact: given an open cover of Y without finite subcover, take finite unions of neighborhoods whose closures refine that cover as a k-cover.

The selected closures show K_s finitely covered by the original cover. Closedness lets this check covers of K_s as well. Process a countably branching tree of histories beginning at the empty one, in an order with finitely many predecessors and parents before children (e.g. by length plus sum of entries).

At each node enlarge the current two disjoint closed sets to disjoint closed neighborhoods by taking closures of U,V as above with K=K_s. Use these enlarged sets at the next step of the enumeration. Outside U∪V, for each point some next cover has selected union whose closure misses it. This closed remainder is Lindelöf, so countably many next covers suffice; take these as the children.

The unions of all U sides and all V sides are disjoint by construction and cover Y: a missing point would allow an infinite play avoiding it, contrary to the strategy. Thus every disjoint closed pair has a clopen separation. A finite open cover of X induces a finite open cover of Y by points whose entire fibre lies in the respective member, by closedness of q and the fibre property.

In Y shrink the finite cover one member at a time to clopens by separating its closed indispensable part from its closed complement, then subtract earlier clopens to make the cover disjoint. Pullback gives a shrinking of order at most one, contrary to failure of finite dimensionality.

## Partial results and failed approaches

### A116

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Monotonically normal](../../../content/properties/monotonically-normal.md)

Dense subspaces of products of countable discrete spaces offer ccc and a strong Choquet strategy if every countable partial coordinate assignment extends to a point. One can build such a subspace while making countable sets closed: use ω1 successive blocks of coordinates, add representatives of all countable partial assignments on earlier blocks at each stage, and allocate fresh coordinates coding each countable collection of existing points by distinct integers.

Previously assigned values are left unchanged, and all unused entries of old points in a new block can be filled arbitrarily. Each countable subset, together with any proposed outside point, is eventually handled. In the game, choose nested finite cylinders and realize their union of requirements. The obstacle is weak infinite dimensionality, which in particular implies normality. The coding construction gives no separation of arbitrary disjoint closed sets, and I cannot establish normality together with failure of monotone normality.

### E006

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

Countable sets closed gives T1. Shrinking the cover by the complements of two disjoint closed sets gives normality, so a nonseparable pair of zero sets would have to defeat clopen separation in a normal weak P-space. The common countable-extent example, the one-point Lindelöfization of an uncountable discrete space, fails: any neighbourhood of the added point contains a clopen one with countable discrete complement, so arbitrary covers disjointify. I could not arrange nonzero dimension without introducing either a countable accumulating set or an uncountable closed discrete subset.

### E037

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md)

**Excluded**  [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

A P-space will not work: each zero set would be open and hence itself a clopen separator. Normality plus countable sets closed gives a Tychonoff weak P-space. The density topology suggests how to get homogeneity and connectedness without countable accumulation, but there are closed discrete null sets of size continuum, whose arbitrary subsets cannot all be separated by the usual measure-theoretic neighbourhoods. I have no hereditarily normal replacement that still obstructs clopen separation.

### E066

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Zero-dimensional](../../../content/properties/zero-dimensional.md)

In a Hausdorff extremally disconnected space clopens separate points, and regularity would imply a clopen base. Thus it is necessary to break regularity. The countable case is impossible because countable paracompactness then gives paracompactness, hence regularity. Even at a point with countable closed pseudocharacter, a countable cover by the target neighbourhood and open sets whose closures avoid the point gives a locally finite refinement and hence a closed neighbourhood inside the target. I could not show that countable spread supplies sufficiently many such covers or find a counterexample.

### E073

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Under CH use the Stone space of the fair Cantor measure algebra. Enumerate all nonzero algebra elements and all countable join relations in length omega-one, using Borel representatives. At each stage choose a fresh Cantor point respecting all earlier relations on representatives and meeting a scheduled positive element.

This is possible by excluding the null discrepancies for countably many earlier joins and finite Boolean combinations, including the ordinary cylinders. Evaluation on those representatives then extends to an ultrafilter of the whole algebra since each finite intersection required is positive. Schedule every nonzero element.

The chosen points in the Stone space form a dense extremally disconnected subspace, since the algebra is complete and disjoint relatively open sets lift to disjoint open sets by density. For any family of clopen cylinders a countable subfamily has the same join by finite measure. Only countably many chosen points can miss all members of that subfamily while containing the join, giving Lindelöfness by covering those separately.

The ordinary projections are distinct, giving a regular G-delta diagonal. Clopen refinements disjointify by countable enumeration, giving empty partitions for all the dimension tests. Disjoint cozero sets have disjoint clopen closures. No countable set is dense since the corresponding countably many ultrafilters can be captured in cylinders with summable measures totalling below one, leaving a nonzero complement to their join. Thus dense homogeneity is vacuous and no countable pi-base exists. I cannot settle existence outside CH.

### F004

**Partial result or failed approach.**

**Required**  [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Regular](../../../content/properties/regular.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Dimension at most one](../../../content/properties/dim-at-most-one.md)

Strong KC gives T₁. In a Hausdorff sequentially discrete space every countably compact set C remains countably compact on deleting a point p. Otherwise there is a sequence in C minus p with no cluster there. Its only cluster in C is p, so it converges to p by applying countable compactness to any subsequence outside a neighbourhood of p.

This is impossible. Hence strong KC makes every point of C isolated in C and C is finite. Also Hurewicz gives Lindelöfness. A clopen base would therefore give disjoint refinements and violate the dimension requirement. I cannot prove a dimension bound for a regular Lindelöf space of this kind or construct one with a genuine high-dimensional obstruction while its finite powers are Hurewicz.

### F011

**Partial result or failed approach.** See the [longer treatment](../studies/clopen-separation.md).

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md)

**Excluded**  [Has a nonempty compact set of countable character](../../../content/properties/has-compact-set-of-countable-character.md) · [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

**Earlier argument**

All compacta must be finite, and an isolated point would already give a compactum of countable character. Thus one needs a crowded weak P-space. An ordered example cannot be obtained simply by discarding all points with countable one-sided approaches: then countable intersections of neighbourhoods remain neighbourhoods and zero sets are clopen. Deleting countable subsets from opens of a connected manifold can keep it connected but fails regularity at points near deleted dense countable sets. I lack a hereditarily normal construction retaining a pair of zero sets with no clopen separator.

### F014

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

The closed pseudocharacter condition yields Hausdorffness, the partition condition gives normality by repeating one disjoint closed pair, and the square gives Lindelöfness. Every countable subset must be closed discrete. A simple metric refinement deleting countable sets from opens has the desired closed pseudocharacter and the square is Lindelöf by reducing errors to countable coordinate slices, but a countable metrically dense set then prevents regularity.

The usual one-point Lindelöfization avoids this problem at the expense of the new point not being Gδ. I do not see how to obtain normality with the required hereditary failure and pseudocharacter simultaneously.

### F041

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

Gδ points imply T₁ and the partition condition for a constant pair implies normality, so a nonregular refinement is unavailable. A tempting construction refines a compact metric space by deleting countably many points from open sets. It kills infinite compacta and preserves the cardinality and Gδ points, but a dense countable deleted set cannot be separated from a point of its complement by disjoint opens in this refinement. I could not replace the deleted sets with clopen choices that eliminate every convergent sequence and still leave the finite powers Hurewicz at cardinality continuum.

### F045

**Partial result or failed approach.** See the [longer treatment](../studies/projective-compactness.md).

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

**Earlier argument**

Shrinking gives normality by applying it to the complements of two disjoint closed sets, and countable closedness supplies T₁. Failure of strong zero-dimensionality forces a continuous map onto [0,1]: normalize the two absolute values defining the zero sets by their sum, and any missed intermediate level would yield a clopen separator.

Projective σ-compactness allows this image. I cannot turn the closed discreteness of countable subsets into a further continuous image that fails σ-compactness. Choosing a countable dense set of image values and extending arbitrary data on a set of lifts by normality does not control the other points in the same fibers.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
