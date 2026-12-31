# Small selections from open covers

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Check whether a selection must work at some stage or at all but finitely many stages, and whether the covers must contain every finite set in one member.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O070

**Example.** [Lean term for this direction](../terms/o068.md#o070).

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md)

**Excluded**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Menger](../../../content/properties/menger.md)

Take the metric rooted tree of finite sequences of naturals, edges from length n to n+1 having length 2^(-n-1), and complete it by adding all infinite branches at height 1. Indeed a Cauchy sequence either converges on a finite part or eventually shares each successive prefix and approaches the corresponding end.

Wedge at its root countably many additional unit intervals, giving the quotient topology of the disjoint sum identifying all the roots. This is regular, since neighbourhoods at the root can be shrunk with their closures independently on each summand, and away from the root one can stay within a summand avoiding it.

Every subspace is Lindelöf as a countable union of second countable subspaces. Thus all subspaces are paracompact. Radially moving each point to height (1−t) times its original height contracts the space. This is continuous on each tree by the common-prefix metric and at the root uniformly in t by taking independent initial balls on the summands.

It gives rational acyclicity. For the dispersion set remove all finite vertices and all rational interior edge and interval points. Two remaining points are separated by a removed point between them, using the branches of the tree cut there, so the remainder is totally disconnected. The added intervals minus the root form a sequence of sets with the root in every closure, yet one point from each can be avoided by independent short root intervals.

Finally the closed height-1 ends of the original tree are homeomorphic to Baire space, which is not Menger. On turn n use the increasing cover by bounds on coordinate n and diagonalize against all finite choices. Menger passes to closed sets by adding their complement to the covering opens.

**Informal check**

The original separable metric tree and countably many intervals form a regular wedge since closures can be controlled summand by summand at the root. Every subspace is regular Lindelöf, hence paracompact. Height contraction stays uniformly in initial balls, giving contractibility and rational acyclicity.

The countable deletion cuts the path between any two surviving points. Independent short intervals at the root defeat every single-point choice. The closed branch subspace has the Baire topology, and the coordinate covers there defeat all finite choices, which also precludes Menger in the wedge. The constructed tree and wedge call for non-routine checks.

### O077

