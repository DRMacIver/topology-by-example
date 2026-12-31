# Countable compactness and boundedness

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

A cluster point of every sequence need not be a subsequential limit. Many of the arguments keep the two conditions separate.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O091

**Example.** [Lean term for this direction](../terms/o080.md#o091).

**Required**  [Vanishing Euler characteristic](../../../content/properties/euler-characteristic-zero.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Sober](../../../content/properties/sober.md)

**Excluded**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Compact](../../../content/properties/compact.md)

Let H be an infinite-dimensional separable real Hilbert space and let Z be the set of words in H indexed by the initial ordinal of cardinal continuum. Give Z the closed subbase of cylinders saying that the prefix before a specified coordinate alpha equals a specified word and the coordinate alpha belongs to a specified closed subset of H.

Coordinatewise translations are homeomorphisms. Z is T1 by excluding a given word via the first differing coordinate. Every nonsingleton subset has two disjoint nonempty relatively open sets: on that subset the first varying coordinate is continuous by the common prefix. Thus Z is sober. It is hereditarily separable.

For a subset A recursively build a countable sampling tree. At a singleton take its point. Otherwise split by the first varying coordinate, selecting countably many nonempty fibres whose values are dense among the occurring values, including all values in the finite case. Take a representative in each selected fibre and repeat inside each of them through all finite depths.

To see density, suppose a finite union of subbasic closed cylinders covers all samples but misses a word x of A. At the first split, cylinders testing earlier coordinates miss the whole current piece. Those testing the split coordinate cover a closed set of values missing the value of x, and cylinders testing later coordinates are each confined to one value.

Thus all selected values in an open neighbourhood of the value of x are among a finite list. Density implies that the value of x itself is isolated among the occurring values and was selected. Some different selected value also exists. Descend into the selected fibre of x. Only later cylinders matching its value can matter there.

At least one cylinder has been discarded since a representative at a different value had to be covered. Repetition gives a contradiction. Next every continuous map g from a compact space into Z is freely nullhomotopic. The coordinate-zero image C is compact. Choose v in H outside all sets of the form {(b-(1-t)a)/t : a,b in C, 1/n &lt;= t &lt;= 1} for positive integers n.

These are compact and nowhere dense in H, so Baire applies. At time zero use g. At time t&gt;0 replace the first coordinate by (1-t)g_0+tv and set all later coordinates to zero. The new first values never lie in C. Continuity follows on the closed subbase. Coordinate-zero tests are continuous, while a longer prefix fixing the first value in C has preimage closed on the zero slice alone.

For a first value outside C the preimage is either empty or the whole closed fibre of that first value, according to the prescribed tail condition. Thus Z is path connected with trivial higher homotopy groups, so it is acyclic by Hurewicz. Now take Z times a circle. It has cardinal 2^continuum and maps continuously onto H so is noncompact.

It is homogeneous, and T1 sober by the same relative separation argument first using the circle projection. Hereditary separability persists on multiplying by a second countable space: for each circle basis set choose countably many witnesses dense in the corresponding projection of the subset to Z. By Kunneth its rational homology is that of the circle, giving Euler characteristic zero.

**Informal check**

A common prefix makes the first varying coordinate continuous on the subset, and singleton words are closed by the first-difference tests. This gives sobriety, also after the Hausdorff circle factor. For hereditary separability the finite cylinder obstruction is valid. Near the omitted value, sampled values belong to a finite set, so density forces that value to be isolated and selected.

A different selected fibre consumes at least one cylinder on descent. This terminates and gives countable dense samples. The Baire choice of v avoids the compact first-coordinate image for positive times, so longer cylinder tests are closed either on the initial slice or on an entire closed fibre. Compact-source null homotopies imply path connectedness and trivial homotopy groups, hence acyclicity by Hurewicz.

The circle product preserves hereditary separability by its countable base, is homogeneous by translations, has size 2^continuum and projects onto noncompact H. Its rational homology in degrees zero and one gives the stated characteristic. This is a substantial construction.

## Proposed constructions

### A035

**Proposed construction.**

**Required**  [Acyclic](../../../content/properties/acyclic.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Compact](../../../content/properties/compact.md) · [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md)

Let κ be the supremum of a strictly increasing sequence of infinite cardinals κ_n all larger than the continuum. Partition X into countably many levels L_n of these sizes. Proper closed sets are precisely the sets finite on each level. This defines a topology. A one-point-per-level transversal is infinite closed discrete, so X is not compact.

Permute each level without fixed points. For any Y of size κ the sizes of its traces on levels are cofinal in κ. There is a bijection X to Y respecting the ideal of levelwise finite sets both ways. Indeed, alternately map all as-yet-unmatched points of the first unfinished level on one side injectively into a single fresh sufficiently large level on the other side, switching sides each time.

Every level eventually finishes and meets only finitely many partner levels. This proves Toronto. Every compact subset meets finitely many levels, by the closed transversal argument. Any two points can be joined by an injective interval in finitely many levels, where the topology is cofinite. For any singular cycle of positive degree, the union S of its finitely many simplex images lies in finitely many levels and has size at most the continuum.

The inclusion of S into X is nullhomotopic. At time zero use the inclusion, at time one a new point, and on S times (0,1) use an injection into a fresh level avoiding that point. The range lies in finitely many levels. Inverse images of singletons are empty, singletons or the closed top slice, so the homotopy is continuous into this cofinite range. The cycle comes from S and therefore represents zero in X.

### A049

**Proposed construction.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Markov k-Menger](../../../content/properties/markov-k-menger.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Compact](../../../content/properties/compact.md)

Use Moore's ZFC L-space, a nonseparable hereditarily Lindelöf subspace of a torus power. One may equally take its zero-dimensional version as follows. For Moore's oscillation coloring osc on ω₁ choose θ_α rationally independent with 1 and form binary rows r_β with value 0 above β, 1 at β, and below β the bit testing whether θ_α(osc(α,β)+1) modulo 1 is in the first half circle.

These rows in the binary cube are nonseparable, since any countable collection misses the basic open testing 1 at a sufficiently late coordinate. They are hereditarily Lindelöf by Moore's oscillation lemma. In detail a right-separated ω₁-sequence of rows with finite cylinder neighborhoods missing all later rows can be thinned to a Δ-system of finite coordinates with identical root pattern and fixed nonempty petal size and pattern in increasing order.

Thin to successive disjoint blocks comprising each petal and its row index. For each petal some finite n consecutive iterates under rotation by its tuple of θ's always meet the prescribed open half-circle box, by Kronecker and compactness. Thin to a common n. The one-column oscillation lemma on the blocks and the set of remaining row indices gives a block a and n later row indices β_m with osc(ξ,β_m)=osc(ξ,β_0)+m for every ξ in a.

A later row thus matches the petal and the root, impossible. Non-hereditary-Lindelöfness would give such a sequence by recursively taking uncovered points. Remove the union of all countable open sets, countable by hereditary Lindelöfness. The remaining zero-dimensional Hausdorff space Y is nonseparable and has no nonempty countable open.

Take countably many open copies Y_n and an extra point p whose neighborhoods contain all but finitely many points of each Y_n, independently. Each p ∪ Y_n is compact and connected, since a clopen part missing p would be finite open in Y_n. Their union is connected, and every real continuous function is even constant: continuity at p forces at most countably many exceptions to its p-value per copy, an open set in the copy, necessarily empty.

Removing p leaves a totally disconnected sum. Countable spread holds by the hereditary Lindelöf property on the countably many copies. There is no countable dense subset since an open copy is nonseparable, so countable dense homogeneity holds vacuously. A transversal is infinite closed discrete, since all its subsets are closed. The same argument shows every compact set meets only finitely many copies. Thus the space is noncompact, and at turn n selecting a set covering p and the first n entire copies gives a Markov k-Menger strategy since these finite unions are compact and cofinal.