**Example.** [Lean term for this direction](../terms/o068.md#o077).

**Required**  [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

Use Moore's L-space L, with its known properties of being regular Hausdorff, hereditarily Lindelöf, nonseparable and projectively countable (every continuous image in a separable metric space is countable). It is Rothberger. For each cover take countably many cozero refinements covering L by complete regularity and Lindelöfness.

The joint map given by the countably many functions for all covers has countable image, so assign one turn per image point and choose the original member containing the corresponding nonzero locus there. Also every closed set is Gδ by regularity and hereditary Lindelöfness. Add a countably infinite set D and declare the nonempty opens to have arbitrary open trace on L and cofinite trace on D.

This gives a T₁ hyperconnected space Y with L as a subspace. It is Rothberger by reserving separate infinite subsequences for L and D. Every proper closed set has closed trace on L and finite trace on D, so is Gδ by representing the two traces simultaneously, deleting the unwanted D points successively.

Wedge two copies of Y at one point with the quotient topology. The copies are closed, retain their topologies, are connected and intersect at the indicated cut point. They give a Rothberger union and the subspace L excludes hereditary separability. For the Gδ condition each open set is a countable union of closed sets on each closed copy, hence also in the whole space.

**Informal check**

The projectively countable Moore space has the cited properties. Jointly recording the countable cozero refinements gives the asserted selection by enumerating its image. Regularity and hereditary Lindelöfness give Gδ closed sets. Requiring cofinite trace on the added countable set ensures connectedness, permits the simultaneous countable intersections, and preserves the selection property by splitting turns.

The wedge copies are closed embedded connected subspaces. Removing their common point separates them, the union remains Rothberger and Gδ by the closed-copy argument, and the original nonseparable subspace persists. This depends on a specialized L-space.

## Proposed constructions

### A083

**Proposed construction.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Lindelöf](../../../content/properties/lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Menger](../../../content/properties/menger.md)

Let P consist of unordered two-element subsets of the rational line. Give each p a fibre F = Baire space times the Cantor cube 2^ω1. A basic neighbourhood of (p,t) consists of any open neighbourhood in its fibre together with all fibres of pairs lying wholly within either one of two disjoint small rational intervals about the respective endpoints of p.

These sets form a base since the endpoints of each such nearby pair are interior to one interval. Fibres are closed and retain their topology. Each is Lindelöf by compactness of the cube and second countability of Baire space. There are countably many fibres, hence the space is Lindelöf. The unit coordinate vectors form an uncountable discrete subspace of the cube, ruling out hereditary Lindelöfness.

A closed copy of Baire space rules out Menger, by heredity to closed sets and the covers bounding coordinate n by each natural number, which defeat finite selections by diagonalization. Pairs with a common endpoint have intersecting neighbourhoods at any two fibre points, so every real continuous function is constant along this connected incidence graph.

The zero-set F condition follows. Any two pairs can be exchanged by a homeomorphism of the rational line (a finite permutation extends by matching clopen pieces). Independent homeomorphisms in the fibres then give the point exchange, including within one fibre since F is homeomorphic to a topological group via the countable discrete group on each Baire coordinate.

### B008

**Proposed construction.**

**Required**  [Fully T₄](../../../content/properties/fully-t4.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Menger](../../../content/properties/menger.md)

Take the sum of ℵ₁ copies of the following countable tree T of finite sequences of positive integers. A set is open if at each of its nodes s the indices i of missing immediate children si have finite sum of 1/i. This gives a topology. Descendant cones including their root are clopen, and any open set containing s contains a clopen neighbourhood, obtained by retaining just descendants joined to s through nodes of the set.

Its complement is open since every point outside the retained subtree loses at most one immediate child. Thus T is zero-dimensional Hausdorff and crowded. A countable clopen subcover refining any cover of T can be disjointified by subtracting earlier terms, giving even a disjoint open refinement on the sum.

No injective sequence can converge to s. Eventually it must lie in the cone of s, and each child cone can contain only finitely many terms. From the child indices visited choose an infinite subsequence with summable reciprocals and omit all those cones in a neighbourhood of s. Hausdorffness now implies sequential discreteness.

An infinite compact subset of T would be countable compact Hausdorff, hence first countable (separate a point from each other point and use compactness off a neighbourhood) with a nonisolated point giving a nontrivial convergent sequence. A compact set in the sum meets only finitely many summands, so is finite and has empty interior.

The summand cover repeated disproves Menger. For Reznichenko, form the closure of A by iterating addition of nodes having children in the current set with divergent reciprocal sum, taking unions at limits. This stabilizes and gives the closure by the open-set test. Induct on entry rank at s outside A.

If its children in A have divergent sum, take disjoint finite blocks of them of weight at least one. Otherwise infinitely many children of lower positive rank enter, with divergent total weight. Enumerate these children and use their inductively supplied blocks within their own disjoint cones (the construction always stays in the cone). At stage n take the union of block n for each of the first n children. These finite blocks are disjoint and every neighbourhood contains one of those children, hence meets all sufficiently late blocks. The argument applies within the summand of the limit.

### B035

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Menger](../../../content/properties/menger.md) · [Open path components](../../../content/properties/open-path-components.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Let Y be the one-point Lindelöf extension of an uncountable discrete set with co-countable neighbourhoods of the added point. It is Hausdorff and Menger since one first member leaves countably many points. Each infinite subset contains a countably infinite closed discrete subset, ruling out relative compactness by the cover consisting of its complement and individual isolating sets.

Thus Y is not sigma-relatively compact. Start with its cone, collapsing the top of Y times [0,1] to a point. This is Hausdorff, path connected and Menger, and contains Y as a closed base. Use a Hausdorff gadget G of countably many copies of the interval sharing just endpoints p,q. Interiors are open with usual topology.

A basic neighbourhood of p takes an initial segment in each interval, taking [0,1/2) on all but finitely many. Use terminal segments symmetrically at q. Both half-intervals have the midpoint in their closures, so disjoint real neighbourhoods with disjoint closures cannot pull back around p,q. Every continuous real function identifies p,q.

G is path connected and sigma-compact by its individual arcs. For the current space Z with fixed point z_0, adjoin Z times G by identifying (z,p) with z and every (z,q) with z_0. Use the quotient topology. Z is closed embedded since closed subsets pull back to closed endpoint slices. Any two disjoint opens in Z extend disjointly by taking their products with a common open p-neighbourhood and adding the whole product over a disjoint q-neighbourhood to the one containing z_0, if any.

The new space is Hausdorff since interior points can also be separated from both endpoint slices using G, and the interior retains the product topology. It is path connected and Menger. Products of Menger spaces with compact spaces are Menger by covering each compact fibre finitely and shrinking in the base, and countable unions of Menger spaces are Menger by splitting the innings into countably many infinite subsequences.

Iterate countably with the final topology. Hausdorffness follows by extending disjoint opens stage by stage, and Y remains closed by the trace criterion. The union is path connected and Menger. Every continuous real function is constant on each earlier stage by the next attachments, hence constant everywhere, giving the F condition. Sigma-relative compactness would pass to Y by adjoining its open complement to lifted covers, a contradiction.

### C035

**Proposed construction.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Menger](../../../content/properties/menger.md) · [Nodec](../../../content/properties/nodec.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Use X=D disjoint union (N×N), with |D|=c. Proper closed sets are all subsets having countable trace on D and supported on finitely many rows of N×N. This is an ideal of countable sets, so nonempty open sets meet and are dense. Consequently real functions are constant, giving the zero-set F property, and nowhere dense subsets are all closed.

A nonempty selection in the first cover leaves at most countably many points, which can be covered one per subsequent inning, giving Menger. For each n take the family of complements of tails {(n,j): j≥m} as m varies. Each row is closed discrete, so every compact set meets it finitely and this is a k-cover. For any finite selections choose one point sufficiently far out on each row to miss every selection there. The set of these points is compact, as each nonempty open set leaves only finitely many of them uncovered. No chosen set contains it, refuting k-Menger.

### C045

**Proposed construction.**

**Required**  [Quasi-H-closed](../../../content/properties/quasi-h-closed.md) · [Has a σ-point-finite base](../../../content/properties/sigma-point-finite-base.md) · [Superconnected](../../../content/properties/superconnected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

In the unit interval enumerate all finite nonempty lists of nonempty rational basic open sets. For list i choose a finite set F_i meeting every listed open, using fresh points throughout. Let D be the interval minus the union of the F_i. Keep D open in its usual relative topology, and add a point p_i for each list with basic neighbourhoods {p_i}∪(D∩O) for ordinary open O containing F_i.

This is Hausdorff by separation of the distinct disjoint finite sets and singletons, and has a countable base by metric neighbourhoods of finite sets, hence a σ-point-finite base. Every nonempty open has trace on D containing D intersected with some nonempty ordinary basic open. For any finite list of these traces, the p_i supplied by the corresponding list belongs to all their closures by usual density of D.

For an open cover choose such ordinary neighbourhoods inside its members at each p_i and ordinary relative ones for each point of D. The resulting ordinary open sets cover the compact interval, so finitely many suffice. The corresponding original members cover dense D, which gives quasi-H-closedness by finiteness. For inning n take every basic neighbourhood with trace on D of Lebesgue measure below 2^(-n-2), starting at zero. These cover by finiteness of every F_i, but single selections cannot cover D of measure one.

### C072

**Proposed construction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [F-space](../../../content/properties/f-space.md) · [Locally σ-compact](../../../content/properties/locally-sigma-compact.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Rothberger](../../../content/properties/rothberger.md)

Use a countable tree T in which each vertex has one parent, countably many numbered children, and all parent rays eventually merge. For example use a doubly infinite spine with the next spine vertex child 0 and attach ordinary countably branching descendant trees at all other slots. Fix a free ultrafilter p on N.

A set is open if at each of its points the indices of children in the set belong to p. Descendant cones including their roots are clopen (omitting one child is harmless), separate points and give Hausdorffness. Within a neighbourhood keep only the descendants reached from its point along paths entirely inside that neighbourhood.

This is open by the child rule and closed since every omitted descendant has a cone missing the retained set and the original cone is clopen. Hence T has a clopen base, is crowded and has Gδ points by countability. A point outside an open O belongs to cl O exactly when p-many children belong to cl O: if p-many children avoid the closure, combine open neighbourhoods of them missing O with the point itself.

For the converse every neighbourhood meets such a child's neighbourhood. Thus closures of opens are open. The space is homogeneous: match the parent rays from any two vertices, at each ancestor using a finite permutation of child slots to match the next vertex, and extend by matching numbered descendant trees on unused slots.

These permutations preserve p. Take the disjoint sum of c copies of T, still homogeneous, crowded, with Gδ points and open closures of opens. Disjoint opens have disjoint clopen closures, which are zero sets. Every open cover admits a partition by clopen sets refining it: in each copy take a countable clopen subcover refining the cover and subtract from each member all predecessors.

Every subspace within a copy is countable with a clopen base and hence normal by using the same partition argument for the cover by complements of disjoint closed sets. This gives complete normality of the sum. Each point has its countable copy as σ-compact neighbourhood. Repeating the cover by copies witnesses failure of Rothberger.

Related arguments include [C088](dense.md#c088), [C091](game.md#c091), [C115](dense.md#c115).

### D017

**Proposed construction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Lindelöf](../../../content/properties/lindelof.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Projectively Menger](../../../content/properties/projectively-menger.md)

Take Baire space ω^ω and a maximal almost disjoint family M of countably infinite subsets, so every infinite set meets some member infinitely. Let I consist of subsets of finite unions of M-members and finite sets. Refine the topology with basic sets O minus E for ordinary open O and E in I. Each basic set loses at most countably many points, so countably many ordinary opens covering the space in a basic refinement leave only countably many further points to cover.

An injective sequence meets some M-member infinitely, and deleting that member except the proposed limit precludes convergence. For x in the refined closure of each A_n, if x occurs in any A_n select it there and fill the other choices arbitrarily. Otherwise, for every usual basic neighbourhood O of x, A_n intersect O is outside I.

Split the indices into infinite blocks, infinitely many per such O from a countable local base. On successive blocks for O choose distinct points in A_n intersect O avoiding finitely many previously recorded members of M for this O. Record one new member meeting the chosen points infinitely, by maximality.

The points selected in O now meet infinitely many distinct members infinitely, hence are outside I. This proves the required closure. The continuous identity onto ordinary Baire space witnesses failure of projective Menger, since finite choices from the covers by bounds on coordinate n miss a function exceeding all chosen bounds.

### D091

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Normal](../../../content/properties/normal.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Start on ordinary Cantor space K. For distinct x,y write d(x,y) for their first differing index. Enumerate its nonempty perfect subsets P, at most continuum many, and choose distinct representatives x_P in P by transfinite recursion since each P has size continuum. At x_P choose a free ultrafilter p_x on the indices containing the infinite set of d(x,y) for y in P minus x.

Choose arbitrary free ultrafilters elsewhere. Give x basic neighborhoods consisting of x and all y with d(x,y) in an element of p_x. These are clopen since away from x membership is ordinarily locally constant, and they refine the usual topology. Every nonempty open contains an ordinary open shell, so ordinary cylinders form a countable π-base.

The ordinary Cantor metric gives a regular Gδ-diagonal by the continuous identity. Any cover has a subcover of countable size: choose one basic neighborhood at each center refining it. Their punctured bodies are ordinary open, hence countably many cover their union. The remaining ordinary closed set is countable, since any nonempty perfect subset P in it would have its representative x_P with the chosen punctured neighborhood meeting P.

Use the perfect set theorem for closed subsets of Cantor space and cover the remaining points one by one. The resulting regular Lindelöf space is paracompact Hausdorff and collectionwise normal. No injective sequence converges, since ordinary convergence allows passage to strictly increasing indices of first difference from the limit, and a free ultrafilter neighborhood can omit infinitely many by splitting those indices.

T₁ therefore gives sequential discreteness. Any compact subset is homeomorphic to its ordinary metric image by compactness, hence finite. The space is realcompact as it is Lindelöf and Tychonoff. Every subspace A is realcompact too: over the closed product-of-reals embedding of the whole space add on A the coordinates 1/dist(x,y) for y outside A, using ordinary Cantor distance.

These continuous coordinates give a closed graph in that product times the additional real factors, since approaching any omitted y forces its coordinate to diverge. Finally ordinary cylinder covers with nth cylinder lengths n+2 defeat Rothberger by fair coin measure, as the chosen measures sum to at most one half.

Related arguments include [D051](omega-selection.md#d051).

### D114

**Proposed construction.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [KC](../../../content/properties/kc-space.md) · [Menger](../../../content/properties/menger.md)

**Excluded**  [σ-discrete](../../../content/properties/sigma-discrete.md)

On ω₁ let proper closed sets be exactly those of order type less than ω². They form an ideal: each is a finite union of sets of type at most ω, and ω successive infinite blocks in a finite union would require a piece to contribute infinitely often in one block and occur again later, impossible. Nonempty opens are cocountable and thus intersect.

A nonclosed set contains a countable set of type ω², dense in the whole space, which proves countable tightness. Every infinite set contains a subset of order type ω, closed discrete even in the ambient space, so no infinite set is compact. Finite sets are closed, giving KC. One nonempty selection from the first cover leaves at most countably many points to be covered individually at subsequent turns. This gives Menger. A discrete set is countable since an open set isolating one of its points omits only countably many other points. Hence X is not σ-discrete.

### E072

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

On C = 2^N let S_n(x) be the ordinary clopen shell of points first differing at index n. Assign to each nonempty ordinary perfect P a distinct x_P in P by recursion over at most continuum many sets of size continuum. Choose bijections b_x from N to the rationals so that the infinitely many n whose shell at x_P meets P have dense image under b_{x_P}, by first labelling an infinite coinfinite subcollection with a dense coinfinite subset.

Give x basic neighbourhoods consisting of x and all its shells except those labelled in a nowhere dense subset of the rationals. Finite unions of exclusions are allowed, ordinary cylinders are open by finite exclusions, and the bases are clopen by the shell description. Thus X is Hausdorff, and ordinary cylinders give a countable pi-base.

For any open cover choose a subordinate basic set at every point. The union of their ordinary interiors has countable complement, since an uncountable closed complement contains a perfect P, contradicted by the shell through P included at x_P. Ordinary second countability and then covering the remainder give a countable clopen refinement, which disjointifies by subtracting earlier members.

This implies collectionwise normality by refining an open cover meeting at most one member of a given discrete closed family at a time, and grouping the disjoint pieces. Every compact subset is metrizable by the continuous identity injection into ordinary C. No injective sequence can converge to x, as it would visit infinitely many shells whose labels have an infinite nowhere dense subset (take a monotone subsequence), excludable at x.

Thus compact subsets are finite. If x is in the closure of A but not in A, the labels of shells meeting A are somewhere dense in the rationals. In an open interval of density take a countable base of smaller intervals and for each collect one A-point from each occupied shell labelled there. These sets are infinite and any basic neighbourhood of x contains one whole such set, by nowhere density of its exclusions. Finally the ordinary cylinder covers of lengths n+2 prevent Rothberger selection, since the sum of the fair product measures of one cylinder per cover is only one half.

### E114

**Proposed construction.**

**Required**  [Normal](../../../content/properties/normal.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Rothberger](../../../content/properties/rothberger.md)

Take C = 2^N and write S_n(x) for the ordinary clopen shells of first difference at n. Enumerate the at most continuum many nonempty ordinary perfect sets P and choose distinct x_P in P by their continuum size. Choose a free ultrafilter p_x on N for each x, at x_P containing the infinite set of indices of shells meeting P.

At x take basic sets consisting of x and the full shells with indices in a member of p_x. These are clopen since all shells are ordinarily open and finite exclusions give the ordinary topology as a coarser topology. This is a basis by finite intersections. In a refinement of a cover by one such set centred at each point, the union of the ordinary interiors has countable complement.

Otherwise that closed complement contains a perfect P, but the basic set at x_P contains a shell meeting P. Ordinary second countability and covering the remaining countably many points give Lindelöfness, hence normality by regularity. Every nonempty open set contains an ordinary cylinder, so C is separable and nowhere locally countable.

No injective sequence converges, since ordinary convergence to x would visit infinitely many distinct shells and one of two disjoint infinite parts of their indices can be excluded by p_x. Adjoin as a disjoint summand a countably infinite discrete set D together with one point q with neighbourhoods given by q and members of a free ultrafilter on D.

This summand is regular Lindelöf by its clopen bases and size, and has no convergent injection by the same splitting argument. T1 now implies sequential discreteness. The sum injects continuously into a metric space by ordinary C and the usual convergent sequence on the other summand. Pulling back the distance inequalities d &lt; 1/n gives a regular G-delta diagonal.

The ordinary cylinder covers of C of lengths n+2, each enlarged by the other summand, defeat Rothberger selection by the bound one half on total selected fair product measure in C. Finally q is the unique locally countable nonisolated point, hence fixed by all homeomorphisms. The union of D with a countable dense subset of C is dense, as is the same set with q added. They cannot be interchanged.

### F042

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Perfectly normal](../../../content/properties/perfectly-normal.md)

Use Moore's oscillation theorem from the L-space construction. For multiplicatively independent circle elements z_ξ (ξ&lt;ω₁) use w_β(ξ)=z_ξ^{osc(ξ,β)+1} for ξ&lt;β. The facts used are that for any uncountable disjoint family of increasing k-tuples a, uncountable B⊆ω₁ and prescribed nonempty open arcs U_i, some a and β∈B with a&lt;β satisfy w_β(a(i))∈U_i for all i, and that the restrictions w_β restricted to δ for β≥δ have only countably many possibilities for each countable δ.

The first is the single-column oscillation theorem and Kronecker density (thin the tuples to a uniform finite rotation bound). For the second recall that the oscillation counts crossings of the coherent functions e_ξ,e_β along the finite lower trace L(ξ,β). Induct on δ, the successor case using countably many possible single-coordinate values.

At a limit δ&lt;β, near δ the trace is the fixed finite L(δ,β) followed by L(ξ,δ), by trace concatenation and min L(ξ,δ) tending to δ. Thus on this tail only the finite trace and e_β restricted to δ are extra data, with countably many choices by coherence modulo finite, and the bounded remainder uses induction.

For each ξ assign distinct circle values to all β≤ξ forming a discrete subspace, avoiding all integer powers of z_ξ, possible by taking a convergent sequence without its limit. Set w_β(ξ) to those values when β≤ξ. In Y={w_β:β&lt;ω₁} every point is a Gδ via its own coordinate. Every countable subset is closed discrete by taking a coordinate above its bound and any additional point under consideration.

Thus compact subsets are finite. Y is Lindelöf: otherwise recursively choose an ω₁-long right-separated sequence of points with basic boxes excluding later points. Thin to increasing indices and supports forming a Δ-system, with common basic arcs in the root and fixed prescribed basic arcs in the ordered disjoint petals.

The single-column theorem gives a later point in an earlier box (include each point index in its petal with a vacuous condition if absent, thinning away the finite root). This is impossible. Every countable projection remains countable since it is bounded, using the restriction fact and the countably many earlier indices.

Consequently from any sequence of covers choose countable basic subcovers and project on all coordinates used, then cover the first n projected values at stage n by finitely many original sets. This gives eventual coverage. Take the Alexandroff duplicate of Y: the upper points are isolated, and a lower point has basic neighbourhoods over a base neighbourhood in Y in both copies, except for its own upper twin.

This space is regular Hausdorff by shrinking in Y and excluding the twin, and Gδ points persist. Compacta project to finite sets with finite fibres. For each open cover the two-point fibre over any point is covered by finitely many members covering all fibres over some neighbourhood. Apply the preceding eventual finite-selection property to these neighbourhood covers and lift the choices, giving Hurewicz since proper unions covering eventually must represent infinitely many distinct sets.

In particular the duplicate is Lindelöf. Its closed lower copy cannot be Gδ: the uncountable open discrete upper copy would be a countable union of closed discrete sets, each countable by Lindelöfness.

## Partial results and failed approaches

### A031

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Totally separated](../../../content/properties/totally-separated.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread.

Every sequence of clopen partition covers with cell measures bounded at turn n by 2^(-n-2) defeats Rothberger selections: the join of all selected clopens has measure at most 1/2, so a nonempty complementary clopen meets X. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A030](game.md#a030), [A051](diagonal.md#a051), [A067](symmetry.md#a067), [A079](selection.md#a079), [A099](disconnection.md#a099).

### A064

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Countable π-weight gives separability. In a monotonically normal space any discrete set can be expanded into pairwise disjoint nonempty opens by applying the operator to isolating neighborhoods, so here every discrete subspace is countable. A countable space is Rothberger, and a first-countable nonisolated T₁ point would yield an infinite compact convergent sequence, so one needs uncountably many points and non-first-countable behavior at every nonisolated point.

I cannot show that the monotone operator and global countable π-base force a sequence. The obvious example of adding a single free ultrafilter limit to a countable discrete space avoids sequences but is countable.

### A079

**Partial result or failed approach.**

**Required**  [Lindelöf](../../../content/properties/lindelof.md) · [Normal](../../../content/properties/normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread.

Every sequence of clopen partition covers with cell measures bounded at turn n by 2^(-n-2) defeats Rothberger selections: the join of all selected clopens has measure at most 1/2, so a nonempty complementary clopen meets X. Every countably compact subspace is compact by hereditary Lindelöfness. An infinite compact subspace would contain a copy of βN: choose countably many points with pairwise disjoint clopen neighbourhoods by repeated splitting, then all partitions of the points have disjoint closures by extremal disconnectedness, identifying their compact closure with βN.

This contradicts |X| = c &lt; 2^c. Thus strong KC holds. Regular Lindelöf spaces are normal, and disjoint clopen closures of cozeros are disjoint zero sets. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A030](game.md#a030), [A031](selection.md#a031), [A051](diagonal.md#a051), [A067](symmetry.md#a067), [A099](disconnection.md#a099).

### A087

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [k-Menger](../../../content/properties/k-menger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

In a Tychonoff F-space any infinite compact subspace contains a copy of βℕ. Choose a sequence in the compact subspace with pairwise disjoint cozero neighborhoods by splitting an open piece still meeting the compactum infinitely often, keeping one small neighborhood for the next point and a disjoint infinite piece for continuation.

For every partition of the sequence the two unions of cozero neighborhoods are cozero sets, hence have disjoint closures. Thus the extension from βℕ onto the compact closure of the sequence is injective by separation of ultrafilters. But βℕ is not hereditarily normal. For a continuum-sized almost disjoint family of infinite subsets of ℕ take one free ultrafilter over each member.

The subspace consisting of these ultrafilters and ℕ is separable and contains the ultrafilters as a closed discrete set of size continuum, contradicting normality by the Urysohn function count. Thus any proposed space is anticompact, reducing k-Menger to ω-Menger. I do not know whether ω-Menger forces Rothberger for these completely normal F-spaces.

Related arguments include [A115](omega-selection.md#a115).

### B016

**Partial result or failed approach.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Rothberger](../../../content/properties/rothberger.md) · [Second category](../../../content/properties/second-category.md)

**Excluded**  [Dispersion-free](../../../content/properties/dispersion-free.md) · [Semiregular](../../../content/properties/semiregular.md)

I get an example under CH. Take an ordinary dense Luzin subset L of the real line of size ℵ₁ meeting each interval uncountably and each meagre set countably, by avoiding the earlier meagre Fσ sets in a CH recursion and visiting every basic interval uncountably often. This is Rothberger since choices on alternating turns covering a countable dense subset leave only a nowhere dense portion of L, countable by the Luzin property.

Refine by allowing countable deletions from ordinary opens. Rothberger persists by first applying the old property to ordinary enlargements of basic covers on alternate turns, then covering the countable omissions. Call this Y. It is nonseparable and totally separated, the latter since the ordinary complement of L is dense.

It is of second category since a nowhere dense subset can only have a nowhere dense ordinary set of condensation points (each ordinary interval has a smaller interval on which the subset is countable), leaving just countably many further points by second countability of the ordinary topology.

Attach countably many rooted countably branching trees of nodes, and a point p. Label the roots by different points ordinary-dense in L, and give each descendant its root's label. An open has open Y trace, includes all but finitely many children of each included node, includes a punctured Y-neighbourhood of the label at each included root, and if containing p includes all but finitely many children of every node.

These conditions define a T₁ topology. The extension stays Rothberger by countable addition. Every clopen containing p contains every node by their shared children, then meets every nonempty open of Y by ordinary density of labels and uncountability in each interval. Thus it is connected. Off p the map to ordinary L given by the labels and the identity is continuous.

Its fibres are totally disconnected since nonroot descendant cones are clopen there and the remaining label and root give only a finite T₁ space. So p is a dispersion point. There is a Gδ diagonal: cover the punctured space by the inverse images of ordinary intervals of diameter less than 1/n, adding a neighbourhood of p containing only p and nonroot nodes and omitting the first n such nodes.

These covers eventually separate differently labelled pairs and pairs involving p. The countably many remaining equal-label distinct pairs are separated by individual two-member covers of singleton complements. Taking unions of member squares and then intersecting gives the diagonal. Thus points are Gδ, and the open Y ensures second category.

On Y the interior of the closure of any refined open is ordinary open, since ordinary intervals remain uncountable and countable deletions do not affect closures of ordinary opens. The complement of a countable ordinary dense subset in Y is a nonempty open with no nonempty regular open inside (restriction to an open subspace preserves regular openness). This precludes semiregularity. My obstacle is replacing the Luzin construction in ZFC or obtaining a negative consistency proof without adding separation assumptions.

Related arguments include [B048](selection.md#b048).

### B048

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [Rothberger](../../../content/properties/rothberger.md)

I get an example under CH. Take an ordinary dense Luzin subset L of the real line of size ℵ₁ meeting each interval uncountably and each meagre set countably, by avoiding the earlier meagre Fσ sets in a CH recursion and visiting every basic interval uncountably often. This is Rothberger since choices on alternating turns covering a countable dense subset leave only a nowhere dense portion of L, countable by the Luzin property.

Refine by allowing countable deletions from ordinary opens. Rothberger persists by first applying the old property to ordinary enlargements of basic covers on alternate turns, then covering the countable omissions. Call this Y. It is nonseparable and totally separated, the latter since the ordinary complement of L is dense.

It is of second category since a nowhere dense subset can only have a nowhere dense ordinary set of condensation points (each ordinary interval has a smaller interval on which the subset is countable), leaving just countably many further points by second countability of the ordinary topology.

Attach countably many rooted countably branching trees of nodes, and a point p. Label the roots by different points ordinary-dense in L, and give each descendant its root's label. An open has open Y trace, includes all but finitely many children of each included node, includes a punctured Y-neighbourhood of the label at each included root, and if containing p includes all but finitely many children of every node.

These conditions define a T₁ topology. The extension stays Rothberger by countable addition. Every clopen containing p contains every node by their shared children, then meets every nonempty open of Y by ordinary density of labels and uncountability in each interval. Thus it is connected. Off p the map to ordinary L given by the labels and the identity is continuous.

Its fibres are totally disconnected since nonroot descendant cones are clopen there and the remaining label and root give only a finite T₁ space. So p is a dispersion point. There is a Gδ diagonal: cover the punctured space by the inverse images of ordinary intervals of diameter less than 1/n, adding a neighbourhood of p containing only p and nonroot nodes and omitting the first n such nodes.

These covers eventually separate differently labelled pairs and pairs involving p. The countably many remaining equal-label distinct pairs are separated by individual two-member covers of singleton complements. Taking unions of member squares and then intersecting gives the diagonal. The deletion of p is disconnected, since a nonroot descendant cone is relatively clopen.

There is no countable dense set since Y is open and nonseparable, so the homogeneity condition holds vacuously. I cannot dispense with the additional set theory or exclude all examples in another model. In particular the obstruction to uncountable metric Rothberger spaces does not automatically apply to a Gδ diagonal without regularity.

Related arguments include [B016](selection.md#b016).

### B073

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [σ-connected](../../../content/properties/sigma-connected.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

A candidate must be connected and hence Lindelöf, since the intersection graph of any star-finite open refinement is connected and has finite degrees. Even a countable partition into closed pieces must be impossible. The countable-closed-sets condition makes every separable subspace discrete. In particular ordinary connected metric or arc constructions do not work.

The stronger P-space assumption would actually imply Rothberger in this Lindelöf situation, by taking the open common refinement obtained by intersecting one neighbourhood per cover at each point, then using a countable subcover. I have no construction maintaining connectedness against countable closed partitions while avoiding both separable connected pieces and this covering obstruction.

### C005

**Partial result or failed approach.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

Hurewicz implies Lindelöf by repeating covers. The diagonal assumption yields Hausdorffness, and any infinite compact subspace would be metrizable by the compact Gδ-diagonal theorem, giving a nontrivial convergent sequence. Such a sequence contradicts extremal disconnectedness by splitting a subsequence into alternating disjoint open neighbourhoods.

Also the diagonal covers can be reduced to countable covers and then replaced by their clopen closures, separating points and giving a continuous injection into a metric cube. I cannot show Hurewicz forces this injection to generate enough compact sets, or find an extremally disconnected refinement keeping Hurewicz at continuum size.

### C020

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Has a σ-locally finite $\pi$-base](../../../content/properties/sigma-locally-finite-pi-base.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Under CH I get the following conditional construction. In Cantor space let I be the ideal of subsets S of N with finite sum of 1/(n+1) over S. Refine the topology at each x by allowing all first-difference levels in N∖S together with x itself, for arbitrary S∈I. These are clopen basic sets since membership off x is ordinary locally constant.

Every nonempty open contains an ordinary cylinder, translations by binary addition act as homeomorphisms, and no injective sequence converges: along a converging sequence first-difference levels tend to infinity and an infinite sparse subsequence has summable levels. Enumerate the ordinary closed sets and the even-coordinate strings separately in type ω1.

Starting with the countable finite-support subgroup, at stage α adjoin a generator with the α-th even string, ensuring its translates by the current countable subgroup avoid all earlier closed sets' relative boundaries in the respective fixed-even-string fibres. This is possible by Baire in the free odd coordinates and CH.

In the resulting dense subgroup H every point of any ordinary closed F isolated in the refined topology relative to F must be in the boundary of F in its even-string fibre, since the odd levels have divergent harmonic sum. Thus only countably many points of H are so isolated in F. Every relatively open U of H is a countable union of clopens: remove the ordinary relative interior, and for remaining points take F the ordinary closure of H∖U.

Each such point lies in F but has a basic neighbourhood avoiding H∖U, so is isolated in F since away from its centre that neighbourhood is ordinarily open. Cover the countable remainder individually by basic sets inside U. Hence H is hereditarily Lindelöf, with a clopen base, and perfectly normal (disjoint clopen refinement by subtracting predecessors in a countable clopen refining cover).

The even projection maps continuously onto Cantor space, preventing Rothberger and even omega-Rothberger by using covers by opens of measure less than 2^(-n-2) at inning n, which include neighbourhoods of every finite set. Ordinary cylinders give countable π-weight, hence ccc and a σ-locally finite π-base. I cannot remove CH from the boundary-avoidance recursion or obtain an opposing model.

Related arguments include [C023](selection.md#c023), [C056](dense.md#c056), [C110](countability.md#c110).

### C023

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Under CH I get the following conditional construction. In Cantor space let I be the ideal of subsets S of N with finite sum of 1/(n+1) over S. Refine the topology at each x by allowing all first-difference levels in N∖S together with x itself, for arbitrary S∈I. These are clopen basic sets since membership off x is ordinary locally constant.

Every nonempty open contains an ordinary cylinder, translations by binary addition act as homeomorphisms, and no injective sequence converges: along a converging sequence first-difference levels tend to infinity and an infinite sparse subsequence has summable levels. Enumerate the ordinary closed sets and the even-coordinate strings separately in type ω1.

Starting with the countable finite-support subgroup, at stage α adjoin a generator with the α-th even string, ensuring its translates by the current countable subgroup avoid all earlier closed sets' relative boundaries in the respective fixed-even-string fibres. This is possible by Baire in the free odd coordinates and CH.

In the resulting dense subgroup H every point of any ordinary closed F isolated in the refined topology relative to F must be in the boundary of F in its even-string fibre, since the odd levels have divergent harmonic sum. Thus only countably many points of H are so isolated in F. Every relatively open U of H is a countable union of clopens: remove the ordinary relative interior, and for remaining points take F the ordinary closure of H∖U.

Each such point lies in F but has a basic neighbourhood avoiding H∖U, so is isolated in F since away from its centre that neighbourhood is ordinarily open. Cover the countable remainder individually by basic sets inside U. Hence H is hereditarily Lindelöf, with a clopen base, and perfectly normal (disjoint clopen refinement by subtracting predecessors in a countable clopen refining cover).

The even projection maps continuously onto Cantor space, preventing Rothberger and even omega-Rothberger by using covers by opens of measure less than 2^(-n-2) at inning n, which include neighbourhoods of every finite set. Translations interchange any two members, ordinary cylinders give countable π-weight and compact sets are finite because the ordinary continuous injection makes each compact set metrizable. The clopen refinements separate closed pairs with empty partitions. I lack a construction without CH or a model of impossibility.

Related arguments include [C020](selection.md#c020), [C056](dense.md#c056), [C110](countability.md#c110).

### C030

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hausdorff](../../../content/properties/t2.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

There is a useful restriction on any example. If U={f&gt;0} for continuous nonnegative f, then Y=cl U∖U must be discrete. Otherwise take x nonisolated in Y and, by countable tightness from fan tightness, countable A⊂Y∖{x} accumulating at x. Functional separation and a uniformly converging nonnegative sum give a continuous g:X→[0,1] zero at x and positive on A.

Then x adheres to U∩{0&lt;g&lt;1/n} for each n≥1 by first approximating it by A. Choose finite sets there whose union B still accumulates at x. Choose continuous h:[0,1]→[0,1] with h(0)=0, positive elsewhere, and h(g(b))&lt;f(b) for each b∈B, possible by linear interpolation along the g-values since there are finitely many above every positive threshold.

The disjoint cozero sets {f&gt;h(g)} and {f&lt;h(g)} contain B and A respectively, contradicting the F property. Here weak infinite dimensionality gives normality by constant pairs, hence functional separation with T2. Basic disconnectedness implies F, and countable extent makes the closed discrete boundaries countable. I have no argument that this suffices to choose one member per cover, or an example violating Rothberger.

Related arguments include [C034](game.md#c034), [C085](game.md#c085).

### C040

**Partial result or failed approach.**

**Required**  [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [F-space](../../../content/properties/f-space.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Metacompact](../../../content/properties/metacompact.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. We can also ensure the projection to the first ω bits is injective.

At stages α ≥ ω avoid the countably many earlier projected values using dense open requirements, and at the first ω stages give distinct tails consistently with the finite earlier coordinates, reserving the marker coordinates above ω. The projected set meets every positive closed subset of Cantor space because the corresponding positive algebra element is prescribed.

It therefore has full outer measure and is not Rothberger by covers of arbitrarily small summable total chosen measure. The continuous injection gives a Gδ diagonal. The Lindelöf Tychonoff space X is realcompact and thus Dieudonné complete, and paracompact so metacompact. It is weakly Lindelöf and is an F-space by extremal disconnectedness. Its non-Rothberger image rules out Rothberger.

Related arguments include [C001](category.md#c001), [C021](category.md#c021), [C090](remainders.md#c090), [C102](dense.md#c102), [C114](f-spaces.md#c114).

### C051

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Strongly star-Lindelöf](../../../content/properties/strongly-star-lindelof.md)

**Excluded**  [Menger](../../../content/properties/menger.md)

My attempted CH construction takes a dense transversal in the absolute of Baire space. Use the Stone space of the regular-open algebra, restricting to points over actual branches in N^N (membership in the clopens of all their finite prefixes). Enumerate the branches and the closed subsets under CH. When choosing the lift of x, for each earlier closed subset F containing x require that no regular open with closure meeting F only at x belongs to the lift.

Exempt x if it is isolated in a finite intersection of the earlier closed sets, including the whole space. For each fixed F there would be uncountably many gratuitous exemptions if all later intersections were allowed to exempt points for F. One can instead at each x process earlier requirements in enumeration order, skipping a set only when it would make x isolated in a finite intersection with previously accepted sets.

Then only countably many x are skipped for each fixed F, since there are only countably many earlier finite lists and each intersection has countably many isolated points. The accepted requirements are consistent with the prefix filter by taking a nearby point in the common intersection avoiding the finitely many forbidden closures.

This alone controls closures but not membership in a union of clopens. In fact for an arbitrary cover a point on the ordinary boundary F of the union can be covered by a regular open whose closure meets F abundantly, while itself missing F entirely. Thus the proposed Lindelöf argument fails. The transversal would give extremal disconnectedness by density, non-Menger via its continuous image N^N, and countably compact subspaces finite by the coarser metric and absence of convergent injective sequences.

It also has countable π-weight and hence is strongly star-Lindelöf. The remaining difficulty is hereditary normality.

### C076

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Ultraparacompact](../../../content/properties/ultraparacompact.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

The Gδ diagonal implies T1, and disjoint open refinements then supply a clopen base and Hausdorffness. Lindelöfness follows from Hurewicz. In this setting a countable family of refining clopen covers witnesses the diagonal, hence gives a separable metric compression. Any compact subspace is therefore metric and the F property makes it finite by prohibiting convergent injective sequences.

I can enforce absence of sequences by prescribing ultrafilters on annuli in a metric compression, but disjoint cozero sets may still split each annulus and accumulate together. I have not achieved the full F property together with Hurewicz and uncountability.

### D010

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Productively Lindelöf](../../../content/properties/productively-lindelof.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

In a Hausdorff extremally disconnected space compact subsets have clopen separations inherited from the ambient space. An infinite compact subset would contain a copy of βN: choose a sequence in disjoint opens, and the two parts of every partition have disjoint closures by extremal disconnectedness, giving injectivity of the compact extension.

This contradicts Gδ points since a nonprincipal ultrafilter is not a Gδ point of βN. Thus there are only finite compact subsets. Under CH such a space has cardinal at most continuum by the Hausdorff Lindelöf Gδ-points cardinal bound, and listing singletons suggests the Alster obstruction. But I cannot derive the necessary countable subcover for Gδ covers directly from productive Lindelöfness in ZFC, nor verify a non-Rothberger example productive against all Lindelöf factors.

### D042

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Projectively Menger](../../../content/properties/projectively-menger.md)

Here is a conditional construction using CH. Enumerate the points of N^N and all closed subsets without isolated points in length ω₁. At x of index α, for each earlier listed perfect F containing x the set S_F(x) of possible first difference levels of x from another member of F is infinite. Choose positive weights decreasing to zero with divergent sum on each of those countably many infinite sets and on N, by using successive finite blocks meeting the first n requirements in at least n indices and weight 1/n on the nth block.

At x allow neighbourhoods consisting of x and all the shells of points first differing at levels outside a set of finite total x-weight. These are ordinary open off x and closed in the ordinary topology. They generate a clopen base refining the ordinary topology, with the ordinary countable base still a π-base.

No injective sequence converges since ordinary convergence forces first difference levels to infinity, where an infinite subsequence of levels of finite weight can be excluded. Hence the space is sequentially discrete and anticompact, the latter by the continuous injection into the ordinary metric space.

It is hereditarily Lindelöf. Otherwise a right-separated ω₁ sequence exists by successively choosing previously uncovered points of a subspace. The ordinary closures of the tails stabilize by second countability, at a nonempty perfect F since the sequence is injective. A late point x in the sequence, enumerated after F, has a basic neighbourhood avoiding its later tail, impossible because the tail meets every ordinary shell at a level of S_F(x).

Thus the refinement is regular Lindelöf and perfectly normal since opens are Lindelöf unions of clopens. Disjoint closed sets can be separated by clopens by disjointifying a countable clopen refinement, giving empty partitions. The injection into Baire space gives a regular Gδ diagonal by metric entourages. The ordinary image N^N is not Menger by the covers bounding the nth coordinate at turn n, and therefore is not Rothberger either. The difficulty is that the countable stage argument for the weights depends on CH, and I have no converse consistency proof.

Related arguments include [D085](selection.md#d085).

### D057

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Small diagonal](../../../content/properties/small-diagonal.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I have a construction under CH using the Stone space S of the atomless Cantor probability algebra of Borel sets modulo null sets. S is compact Hausdorff and extremally disconnected by completeness of the algebra. Over each Cantor point x choose an ultrafilter p_x containing every measurable set with density one there along the basic cylinders.

This is possible by finite intersections. The cylinder coordinates give a continuous map returning x. Use CH to select distinct x_α, α&lt;ω₁, meeting each positive Borel set in uncountably many density-one points, with every Borel null set in a finite power avoided by all tuples of distinct x_α from a sufficiently late tail.

Indeed enumerate the null constraints in ω₁ steps and the positive sets with cofinal repetitions. When activating a constraint also activate all permutations and recursively the null sets of prefixes with positive-measure sections, by Fubini. At each step avoid the countably many forbidden null sections for distinct previously selected entries since activation. Prefix avoidance ensures nullity, and the density theorem leaves a choice in the prescribed positive set.

The resulting X={p_{x_α}} is dense in S by the positive-set condition, hence extremally disconnected since disjoint open traces lift to disjoint opens in S. Every nowhere dense subset of X is countable: take a maximal disjoint family of clopens away from its closure in S. The family is countable by positive measures, and its join is 1 by density.

Almost every Cantor point has density one in some representative, so only countably many chosen points can be missed. Similarly any open cover can be thinned to a countable one by first taking clopens of dense union and covering the countable remainder. The same works on open subspaces, yielding hereditary Lindelöfness, perfect normality by regularity, and hereditary realcompactness.

The space is Baire and crowded because every nonempty open is uncountable. The disjoint clopen closures for disjoint cozero sets give the zero-set F condition. It is nonseparable, since any countable list of ultrafilters can be covered by clopens with total measure below 1/2 and the complement of their join still meets X.

Thus the condition about pairs of countable dense sets holds vacuously. The continuous injection into Cantor space makes compact subsets metrizable and hence finite since extremal disconnectedness precludes injective convergent sequences. For each cover use countably many refining clopens covering X.

Their representatives cover almost all Cantor points since a positive-measure remainder would have a chosen density-one point. At turn n select finitely many with union missing measure below 2^(−n−1), and use corresponding cover members. Outside a single null set, eventually each Cantor point has density one in some selected representative on each turn by summability and the density theorem.

Only countably many chosen points are exceptional, and these can be included in increasing finite batches. The selected unions are proper for covers without finite subcovers and therefore take infinitely many values by eventual coverage. This gives Hurewicz. The image is not Rothberger since it meets every positive Borel set, whereas choices from cylinder covers of summably small total measure miss such a set.

The metric injection gives a small diagonal by sorting pairs by positive lower distance bounds. This uses a Sierpiński-type selection and I cannot remove the extra hypothesis or rule out a different construction in an opposite model.

Related arguments include [D047](remainders.md#d047), [D108](f-spaces.md#d108).

### D069

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Normal](../../../content/properties/normal.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Normality and the regular diagonal give Tychonoff separation. The ccc reduces arbitrary open closures to closures of countable unions of cozero sets by taking maximal disjoint families inside the open sets, so the space is extremally disconnected. A refinement of Cantor space by first-disagreement shells selected using ultrafilters can retain ccc, normality, the regular diagonal and the non-Rothberger Cantor image.

It need not be basically disconnected: two disjoint ordinary open sets can each meet every shell at a point, making both cozero closures contain it. I do not know a refinement resolving all such splits while retaining normality.

### D082

**Partial result or failed approach.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

A countable π-base gives separability, so each locally countable open family is countable by testing it on the dense set. Para-Lindelöfness therefore gives Lindelöfness. Dense countable subsets of the extremally disconnected cover of Cantor space have a countable π-base and closed pseudocharacter, but are Rothberger. Choosing a lift of every Cantor point would defeat Rothberger by projection. I cannot ensure Lindelöfness of this section: a cover can miss an uncountable closed nowhere dense set after the ordinary open traces have been covered countably.

### D085

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Projectively Rothberger](../../../content/properties/projectively-rothberger.md)

Here is a conditional construction using CH. Enumerate the points of N^N and all closed subsets without isolated points in length ω₁. At x of index α, for each earlier listed perfect F containing x the set S_F(x) of possible first difference levels of x from another member of F is infinite. Choose positive weights decreasing to zero with divergent sum on each of those countably many infinite sets and on N, by using successive finite blocks meeting the first n requirements in at least n indices and weight 1/n on the nth block.

At x allow neighbourhoods consisting of x and all the shells of points first differing at levels outside a set of finite total x-weight. These are ordinary open off x and closed in the ordinary topology. They generate a clopen base refining the ordinary topology, with the ordinary countable base still a π-base.

No injective sequence converges since ordinary convergence forces first difference levels to infinity, where an infinite subsequence of levels of finite weight can be excluded. Hence the space is sequentially discrete and anticompact, the latter by the continuous injection into the ordinary metric space.

It is hereditarily Lindelöf. Otherwise a right-separated ω₁ sequence exists by successively choosing previously uncovered points of a subspace. The ordinary closures of the tails stabilize by second countability, at a nonempty perfect F since the sequence is injective. A late point x in the sequence, enumerated after F, has a basic neighbourhood avoiding its later tail, impossible because the tail meets every ordinary shell at a level of S_F(x).

Thus the refinement is regular Lindelöf and perfectly normal since opens are Lindelöf unions of clopens. Disjoint closed sets can be separated by clopens by disjointifying a countable clopen refinement, giving empty partitions. The injection into Baire space gives a regular Gδ diagonal by metric entourages. The ordinary image N^N is not Menger by the covers bounding the nth coordinate at turn n, and therefore is not Rothberger either. The difficulty is that the countable stage argument for the weights depends on CH, and I have no converse consistency proof.

Related arguments include [D042](selection.md#d042).

### E026

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [F-space](../../../content/properties/f-space.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I can construct an example under CH. Use the Stone space of the complete Boolean algebra of measurable sets modulo null sets in fair Cantor space, and project each ultrafilter to its ordinary Cantor point by the finite cylinders. Enumerate all Borel null sets, all countable sequences of Boolean elements with their joins, and all Boolean elements with Borel representatives in length omega-one.

At stage alpha choose a new ordinary point avoiding the earlier null sets. Require also that it respect the earlier join relations on representatives, which excludes just a countable union of null sets. Include the finite cylinders and all elements of the earlier sequences and their joins, and exclude the null discrepancies for all finite Boolean relations among these countably many representatives.

Then evaluation of these representatives at the chosen point extends to an ultrafilter on the entire algebra, since every selected finite intersection has positive measure. Arrange also to meet every nonzero Boolean element at some stage by scheduling each after its introduction and choosing the point inside its positive representative.

The chosen subspace X is dense, hence extremally disconnected because the ambient Stone space is (the closure of a clopen union is the cylinder of the join). X is hereditarily Lindelöf. For any family of cylinders a countable subfamily has the same join by the finite measure, and only countably many chosen points fail the corresponding join relation.

Thus a countable subfamily covers the union after covering those exceptions separately. So X is hereditarily paracompact, collectionwise normal and ccc, and satisfies the disjoint-closures condition for cozero sets. All countably compact subspaces are compact by hereditary Lindelöfness, and metrizable by injective continuous projection to Cantor space.

They are finite since disjoint annuli about terms of an injective convergent subsequence would give disjoint open unions with intersecting closures. The ordinary projection is an uncountable set meeting every Borel null set countably. It has positive outer measure and is not Rothberger by using cylinder covers of summable total selected measure below that outer measure. Hence X is not Rothberger. I do not have a construction in arbitrary models, or a relative consistency argument for nonexistence.

Related arguments include [E110](selection.md#e110).

### E028

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I have a CH construction. Build rows x_beta of the binary cube on omega-one coordinates. On coordinates xi at least beta assign arbitrary entries so each countable initial set of rows is discrete, using a distinct reserved later column isolating each one of those rows among that initial set. On coordinates below beta choose generic bits as follows.

Enumerate all meagre and all null Borel constraints on countably many coordinates in length omega-one, using CH. For a cofinal type of rows avoid all earlier meagre constraints supported below beta, and for the other cofinal type avoid all earlier null constraints there. One may also require the first type to visit each finite cylinder above any specified bound by scheduling such requirements.

This gives a dense subspace and it is Baire since any countably many dense open sets lift to ordinary dense opens, each containing a countable union of basic cylinders dense by ccc, and the first type meets these dense unions simultaneously inside any prescribed cylinder. The second type projects on the first countably many coordinates to a positive outer measure set, since no fixed Borel null set can contain its tail, defeating Rothberger by small-measure cylinder covers.

Every countable subset is closed by the isolating columns. A right-separated sequence of length omega-one is impossible. Thin its finite separating cylinders to a delta-system with fixed root values and fixed petal sizes. The union of the first countably many petal conditions is dense open and conull by independence on disjoint supports and fixed positive probability.

Every sufficiently late row of either type satisfies one, contradicting right separation since the root values agree. Thus the space is hereditarily Lindelöf and hence completely normal Hausdorff and ccc. I lack a version without CH or the opposite consistency direction.

### E031

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Menger](../../../content/properties/menger.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I have a conditional construction under CH. Choose a dense subgroup H of the Cantor Boolean group of size c meeting each Haar-null Borel set in at most countably many points. Enumerate null Borel sets in ω₁ steps and starting with a countable dense subgroup adjoin at each step a point outside the old group and the translates by old elements of all null sets listed so far.

Lift each h to an ultrafilter on the Haar measure algebra extending its filter of sets of density one at h, taking translates of a fixed such ultrafilter at zero. In the Stone space these lifts are dense since every positive measurable set has density-one points of positive measure and H meets every positive measurable set: its outer measure is positive and a measurable hull is invariant modulo null sets under the dense subgroup, hence conull by ergodicity.

The label map to the Cantor group is continuous and injective on the lifts. The lift space is zero-dimensional Hausdorff and extremally disconnected as a dense subspace of the Stone space of a complete Boolean algebra. Each clopen trace agrees modulo countably many H points with the corresponding measurable set by density differentiation.

In any union of basic clopens, the measure join is already the join of a countable subfamily. The leftover lies in the trace of that join minus the countable union, hence is countable. This proves hereditary Lindelöfness and thus hereditary normality. Countable subsets are closed: at an outside label h surround the other labels by clopen cylinders so small that their union has density zero at h (at distance scale 2^(-n) allocate total mass at most 2^(-2n)).

The complementary element belongs to the ultrafilter at h. Consequently even countably compact subsets are finite. For a sequence of open covers take countable subcovers by Lindelöfness. All opens agree with measurable traces up to countable errors, so these countable covers extend to covers modulo null sets of the ambient probability space by fullness of outer measure.

At stage n take a finite part missing measure below 2^(-n). By summability all but a null set are eventually covered, hence all but countably many H points are eventually covered. Add finite choices exhausting the countable exceptions. With no finite subcover the resulting unions must be infinitely many distinct sets and give Hurewicz.

This gives Menger too, and the translations swap any two specified lifts since the group has exponent two. The regular Lindelöf space is paracompact Hausdorff, hence collectionwise normal. Rothberger fails using covers pulled back from cylinders of measures summing to less than one for any single choices. The construction needs the extra set-theoretic assumption. I cannot remove it or prove consistency of nonexistence.

Related arguments include [E034](lindelof.md#e034), [E035](selection.md#e035), [E047](f-spaces.md#e047), [E062](selection.md#e062).

### E035

**Partial result or failed approach.**

**Required**  [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

I have a conditional construction under CH. Choose a dense subgroup H of the Cantor Boolean group of size c meeting each Haar-null Borel set in at most countably many points. Enumerate null Borel sets in ω₁ steps and starting with a countable dense subgroup adjoin at each step a point outside the old group and the translates by old elements of all null sets listed so far.

Lift each h to an ultrafilter on the Haar measure algebra extending its filter of sets of density one at h, taking translates of a fixed such ultrafilter at zero. In the Stone space these lifts are dense since every positive measurable set has density-one points of positive measure and H meets every positive measurable set: its outer measure is positive and a measurable hull is invariant modulo null sets under the dense subgroup, hence conull by ergodicity.

The label map to the Cantor group is continuous and injective on the lifts. The lift space is zero-dimensional Hausdorff and extremally disconnected as a dense subspace of the Stone space of a complete Boolean algebra. Each clopen trace agrees modulo countably many H points with the corresponding measurable set by density differentiation.

In any union of basic clopens, the measure join is already the join of a countable subfamily. The leftover lies in the trace of that join minus the countable union, hence is countable. This proves hereditary Lindelöfness and thus hereditary normality. Countable subsets are closed: at an outside label h surround the other labels by clopen cylinders so small that their union has density zero at h (at distance scale 2^(-n) allocate total mass at most 2^(-2n)).

The complementary element belongs to the ultrafilter at h. Consequently even countably compact subsets are finite. For a sequence of open covers take countable subcovers by Lindelöfness. All opens agree with measurable traces up to countable errors, so these countable covers extend to covers modulo null sets of the ambient probability space by fullness of outer measure.

At stage n take a finite part missing measure below 2^(-n). By summability all but a null set are eventually covered, hence all but countably many H points are eventually covered. Add finite choices exhausting the countable exceptions. With no finite subcover the resulting unions must be infinitely many distinct sets and give Hurewicz.

The label injection gives a Gδ diagonal, and disjoint cozeros have disjoint clopen closures, which are zero sets. The pullbacks of clopen sets of measure below 1/2 form an ω-cover. The family of inverse images of measurable sets of measure at most 1/2 contains it and is closed under lower limits by Fatou’s lemma, and excludes the whole space. Thus δ fails. I do not have a ZFC construction or a model of nonexistence.

Related arguments include [E031](selection.md#e031), [E034](lindelof.md#e034), [E047](f-spaces.md#e047), [E062](selection.md#e062).

### E062

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Cardinality less than $2^{\mathfrak c}$](../../../content/properties/cardinality-less-than-2-to-c.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

I have a conditional construction under CH. Choose a dense subgroup H of the Cantor Boolean group of size c meeting each Haar-null Borel set in at most countably many points. Enumerate null Borel sets in ω₁ steps and starting with a countable dense subgroup adjoin at each step a point outside the old group and the translates by old elements of all null sets listed so far.

Lift each h to an ultrafilter on the Haar measure algebra extending its filter of sets of density one at h, taking translates of a fixed such ultrafilter at zero. In the Stone space these lifts are dense since every positive measurable set has density-one points of positive measure and H meets every positive measurable set: its outer measure is positive and a measurable hull is invariant modulo null sets under the dense subgroup, hence conull by ergodicity.

The label map to the Cantor group is continuous and injective on the lifts. The lift space is zero-dimensional Hausdorff and extremally disconnected as a dense subspace of the Stone space of a complete Boolean algebra. Each clopen trace agrees modulo countably many H points with the corresponding measurable set by density differentiation.

In any union of basic clopens, the measure join is already the join of a countable subfamily. The leftover lies in the trace of that join minus the countable union, hence is countable. This proves hereditary Lindelöfness and thus hereditary normality. Countable subsets are closed: at an outside label h surround the other labels by clopen cylinders so small that their union has density zero at h (at distance scale 2^(-n) allocate total mass at most 2^(-2n)).

The complementary element belongs to the ultrafilter at h. Consequently even countably compact subsets are finite. For a sequence of open covers take countable subcovers by Lindelöfness. All opens agree with measurable traces up to countable errors, so these countable covers extend to covers modulo null sets of the ambient probability space by fullness of outer measure.

At stage n take a finite part missing measure below 2^(-n). By summability all but a null set are eventually covered, hence all but countably many H points are eventually covered. Add finite choices exhausting the countable exceptions. With no finite subcover the resulting unions must be infinitely many distinct sets and give Hurewicz.

Its cardinal c is below 2^c. Extremal disconnectedness gives basic disconnectedness, and the cylinder covers pulled back from H of individual measures bounded by 2^(-n-2) defeat any single selections by full outer measure. I do not know if the existence of a suitably small Hurewicz lift failing Rothberger can be proved without CH, or ruled out under another axiom.

Related arguments include [E031](selection.md#e031), [E034](lindelof.md#e034), [E035](selection.md#e035), [E047](f-spaces.md#e047).

### E099

**Partial result or failed approach.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Normal](../../../content/properties/normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Projectively γ](../../../content/properties/projectively-gamma.md)

A conditional example uses CH. In ordinary Cantor space with fair product measure choose an uncountable set S meeting each null Borel set countably, by enumerating those sets in length omega-one and avoiding all earlier ones and points at each stage. Refine the topology on S as follows. At x allow the removal from a cylinder about x of relatively tiny clopen pieces of its ordinary first-difference shells, requiring the fraction removed in shell n to tend to zero.

These sets are ordinary closed before restriction to S, and clopen in the refined topology because every included shell piece is ordinarily open and finite unions of the removals remain permissible. The result is zero-dimensional Hausdorff and has the ordinary metric as a coarser topology. There is no injective convergent sequence.

Such a sequence would visit infinitely many different shells at its ordinary limit and one can remove a clopen piece of relative measure at most 1/(n+1) about one term in each of these shells. For any family of basic sets take O to be the union of the ordinary interiors of their full Cantor versions.

The uncovered centres are points of density one of O by the vanishing removed fractions, so form a null subset of the complement by the density theorem for binary cylinders. Only countably many such centres are in S. Ordinary second countability therefore gives hereditary Lindelöfness, hence complete normality.

For a sequence of covers first use subordinate basic sets at each point. On turn n choose a finite subfamily whose ordinary interiors miss measure less than 2^(-n) of the corresponding union O_n. Except for the countable union of exceptional centres and a null limsup set meeting S countably, all points are then covered eventually.

Add finite choices covering increasing finite initial segments of the exceptional points. If no cover has a finite subcover the unions must be infinitely many distinct sets by eventual coverage and properness. This proves Hurewicz. T1 gives sequential discreteness. The ordinary image S cannot be gamma, since it has positive outer measure.

Use the omega-cover of all open sets of measure below a fixed positive bound smaller than the outer measure, restricted to S. A sequence eventually covering each point would put S inside a liminf of measure at most that bound. The construction depends on CH and I do not have a negative consistency result.

Related arguments include [E104](diagonal.md#e104).

### E110

**Partial result or failed approach.** See the [longer treatment](../studies/probability-algebra.md).

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

**Earlier argument**

I can construct an example under CH. Use the Stone space of the complete Boolean algebra of measurable sets modulo null sets in fair Cantor space, and project each ultrafilter to its ordinary Cantor point by the finite cylinders. Enumerate all Borel null sets, all countable sequences of Boolean elements with their joins, and all Boolean elements with Borel representatives in length omega-one.

At stage alpha choose a new ordinary point avoiding the earlier null sets. Require also that it respect the earlier join relations on representatives, which excludes just a countable union of null sets. Include the finite cylinders and all elements of the earlier sequences and their joins, and exclude the null discrepancies for all finite Boolean relations among these countably many representatives.

Then evaluation of these representatives at the chosen point extends to an ultrafilter on the entire algebra, since every selected finite intersection has positive measure. Arrange also to meet every nonzero Boolean element at some stage by scheduling each after its introduction and choosing the point inside its positive representative.

The chosen subspace X is dense, hence extremally disconnected because the ambient Stone space is (the closure of a clopen union is the cylinder of the join). X is hereditarily Lindelöf. For any family of cylinders a countable subfamily has the same join by the finite measure, and only countably many chosen points fail the corresponding join relation.

Thus a countable subfamily covers the union after covering those exceptions separately. So X is hereditarily paracompact, collectionwise normal and ccc, and satisfies the disjoint-closures condition for cozero sets. All countably compact subspaces are compact by hereditary Lindelöfness, and metrizable by injective continuous projection to Cantor space.

They are finite since disjoint annuli about terms of an injective convergent subsequence would give disjoint open unions with intersecting closures. The ordinary projection is an uncountable set meeting every Borel null set countably. It has positive outer measure and is not Rothberger by using cylinder covers of summable total selected measure below that outer measure. Hence X is not Rothberger. I do not have a construction in arbitrary models, or a relative consistency argument for nonexistence.

Related arguments include [E026](selection.md#e026).

### E116

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

The Gδ condition implies T₁, so the space is regular. Compact subsets have Gδ points and hence are first countable, so sequential discreteness makes them finite. A σ-compact example would therefore be countable and Rothberger. Refining Cantor space by allowing only ultrafilter-large collections of shells around a point can eliminate convergence, and its ordinary compression would prevent Rothberger. However, at a countable dense sequence of centres one can impose increasingly costly covers on omitted shell tails, making the required Hurewicz bounds problematic. I cannot get both conditions together.

### F090

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally ccc](../../../content/properties/locally-ccc.md) · [Rothberger](../../../content/properties/rothberger.md)

**Excluded**  [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

Rothberger implies Lindelöf, so countably many open ccc neighbourhoods cover and the space is ccc. Hereditary collectionwise normality then gives countable spread by separating a discrete set in an open subspace where it is closed. Normal Hausdorff separation supplies cozero neighbourhoods. In a ccc space any open set contains a dense-in-it countable union of cozero sets by maximal disjoint selection.

The F-condition therefore gives extremal disconnectedness. I could not show that these restrictions and Rothberger produce a countable separating family of continuous functions. Nonseparable Lindelöf P-spaces do not furnish examples since a regular P-space with ccc cannot have a nonisolated point, by nesting clopens through ω₁ stages.

### F116

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable spread](../../../content/properties/countable-spread.md)

**Excluded**  [Projectively Menger](../../../content/properties/projectively-menger.md)

Any non-Menger separable metric image must in particular be uncountable. In a first countable Hausdorff candidate anticompactness forces discreteness by convergent sequences, and countable spread would make the space countable. Refining the irrationals by countable deletions preserves the non-Menger image and kills compact infinite subsets but destroys regularity, since an ordinarily dense countable set is then closed and cannot be separated from a point outside it. I do not know a refinement or lift preserving complete normality and countable spread without reintroducing infinite compact subsets.

### O013

**Partial result or failed approach.**

**Required**  [Collectionwise Hausdorff](../../../content/properties/collectionwise-hausdorff.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

Sequential discreteness forces T1, so this needs a perfectly normal Hausdorff example. Deleting countable sets from the usual real topology keeps Lindelöfness and a non-Rothberger continuous image and kills sequences, but the resulting countable dense deletions cannot be separated from retained points by open sets. My extremally disconnected alternatives without sequences either have uncountable closed discrete sets incompatible with collectionwise Hausdorffness in a separable space, or are countable and hence Rothberger.

### O086

**Partial result or failed approach.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Menger](../../../content/properties/menger.md)

Separability and para-Lindelöf imply Lindelöf because a locally countable open family has only countably many members meeting each point of a countable dense set. Thus one needs an uncountable Lindelöf non-Menger example whose every equal-size subset is homeomorphic to it. The lower ordinal topology gives hereditary separability by taking the least element of every subset, but for uncountable cofinality the bounded initial segments defeat Lindelöfness, while countable cofinality gives a countable compact covering.

I could neither force Menger for a general Toronto topology nor construct a suitable non-chain example.

### O094

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Menger](../../../content/properties/menger.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Cardinality less than $2^{\mathfrak c}$](../../../content/properties/cardinality-less-than-2-to-c.md)

The given space would have ccc. Indeed given disjoint nonempty opens U_i and x in the closure of their union, countable tightness puts x in the closure of a countable subunion. That closure is open by extremal disconnectedness and misses all the other U_i. These neighbourhoods together with the exterior of the full closure have a countable subcover by Lindelöfness, a consequence of Menger.

Thus there are only countably many i. The natural large example βℕ has cardinal 2^c and is compact Hausdorff extremally disconnected, but fails countable tightness. I cannot improve the cardinal restriction to a strict bound below 2^c or retain the large cardinality and Menger covering property in a countably tight construction.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