### B090

**Proposed construction.**

**Required**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md)

**Excluded**  [Finitely many homeomorphism orbits](../../../content/properties/finitely-many-orbits.md)

Use the Stone space βN of ultrafilters on N. Pick countably many free ultrafilters no two related by a permutation of N. There are only c permutations and 2^c ultrafilters. For the latter lower bound use the independent family indexed by binary sequences r on the countable set of pairs (n,S) with S a subset of the binary strings of length n.

The r-set consists of pairs with the n-prefix of r in S. Each finite Boolean pattern occurs infinitely often, so every assignment extends together with the cofinite filter. Start with the chosen points and N, and through ω₁ stages add at each successor stage one cluster point in βN for each sequence in the preceding set, taking unions at limits.

Compactness permits these choices, c to the countable power is c, and every sequence in the final union X appears at some stage. This proves countable compactness with the cardinal bound. X is Hausdorff, and extremally disconnected since the closure of any open is the closure of its trace A on dense N, precisely the clopen set of ultrafilters containing A restricted to X. The isolated points are exactly N. Any homeomorphism induces a permutation there, hence agrees on X with its ultrafilter extension by density and Hausdorffness. The chosen points therefore lie in infinitely many distinct orbits.

### D013

**Proposed construction.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Nodec](../../../content/properties/nodec.md) · [Selectively pseudocompact](../../../content/properties/selectively-pseudocompact.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Compact](../../../content/properties/compact.md)

On ω₁ take as proper closed sets all subsets of order type less than ω². This is an ideal because each such set is a finite union of sets of type at most ω, and a finite union of these cannot contain ω successive infinite blocks (each block would need infinitely many points from one piece which could then never occur later).

Any subspace of size ω₁ is order-isomorphic to ω₁, with exactly the same rule for its relative topology, giving Toronto. Each uncountable subspace contains a countable set of type ω², hence a dense subset there. Countable subspaces are separable too. Every nowhere dense set is contained in a proper closed set, so is closed. Any sequence of nonempty opens has a common point because their complements are countable. Repeating that point gives selective pseudocompactness. The initial ω is infinite closed discrete, so the space is noncompact.

### F064

**Proposed construction.**

**Required**  [Compact-bounded](../../../content/properties/compact-bounded.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md)

**Excluded**  [σ-compact](../../../content/properties/sigma-compact.md)

Glue a compact square K=[0,1]² to the metrizable subspace M=K minus ((Q∩[0,1])×{0}) by identifying exactly their common open parts above height zero. Both pieces embed openly, so the space is locally metrizable and Lindelöf. The embedded K is compact and dense, meeting every nonempty open. Its complement is a closed copy of the irrationals in [0,1], which is not σ-compact by Baire since its compact subsets are nowhere dense. Closed subspaces of σ-compact spaces are σ-compact, giving the required failure.

### F088

**Proposed construction.**

**Required**  [Countably pracompact](../../../content/properties/countably-pracompact.md) · [$\Delta$-space](../../../content/properties/delta-set-space.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Pointwise countable type](../../../content/properties/pointwise-countable-type.md)

Extend an infinite partition of N into infinite sets to a maximal almost disjoint family M. Let P=N∪M have isolated integers and basic neighbourhoods {A}∪(A minus a finite set) at A∈M, with family points tagged. It is locally compact Hausdorff (these basic sets are compact and clopen), noncompact since M is infinite closed discrete.

Every sequence of integers clusters in P by repetition or maximality. P is a Δ-space: for decreasing H_n with empty intersection remove from P all family points absent from H_n and all of the first n integers absent from H_n. This gives decreasing open supersets with empty intersection. Let B=P∪{r} be its one-point compactification and K the one-point compactification of an uncountable discrete set with added point q.

In B×K take X=(P×K)∪{(r,q)}. It is Tychonoff, and N×K is dense with every sequence clustering, by first taking a convergent subsequence in K (constant or escaping finite sets) and then a cluster point of its integers. For the Δ property on P×K use decreasing open expansions on each section in P, extending the q-section expansion across all K and adding the individual isolated sections.

The union at a fixed section still has empty intersection because both expansions decrease. Adding one closed point preserves Δ by using the whole space up to the stage it disappears and then working in the open complement. If a compact C containing (r,q) had countable character in X, lift its countable neighbourhood base to ambient open sets.

Their intersection equals C: each point outside C has an ambient neighbourhood with closure disjoint from C, and a base member refining the complement of this closure in X must have its lift disjoint from that neighbourhood by density. Restriction to {r}×K would make q a Gδ, which it is not.

## Proposed obstructions

### B115

**Proposed obstruction.**

**Required**  [Compact](../../../content/properties/compact.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md)

Local Hausdorffness gives T1. Cover the compact space by finitely many open Hausdorff charts. In any given nonempty open set choose x of maximum chart multiplicity within it. It has an open neighbourhood W there lying in all its charts and meeting no additional chart, by maximality. Thus x can be separated from every other point by disjoint open sets, either in a common chart or using W and a chart not containing x.

Compactness then separates x from any closed set missing it by disjoint neighbourhoods via a finite subcover. In particular within the given open set x has a compact closed neighbourhood inside a Hausdorff chart. This gives a nonempty open set with compact Hausdorff closure. Every nonempty open subset of its interior supports a nonzero continuous real function extended by zero, by compact Hausdorff normality.

There cannot be infinitely many disjoint nonempty cozero sets anywhere in X. Indeed take one point from each, and for each of continuum many almost disjoint infinite index sets (branches of a binary tree) take a cluster point of the corresponding subsequence by compactness. Each cluster point belongs to the closure of its cozero union and all other cluster points belong to the closure of the complementary index union by almost disjointness.

Both unions are cozeros by a uniformly convergent positive weighted sum of bounded functions. Their closures are disjoint by the zero-set F assumption. This yields an uncountable discrete subspace, impossible. Hence the open region with compact Hausdorff closure is finite, since an infinite Hausdorff open region has infinitely many disjoint nonempty opens by successive splitting. We have proved isolated points are dense. There are finitely many by the same cozero argument applied to singletons. T1 now makes the entire space finite and it has a countable dispersion set.

### E081

**Proposed obstruction.**

**Required**  [Limit point compact](../../../content/properties/limit-point-compact.md) · [Locally a Euclidean half-line](../../../content/properties/locally-half-line.md) · [Pointed contractions at every point](../../../content/properties/pointed-contractions.md)

**Excluded**  [Compact](../../../content/properties/compact.md)

The charts imply T₁, hence limit point compactness gives countable compactness. Given p, the set of points inseparable from p by disjoint neighbourhoods is closed, and {p} is relatively clopen in it by T₁ and a Hausdorff chart at p. Every stage of a pointed contraction at p preserves this set. Since each point in it moves by a path to p, it must be p.

Thus X is Hausdorff. It is path connected by the contractions. In this X the closure of any countable union of compact subsets is compact. Indeed those compact sets are separable by finite chart covers, so take a countable dense subset of their union and join each of its points to a fixed point by a path.

The union A of these paths is connected and σ-compact. Its boundary is locally finite: around any point choose a smaller interval chart V with compact closure in a larger chart and at most two frontier endpoints (use half intervals at a boundary point). If A is contained in that compact closure its closure is already compact and the argument can stop.

Otherwise each point of A in V is connected along a path in A to the outside and hence to one of the frontier endpoints, passing through the whole intervening subinterval. Thus A meets V in at most two intervals, so its boundary meets V in only finitely many points. This closed discrete boundary is finite by countable compactness.

Now the closure of A is Lindelöf and countably compact, hence compact, proving the assertion. For a contraction H let B consist of times at which H_t(X) has compact closure. The assertion gives closedness of B by taking a sequence of times and using pointwise continuity. It is open too: enclose that compact closure in an open set with compact closure by finite charts.

Failure of containment for nearby times gives times converging to t and points whose images are outside this open set. Those points have a convergent subsequence by countable compactness and first countability, contradicting joint continuity. Thus B contains all times since it contains the constant end, so X is compact.

### F078

**Proposed obstruction.**

**Required**  [Countably pracompact](../../../content/properties/countably-pracompact.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [$k_2$-space](../../../content/properties/k2-space.md)

At any x take an open U with closure C inside a neighborhood having a countable k-network, by regularity. A k-network is a network by the singleton test, so C is Lindelöf. If D witnesses countable pracompactness then D∩U is dense in C and sequences in it have cluster points in C. Every open cover of C has a countable open refinement with each closure inside some cover member, by regularity and Lindelöfness.

If no finite subfamily of these closures covers C, choose points of D∩U outside successive finite unions of closures. They cannot have a cluster point. Thus C is compact. The indistinguishability quotient of each C is compact Hausdorff since regularity separates distinguishable points, and arbitrary sections are continuous.

For a set passing the compact Hausdorff closedness test, membership must be constant on indistinguishability classes by mapping a convergent sequence to two indistinguishable points. On each C the inverse image under a section of the quotient is closed, so saturation implies the tested set is relatively closed in C. Such neighborhoods cover X, proving k₂.

## Partial results and failed approaches

### D028

**Partial result or failed approach.**

**Required**  [Countably compact](../../../content/properties/countably-compact.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md)

**Excluded**  [Functionally countable](../../../content/properties/functionally-countable.md)

In the Hausdorff case the space would be regular: if no member of a decreasing countable base at x has closure in its metric chart U, take points outside U in the successive closures. A cluster point outside U is inseparable from x, impossible. A closed neighborhood inside U is then countably compact metric and compact.

Local metrizability alone does not give Hausdorffness. The same argument can leave many inseparable exterior limit points, and I cannot control compact neighborhoods in that case. Adding a compact interval factor would supply the uncountable real image if a nonempty nowhere locally compact example were found.

### E005

**Partial result or failed approach.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Open path components](../../../content/properties/open-path-components.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [R₀](../../../content/properties/r0.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Compact](../../../content/properties/compact.md)

Repeating a disjoint closed pair in the dimension test gives normality. Taking the quotient identifying indistinguishable points preserves open covers, real maps and normality, and R0 makes this quotient T1, hence Hausdorff. Normal pseudocompact then implies countably compact, since otherwise an infinite countable closed discrete set carries an unbounded function extending by Tietze.

The path components upstairs form a clopen partition, necessarily finite since an infinite one gives an unbounded locally constant function. On each nonsingleton path component the dispersion set must be dense: along a path from a point to a distinct point any neighbourhood of the starting point contains a nonconstant subpath unless the path never moves away, taking the last departure from the starting value in the Hausdorff quotient.

This subpath must meet the dispersion set. Thus the issue is to obtain noncompactness while maintaining countable compactness in a separable path component with countably many dispersion points. Coning off a noncompact countably compact zero-dimensional space fails because it supplies uncountably many disjoint arcs away from the vertex.

### F111

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Symmetrizable](../../../content/properties/symmetrizable.md)

In a Hausdorff countably compact space a symmetrizing distance would give many restrictions on compact subspaces, but failure of first countability alone is not the stated test. One sufficient way to obstruct symmetrizability would be an uncountable compact Hausdorff subspace without a countable network that is also open, since compact Hausdorff symmetrizable spaces are metrizable.

Ordered connected examples such as long intervals violate the chain condition. If one splits uncountably many boundary points of a disk into intervals of directions and retains a separable interior, the middle directions can give an uncountable discrete subspace. Hereditary collectionwise normality in a ccc space forbids that, by deleting the exterior accumulation points and expanding the resulting closed discrete family in an open subspace. I do not have a construction escaping these restrictions or an implication to symmetrizability.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
