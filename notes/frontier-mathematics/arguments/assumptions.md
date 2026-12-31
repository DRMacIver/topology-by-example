# Two-sided consistency arguments

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

These arguments propose different answers under different axioms. A name attached to a construction is a dependency to check. In particular a construction under one axiom gives no obstruction under another.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Proposed independence

### A050

**Proposed independence.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal](../../../content/properties/normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Para-Lindelöf](../../../content/properties/para-lindelof.md)

For the negative consistency direction use Shelah's relative consistency theorem that there are no free P-point ultrafilters on N. Strong KC gives T1, so normality gives complete regularity. A nonisolated x would lie in the closure of a countable subset A missing x by applying the fan property to the constant punctured space.

Make a continuous nonnegative function f vanishing at x and positive on A by a uniformly convergent weighted sum of bounded separating functions. Apply the fan property again to A intersected with {f &lt; 1/(n+1)}. The selected range D is countably infinite discrete, since f is positive there and only finitely many selected terms exceed any fixed positive threshold.

Pick pairwise disjoint cozero neighbourhoods of its members by enumerating them, shrinking with closures missing the other members and previously chosen closures. Different parts of any partition of D then have disjoint closures by basic disconnectedness applied to the respective countable unions of cozero neighbourhoods.

Consequently the subsets of D accumulating at x form a free ultrafilter. For a decreasing sequence of its members the fan property gives a selected range in that ultrafilter almost contained in every member of the sequence. This is a P-point, a contradiction. A discrete space is para-Lindelöf. For the positive direction use the relative consistency of Martin's axiom with c &gt; ℵ1.

In this model there is a Q-set A of size ℵ1 in Cantor space (every subset is relatively Fσ), by the standard MA theorem for sets of reals of size below c. There is also a selective free ultrafilter p on N: recursively decide all subsets and functions N to N over c steps by a decreasing modulo finite base, using MA for σ-centred forcing to find an infinite pseudointersection at each stage of size below c, then thinning to decide a subset and make a function constant or injective.

On the countable tree of finite bit strings take all nodes isolated and add one point for each a in A, with neighbourhoods consisting of that point and the initial segments of a at lengths in a member of p. Distinct branches are almost disjoint, yielding Hausdorffness. Closures of opens are open since at a branch tip closure is decided by its own presence or by the lengths of nodes in the open belonging to p, an ultrafilter.

Thus basic disconnectedness holds. Countable strong fan tightness at a tip follows from selectivity: if none of the sets contains the tip, their traces give p-sets P_n. Take an almost-lower-bound B in p (selectivity gives this by choosing a selector for the partition by first exit from the decreasing finite intersections, unless the full intersection is in p).

Choose increasing integer cutoffs so all members of B above cutoff n lie in P_n. By selectivity thin B inside p to at most one point per finite interval of successive cutoffs, deleting the initial finite prefix. Its nth member is then in P_n, as required. Every countably compact subspace is finite: infinitely many tips form a closed discrete set, and any countably infinite set of nodes can be thinned either to an infinite antichain or to a chain by infinite Ramsey.

An antichain has no cluster point, and a chain has at most one possible tip, which can be excluded by thinning to an infinite p-small set of lengths. For normality, any partition of the tips is represented by an eventual two-colouring of the nodes along each branch. Write both parts as increasing unions of relatively closed sets and at a node choose the colour of the earliest closed piece admitting a branch extension, breaking ties arbitrarily.

Along any branch the correct colour eventually wins since finitely many earlier opposite pieces are closed and omit that branch. For disjoint closed sets assign their tips opposite colours and modify the node colours on their node traces accordingly. At each relevant tip the opposite closed trace is p-small, so that tip still has a neighbourhood of its colour. This separates the closed sets by opens. Finally the space is separable with uncountably many closed discrete tips, hence not Lindelöf. A locally countable open family in a separable space is countable, ruling out para-Lindelöfness.

### B013

**Proposed independence.**

**Required**  [Čech complete](../../../content/properties/cech-complete.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Embeds in a topological $W$-group](../../../content/properties/embeds-in-w-group.md)

**Excluded**  [Countable extent](../../../content/properties/countable-extent.md)

Use the classical relative consistency theorems for a Suslin tree (in L) and for MA at ℵ₁. Given a Suslin tree T, take the compact space K of all chains, including the empty chain, in 2^T. The chain condition on supports is closed, and all supports are countable. K is ccc. In an uncountable family of nonempty basic opens thin the finite coordinate sets to a Δ-system with common signs on the root.

If any have empty positive part they are compatible with one another after thinning to that case. Otherwise two maxima of the finite positive chains are comparable, by the Suslin property, and their positive union is a chain avoiding both negative parts. Now X=K minus the empty chain is open, hence ccc and Čech complete, and singleton chains form an uncountable closed discrete subspace.

It embeds in the group of countably supported binary vectors under addition mod two. At zero the first player can require zeros on the first n coordinates of an enumeration of each earlier response's support at round n, ensuring convergence. Translate at other points. Conversely assume MA at ℵ₁. In a W-group every closure point of a set is in the closure of a countable subset by playing from the set against the winning strategy.

The closure of any countable subgroup H is second countable. Use the winning strategy at the identity with histories in H. Its countably many open moves (shrunk to open if necessary) form a local base on the closure, for if none lay there inside a prescribed neighbourhood one could respond in H outside a smaller closed neighbourhood forever.

Translates by H of a countable symmetric local base give a countable base. Thus the closure of any countable set meets a closed discrete subspace D of X only countably. Suppose D uncountable. In a compactification write X as intersection of countably many open sets O_n. For each n fix a countable family of open subsets of X with dense union and with compactification closures inside O_n, by maximal disjointness and ccc.

Recursively for α&lt;ω₁ choose d_α in D outside the closure of previously chosen representatives. Choose an open V_α about d_α whose closure misses that previous set's closure. At that stage choose one representative in each nonempty finite intersection of the fixed opens and V_β for β≤α. Order all these nonempty finite intersections by inclusion, smaller stronger.

This poset is ccc since intersecting conditions are compatible. Below some condition the sets requiring extension inside some V_β for β≥α are dense for every α. Indeed otherwise there is a dense set of conditions each incompatible with all V_β beyond some bound, and a countable maximal antichain of them would give a common bound, impossible.

Use MA below the indicated condition to meet these ω₁ dense sets and those requiring inclusion in a fixed-family member at each level n (dense by the dense unions). The closures in the compactification of representatives lying in each filter condition have the finite intersection property. A common point lies in all O_n, hence in X, and in closures of unboundedly many V_β. Yet by countable tightness it lies in the closure of representatives from a bounded set of stages, contradicting how later V_β were chosen.

### B107

**Proposed independence.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Locally n-Euclidean](../../../content/properties/locally-n-euclidean.md) · [Locally relatively compact](../../../content/properties/locally-relatively-compact.md)

**Excluded**  [Developable](../../../content/properties/developable.md)

Use the CH construction of Rudin and Zenor of a hereditarily separable nonmetrizable Hausdorff manifold, and Todorčević's consistency theorem for the nonexistence of regular S-spaces (also a consequence of PFA). The CH manifold has countable spread, a fixed Euclidean dimension, and compact closed neighbourhoods.

A developable space of countable spread is Lindelöf. For each development cover take the points whose stars refine a prescribed open cover at those points and in that set choose a maximal subset no two of whose members lie in a common development member at this level. It is discrete, hence countable, and its stars cover that set by maximality. Replacing those stars by the corresponding prescribed cover members over all levels proves Lindelöfness. A Lindelöf Hausdorff manifold has a countable atlas and is regular second countable, hence metrizable, so the example is not developable.

For the other direction work where there are no regular S-spaces. Any regular Hausdorff space of countable spread is then hereditarily Lindelöf. A failure gives a right-separated ω₁-sequence in a subspace by recursion on a cover. The sequence is hereditarily separable, since otherwise in a nonseparable subset one can recursively choose points in increasing index order outside the closure of the countably many predecessors already chosen, yielding an uncountable discrete subspace by right separation. This would be a regular S-space.

Let X have the stated local hypotheses and countable spread, without assuming Hausdorffness. Every point has an open neighbourhood V inside a closed compact neighbourhood K covered by finitely many Euclidean charts. Starting with R=X, remove at each step all points with arbitrarily small closed compact Hausdorff neighbourhoods in the current remainder R.

They form an open locally compact Hausdorff subspace: the relative interior of any such neighbourhood consists of such points by compact Hausdorff regularity, and two points can be separated by shrinking one neighbourhood off the other point, using T₁. In V∩R take a point belonging to the maximum number of the finitely many charts.

A relative neighbourhood there lies in all those charts and misses all the others by maximality. It contains arbitrarily small compact Hausdorff neighbourhoods by the Euclidean chart and closedness of R, and these are closed in R since they lie in K and are compact in every chart containing them and disjoint from the other charts covering K. Thus the maximum strictly decreases at each step while V∩R remains nonempty. Countably many layers suffice globally. Each layer is Lindelöf by the S-space assertion, so X is Lindelöf, has a countable atlas and is second countable.

Finally every open U is Fσ even without Hausdorffness. Cover X by countably many closed compact neighbourhoods K as above using their interiors. Within K split U∩K into finitely many pieces by the exact nonempty list of charts containing a point. Each piece is Fσ in each chart on its list, being described there by finitely many open and closed conditions in a metric space.

Intersect one closed piece from each such chart's countable representation. The intersection is closed in every chart on the list because its own closed factor lies entirely inside every other listed chart. It misses the remaining charts, hence is closed in K and X. These countably many intersections cover. For each countable base member U and each closed F in such a representation use the open cover {U,X minus F}. Its stars at points of F equal U, giving a development. This rules out the requested example in this model.

### D011

**Proposed independence.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Nodec](../../../content/properties/nodec.md) · [Separable](../../../content/properties/separable.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [Has a countable $k$-network](../../../content/properties/countable-k-network.md)

Under CH build a dense uncountable Luzin subgroup L of the Cantor group C. Start with a countable dense subgroup, enumerate closed nowhere dense sets in ω₁ steps, and at each step adjoin a point outside the previous countable subgroup and all translates of all sets enumerated so far by members of that subgroup. This is possible by Baire, and the group has exponent two so all new elements avoid the listed sets. Each nowhere dense set meets L countably.

Choose a remote point in β(C minus {0}) outside C minus {0}, by the van Douwen remote point theorem for nonpseudocompact spaces of countable π-weight (here a countable sum of nonempty clopen compact pieces). Such a point avoids the Stone–Čech closure of every nowhere dense subset of that punctured space.

Translate it to p_x in β(C minus {x}) for each x in L. It projects to x in C since all other points have compact neighbourhoods in the punctured space. At x take basic neighbourhoods {x} together with the trace on L of a clopen neighbourhood of p_x. These clopens form a base in the compactification: the punctured space is zero-dimensional metrizable and Lindelöf, so any two disjoint closed sets have a clopen separator by disjointifying a countable clopen refinement.

Applying this to two level sets of a continuous function separating a point of the compactification from the outside of a neighbourhood gives the clopen base there. The refinement includes the ordinary topology by the projection. The basic sets are ordinary open off x, so indeed give a base, and are closed as their complements are ordinary open.

Translation preserves this topology. Since disjoint clopen neighbourhoods can be chosen about any two points inside a given clopen, one can restrict the translation carrying one to the other to a smaller clopen piece and swap that piece with its translate, fixing everything else. This proves strong local homogeneity.

Every nonempty refined open contains a nonempty ordinary open trace, giving separability, a countable π-base and crowdedness. A refined nowhere dense set is nowhere dense in C because ordinary density in an open would give refined density there. Thus it is countable and is closed by remoteness at each point outside it.

Every open subspace is Lindelöf: thin an open cover to a countable family with dense union via the π-base, leaving a relatively nowhere dense set, also nowhere dense in the whole space. Regularity now gives normality of each open subspace, hence complete normality. A countable k-network would give a countable network by testing singletons.

Taking closures would still give a network by regularity. Outside the countably many points on their boundaries its members would yield a countable local base by taking interiors. This is impossible in a crowded T₁ nodec space: an injective convergent sequence excluding its limit is discrete, hence nowhere dense, but not closed.

For the other direction work with 2^{ω₁} greater than the continuum and bounding number b&gt;ω₁. These hold relatively consistently: start with GCH, force with countable partial binary functions on ω₃ × ω₁, then do a finite support iteration of Hechler forcing of length ω₂. The first forcing adds ω₃ subsets of ω₁, is countably closed and ω₂-cc by the Δ-system lemma under CH with agreement on a common countable root, and preserves CH and cardinals.

The iteration is ccc by the finite support iteration theorem. It has a dense presentation of size at most ω₂ since names for reals may use countable antichains and (ω₂)^ω=ω₂ in the intermediate model by CH. Each family of ω₁ functions is supported below a bounded stage and is dominated by a later Hechler real. Thus the continuum is ω₂ and the stated inequalities hold.

In any proposed example the homeomorphism orbits are open by strong local homogeneity, hence clopen, and countably many by separability. In a non-T₁ orbit every singleton is nonclosed by homogeneity, hence its closure has nonempty interior by nodec. Such interior contains the original point since every open meeting a singleton closure contains that point.

Use a basic open U inside the interior about that point on which supported homeomorphisms act transitively. Then U lies in the closure of each of its points, making it an open indistinguishability class. Such an orbit has only countably many classes, giving a countable base and k-network.

A T₁ orbit is normal Hausdorff and separable. Any nowhere dense subset is closed discrete since all its subsets are closed. It is countable by normal separation extending all binary functions on it to continuous real functions, of which there are at most continuum many by separability. If there are isolated points the orbit is discrete and countable.

Otherwise let D be countable dense. Choose countably many continuous functions to the unit interval separating all pairs in D. The resulting map f to a metric countable cube has closed fibres with empty interior since every nonempty open contains at least two points of D. Thus every fibre is countable.

Moreover any closed subset of the cube missing f(D) has nowhere dense preimage, hence countable preimage. If the image were uncountable, take ω₁ points outside f(D). Enumerate f(D) as d_n. At each chosen point y record integers m_y(n)≥1 with 1/m_y(n) ≤ dist(y,d_n). Since b&gt;ω₁ all these functions are eventually bounded by one positive integer function.

Its countably many finite modifications dominate them pointwise between them. For each such modification m the closed set of points at distance at least 1/m(n) from d_n for every n misses f(D). Their countable union covers the chosen ω₁ points, impossible. Thus the orbit is countable. A countable crowded nodec Hausdorff space has only finite compact subsets since an infinite countable compact Hausdorff space is metrizable (countably many functions separating pairs give an embedding) and has an injective convergent sequence.

Singletons now form a countable k-network. Compact sets meet finitely many orbits, so the countable union of the orbit k-networks is a k-network, a contradiction.

### D036

**Proposed independence.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Nodec](../../../content/properties/nodec.md) · [Normal](../../../content/properties/normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [σ-space](../../../content/properties/sigma-space.md)

Under CH choose a dense uncountable Luzin subset L of Cantor space, meeting each closed nowhere dense set countably. Enumerate such closed sets in length ω₁ and choose distinct points outside all sets enumerated so far using Baire, adding a countable dense subset. For any dense L in Cantor space C use the following refinement.

For each x in L take a remote point p_x in β(C minus {x}) outside C minus {x}. Here I use the van Douwen remote point theorem for nonpseudocompact spaces of countable π-weight, applicable since the punctured Cantor set is a countable topological sum of nonempty clopen compact pieces. Remoteness means avoiding the Stone–Čech closure of every nowhere dense subset of the punctured space.

The extension of the inclusion maps p_x to x, since other points have compact neighbourhoods in the punctured space. Use basic neighbourhoods at x consisting of x and the trace on L of any open neighbourhood of p_x in this compactification. Away from x the trace is relatively ordinary open, and the extension to C shows that the ordinary topology is included.

This gives a Hausdorff regular topology: shrink the compactification neighbourhood to one with closure inside it. Its trace has ordinary closure in C contained in the original trace on the punctured space together with x, as the compactification induces the ordinary punctured topology. Each nonempty refined open contains a nonempty ordinary open trace by density, so the ordinary countable base traces give a π-base and there are no isolated points.

Any refined nowhere dense A is nowhere dense in C since ordinary density in a nonempty open would give refined density there. At x outside A, remoteness gives a basic neighbourhood missing A. Hence this space is nodec. Each nowhere dense subset is now countable. Every open cover has a countable subfamily with dense union by the π-base, leaving countably many points, so this regular space is Lindelöf and normal.

It has no countable local base at any point since otherwise crowdedness and T₁ give an injective convergent sequence. Its range excluding the limit is nowhere dense (a discrete subset of a crowded T₁ space is nowhere dense) but not closed. A σ-locally finite network could be replaced by its closures using regularity, retaining local finiteness.

The union of the boundaries in each locally finite layer is closed nowhere dense, hence countable. Outside their countable total union, interiors of network members containing a point would give a countable local base by local finiteness. This proves failure of the σ-space property.

For the opposite direction work with 2^{ω₁} greater than the continuum and every set of ω₁ points in a perfect Polish space meagre. In a candidate X any nowhere dense subset is closed discrete since every subset of it is closed. It is countable by the normal separable cardinal bound: every binary function on a closed discrete subset extends to a real continuous function by normality, and there are at most continuum many continuous functions by the countable π-base giving separability.

The isolated points are countable, and the boundary of their union is countable too. Since countable regular Hausdorff spaces have a countable network, the open complement W of the closure of the isolated points must be uncountable and is crowded. Map W into a countable cube by continuous functions, one for each nonempty π-basic set, positive somewhere and vanishing off that set, using complete regularity.

For every nonempty open O of W its image contains a nonempty relatively open subset of the image Y by using a positive coordinate supported inside O. Thus preimages of nowhere dense sets of Y are nowhere dense, also in X, and are countable. Y has no isolated points, since any putative open fibre contains two disjoint open sets and the chosen coordinates distinguish points from them.

Its fibres are therefore countable and Y is uncountable. Its closure in the cube is perfect Polish. Each nowhere dense subset of that closure meets Y only countably by density and the preimage property. This contradicts meagreness of any ω₁-sized subset of Y.

For relative consistency of the latter assumptions, start with GCH, add ω₃ subsets of ω₁ by countable partial binary functions on ω₃ × ω₁, then add ω₂ independent random reals. The first forcing is countably closed and ω₂-cc by the countable Δ-system lemma under CH and thinning to equal root values. It preserves cardinals and CH.

The random algebra is ccc and has size ω₂ since (ω₂)^ω=ω₂ under CH and measurable sets modulo null have countable-coordinate Borel representatives. Thus the final continuum is ω₂ and 2^{ω₁} is at least ω₃. A perfect Polish space code and ω₁ named points use at most ω₁ random coordinates by ccc and countable supports of representatives.

Over that intermediate extension a fresh coordinate supplies a random real. List the nonempty basic opens with infinite repetitions. In the nth one randomly choose uniformly among 2^n fixed disjoint nonempty subopens there, using independent bits. Every tail union is dense open, and each old point belongs to only finitely many choices with probability one by summability. Random forcing therefore makes the old points meagre, witnessed by the complement of this dense Gδ. The witness for the named points persists in the full extension. This supplies the opposite model.

Related arguments include [D092](game.md#d092).

### D058

**Proposed independence.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Nodec](../../../content/properties/nodec.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md)

Under CH enumerate the closed nowhere dense subsets of Baire space and the functions in Baire space in type ω₁. At stage α choose two points avoiding the closed sets through α and with coordinatewise maximum at least the α-th function. In the closed product subspace of pairs satisfying these bounds, each coordinate projection is open and onto, so such a pair exists by Baire category.

Their union L over the stages, augmented by a countable dense set, meets each closed nowhere dense set countably. We refine its topology using clopens to make all those traces discrete, preserving the ordinary rational cylinders as a π-base. At stage α write F for the α-th closed nowhere dense set. Process all x in L intersect F.

Each x has countably many current basic neighbourhoods B, since only countably many clopens were added earlier. Maintain the invariant that x is in the ordinary ambient closure of an open set whose trace on L is in B, for every x in every current basic neighbourhood B. For the countably many requests (x,B), repeated infinitely, choose successively pairwise disjoint ordinary clopen cylinders outside F and inside such an open set, at distance less than 1/n from x throughout at step n≥1.

This is possible by avoiding the finite earlier closed union missing x. For each x declare clopen the union of x with the traces of all cylinders chosen for x. The ambient union of those cylinders has no new boundary point except possibly x, and every y≠x outside it has an ordinary neighbourhood avoiding it.

Thus finite intersections of new conditions preserve the invariant, including at x by the repeated requests. Limits preserve it too. Every ordinary nowhere dense trace is now closed discrete. Every new nonempty open contains an ordinary nonempty open by the invariant, so any refined nowhere dense set has ordinary nowhere dense closure and is closed.

In any open cover refined by clopens the ordinary interiors cover a dense ordinary open set. Countably many suffice there, leaving countably many points. Disjointizing the resulting countable clopen subcover gives strong paracompactness. For each n the cover by strict bounds on the n-th coordinate is an ω-cover by proper opens.

Finite choices fail on the pair dominating the function of chosen bounds. Conversely assume the bounding number is greater than ω₁, consistent by MA plus failure of CH. Countable π-weight gives separability, so star-finite open refinements are countable by testing a countable dense set. Hence the space is Lindelöf and every nowhere dense subset is countable by nodec and closed discreteness.

Discard points whose singleton closures have interior, since each such x has some π-base member contained in its closure, and covering one representative of that member covers x. If there were ω₁ remaining points, enumerate a countable π-base with infinite repetitions B_n. In each B_n choose a sequence C_{n,k} of nonempty opens eventually missing every remaining point.

This is possible using pairwise disjoint opens if available, and otherwise some nonempty open subspace of B_n is hyperconnected (else split recursively). There use the successive finite intersections of an internal countable π-base, which eventually miss any point with nowhere dense singleton closure.

For each of the ω₁ points take the function of eventual exclusion thresholds over n. A common eventual upper bound g gives that each point misses some tail union of C_{n,g(n)}. Each tail union is dense open, contradicting countability of nowhere dense sets. Thus countably many representatives and remaining points suffice. Covering all their finite subsets in succession witnesses ω-Menger, as every open containing a representative contains all points it represents.

### E001

**Proposed independence.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Nodec](../../../content/properties/nodec.md) · [Normal](../../../content/properties/normal.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Assume CH. In the Cantor Boolean group K construct a dense subgroup H of size ω₁ meeting each meagre set in at most countably many points. Start with a countable dense subgroup, enumerate the meagre Fσ sets in ω₁ steps, and at each step adjoin an element outside the old countable group and all translates by old elements of the meagre sets so far listed, possible by Baire.

All new elements then avoid these sets. Let B be the complete Boolean algebra of regular opens of K and choose an ultrafilter p on B containing all clopen neighbourhoods of 0 with this further property. For each nowhere dense C missing 0 it contains some U with closure disjoint from C. Indeed list all closed nowhere dense sets minus 0 in ω₁ steps.

At a step there are only countably many previous requirements. Enumerate them, including the initial clopen base. Inside the intersection of the first n, and within distance 1/(n+1) of 0, take a nonempty clopen piece disjoint from the current closed nowhere dense set. This is possible by the finite intersection property with the initial base.

The regular open join of the pieces meets every earlier finite intersection and its closure adds at most 0 to their union. Adjoin this join and finally extend to an ultrafilter. Take X={h+p:h∈H} in the Stone space of B, with translation acting on regular opens. The label h is recovered continuously from the clopen traces on K.

A nonempty basic clopen [U] includes all labels in H∩U and only labels in closure U. Thus X is dense in the Stone space, and preimages of the countable clopen base of K give a π-base. It is crowded, homogeneous by translations, zero-dimensional Hausdorff and extremally disconnected, since the Stone space of a complete Boolean algebra is extremally disconnected and dense subspaces inherit this property (disjoint relative opens lift to disjoint opens).

If A⊂X is nowhere dense, its labels are nowhere dense in K. Otherwise on some open part of K the labels are dense, and every nonempty relative basic open over that part meets A, a contradiction. Thus A is countable and it is closed, since at each external h+p the ultrafilter property after translation gives a basic neighbourhood missing A.

Every open subspace is Lindelöf. From a cover choose countably many sets dense in their union using the π-base, then the uncovered remainder is nowhere dense in X and countable. Regularity now gives hereditary normality. No injective sequence converges in a Hausdorff regular extremally disconnected space, since one can recursively take a subsequence in disjoint open annuli about the limit, whose even and odd unions would have intersecting closures.

Hence any subspace with countable network is countable, by using its network as a subbase of a finer second countable topology, which must be discrete since it still admits no injective convergent sequences. In particular X is not cosmic. Every open set containing a fixed countable dense subset leaves only countably many points uncovered.

Selecting from alternate covers to cover that dense subset, then using the others for the remainder, proves Rothberger, hence Menger. By Aurichi’s Menger implies D theorem X is a D-space. In the opposite direction it is consistent that 2^ω₁&gt;c and the bounding number b&gt;ω₁. For instance start from GCH, add ω₃ subsets to ω₁ with countable conditions (countably closed and ω₂-cc by CH), then use the finite support ccc iteration of Hechler forcing of length ω₂.

The latter has a dense presentation of size ω₂ using nice real names since (ω₂)^ω=ω₂ before it, so c=ω₂, the added subsets of ω₁ remain distinct, and every ω₁-family of reals occurs at a bounded stage and is eventually dominated later. In this model every separable normal T1 nodec space S is countable.

Each closed discrete set is countable by Jones’s argument: all its subsets can be separated from their complements there by continuous real functions, of which separability allows only c. Every nowhere dense set is thus countable, since all its subsets are closed. The isolated points are countable. If S is uncountable and their union is dense then its complement is nowhere dense, a contradiction.

Otherwise work in the nonempty crowded open part W outside their closure. Nowhere dense subsets of W remain nowhere dense in S. With a countable dense set D={d_i} of distinct points in W, every singleton in W is Gδ. Indeed at x we can intersect countably many closed neighbourhoods excluding D minus x by regularity.

This intersection is nowhere dense since D minus x is dense, hence countable. Intersect the interiors and remove all remaining unwanted points. Take decreasing open neighbourhoods U_{i,n} intersecting to {d_i}. If W were uncountable take E⊂W minus D of size ω₁. For each e∈E record as a function of i the first n excluding e.

A common eventual bound g exists, so E is covered by countably many sets each missing all U_{i,g(i)} for i beyond a fixed stage. These sets are nowhere dense in W since each tail of D is dense, a contradiction. The same argument applies to any crowded open part. If W is countable, S is countable since the remaining boundary of the isolated points is nowhere dense. The D property on a nonempty space gives a nonempty closed discrete set, hence a closed singleton. Homogeneity gives T1, and a countable π-base gives separability. Countable normal T1 spaces are cosmic, and the empty space is cosmic too.

Related arguments include [E041](assumptions.md#e041), [E076](assumptions.md#e076).

### E041

**Proposed independence.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Nodec](../../../content/properties/nodec.md) · [Normal](../../../content/properties/normal.md) · [Pytkeev property](../../../content/properties/pytkeev.md)

**Excluded**  [σ-space](../../../content/properties/sigma-space.md)

Assume CH. In the Cantor Boolean group K construct a dense subgroup H of size ω₁ meeting each meagre set in at most countably many points. Start with a countable dense subgroup, enumerate the meagre Fσ sets in ω₁ steps, and at each step adjoin an element outside the old countable group and all translates by old elements of the meagre sets so far listed, possible by Baire.

All new elements then avoid these sets. Let B be the complete Boolean algebra of regular opens of K and choose an ultrafilter p on B containing all clopen neighbourhoods of 0 with this further property. For each nowhere dense C missing 0 it contains some U with closure disjoint from C. Indeed list all closed nowhere dense sets minus 0 in ω₁ steps.

At a step there are only countably many previous requirements. Enumerate them, including the initial clopen base. Inside the intersection of the first n, and within distance 1/(n+1) of 0, take a nonempty clopen piece disjoint from the current closed nowhere dense set. This is possible by the finite intersection property with the initial base.

The regular open join of the pieces meets every earlier finite intersection and its closure adds at most 0 to their union. Adjoin this join and finally extend to an ultrafilter. Take X={h+p:h∈H} in the Stone space of B, with translation acting on regular opens. The label h is recovered continuously from the clopen traces on K.

A nonempty basic clopen [U] includes all labels in H∩U and only labels in closure U. Thus X is dense in the Stone space, and preimages of the countable clopen base of K give a π-base. It is crowded, homogeneous by translations, zero-dimensional Hausdorff and extremally disconnected, since the Stone space of a complete Boolean algebra is extremally disconnected and dense subspaces inherit this property (disjoint relative opens lift to disjoint opens).

If A⊂X is nowhere dense, its labels are nowhere dense in K. Otherwise on some open part of K the labels are dense, and every nonempty relative basic open over that part meets A, a contradiction. Thus A is countable and it is closed, since at each external h+p the ultrafilter property after translation gives a basic neighbourhood missing A.

Every open subspace is Lindelöf. From a cover choose countably many sets dense in their union using the π-base, then the uncovered remainder is nowhere dense in X and countable. Regularity now gives hereditary normality. No injective sequence converges in a Hausdorff regular extremally disconnected space, since one can recursively take a subsequence in disjoint open annuli about the limit, whose even and odd unions would have intersecting closures.

Hence any subspace with countable network is countable, by using its network as a subbase of a finer second countable topology, which must be discrete since it still admits no injective convergent sequences. A σ-locally finite network would be countable since in a Lindelöf space any locally finite family of nonempty sets is countable.

This is impossible here. For the Pytkeev property, given x in closure A outside A, the interior of closure A is clopen by extremal disconnectedness. The part of A outside it is nowhere dense and closed, so x lies in that interior. The traces of A on π-base elements inside that interior are infinite by density and crowdedness, and some such trace is contained in each neighbourhood of x.

Separability gives ccc. In the opposite direction it is consistent that 2^ω₁&gt;c and the bounding number b&gt;ω₁. For instance start from GCH, add ω₃ subsets to ω₁ with countable conditions (countably closed and ω₂-cc by CH), then use the finite support ccc iteration of Hechler forcing of length ω₂. The latter has a dense presentation of size ω₂ using nice real names since (ω₂)^ω=ω₂ before it, so c=ω₂, the added subsets of ω₁ remain distinct, and every ω₁-family of reals occurs at a bounded stage and is eventually dominated later.

In this model every separable normal T1 nodec space S is countable. Each closed discrete set is countable by Jones’s argument: all its subsets can be separated from their complements there by continuous real functions, of which separability allows only c. Every nowhere dense set is thus countable, since all its subsets are closed.

The isolated points are countable. If S is uncountable and their union is dense then its complement is nowhere dense, a contradiction. Otherwise work in the nonempty crowded open part W outside their closure. Nowhere dense subsets of W remain nowhere dense in S. With a countable dense set D={d_i} of distinct points in W, every singleton in W is Gδ.

Indeed at x we can intersect countably many closed neighbourhoods excluding D minus x by regularity. This intersection is nowhere dense since D minus x is dense, hence countable. Intersect the interiors and remove all remaining unwanted points. Take decreasing open neighbourhoods U_{i,n} intersecting to {d_i}.

If W were uncountable take E⊂W minus D of size ω₁. For each e∈E record as a function of i the first n excluding e. A common eventual bound g exists, so E is covered by countably many sets each missing all U_{i,g(i)} for i beyond a fixed stage. These sets are nowhere dense in W since each tail of D is dense, a contradiction.

The same argument applies to any crowded open part. If W is countable, S is countable since the remaining boundary of the isolated points is nowhere dense. Pytkeev implies T1 by applying it to singletons. It also gives countable tightness by taking countably many infinite subfamilies of the witnesses, one per witness, and their union.

Every nonempty open set contains a separable open piece. If it has no isolated point, take a point in it and a countable set of other points there accumulating at it. This set is not closed, hence is somewhere dense by nodec, giving the desired open piece. A maximal disjoint family of such open pieces is countable by ccc, with dense union, proving separability. A countable normal T1 space has a σ-locally finite network of singletons.

Related arguments include [E001](assumptions.md#e001), [E076](assumptions.md#e076).

### E060

**Proposed independence.**

**Required**  [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Nodec](../../../content/properties/nodec.md) · [ω-Menger](../../../content/properties/omega-menger.md)

**Excluded**  [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

Under CH choose a dense family D={t_α:α&lt;ω₁} in the circle T with every meagre set in each T^k avoided by all tuples of distinct members of some tail. Use a continuous chain of countable elementary submodels covering all real codes, with t_α Cohen generic over the α-th model and present from the next stage, choosing the first countably many to hit a base.

Finite increasing tuples from a tail are mutually Cohen over the model at its start, by successive genericity (the finite tuple added earlier belongs to each later model), and permutations preserve genericity. The subgroup H they generate is Luzin. For a meagre Borel set coded at stage α, any linear combination involving a nonzero coefficient on a generator of maximal index β≥α avoids it, since translation by the earlier sum and nonzero integer multiplication pull it back to a meagre set coded at β.

Every power D^k for finite k is Menger by induction. Use alternate covers to cover a countable dense subset. The remainder lies in a closed nowhere dense set of T^k, so lies in countably many copies of D^(k−1) by coordinate coincidences or early fixed coordinates. Use the other covers on those copies, splitting the indices into infinite sets.

Thus H^k is Menger too, as a countable union of continuous images of finite powers of D via integer matrices. Split each circle point in two consecutive points, with the circular order topology (cut between the two copies of zero to obtain the compact double arrow interval). Take both copies over H, and refine the topology by deleting arbitrary countable sets from basic opens.

This X stays functionally Hausdorff. Translations by H and reflection lift, reflection swapping the two sides, giving homogeneity. Every uncountable subset has uncountably many labels, whose condensation points contain an interval. Indeed they form a closed set containing all but countably many labels, hence not nowhere dense by Luzin.

Every ordinary subinterval there meets those labels uncountably, so even in the refinement the original subset is somewhere dense. Countable sets are closed, proving nodec. All finite powers before refinement are Menger by the perfect map to H^k: given an open cover, finitely many members cover each compact fibre and their union covers the full preimage of a neighbourhood by closedness of the projection, so apply Menger downstairs.

After refinement argue by induction on k. From each cover take refining boxes formed by deleting countably many points in each factor from ordinary open intervals. On alternate turns apply the previous Menger conclusion to the ordinary boxes with deletions restored. Select the corresponding original members.

What remains lies in countably many coordinate slices with one fixed coordinate, Menger by induction, and is covered by using the remaining turns to cover those entire slices. This implies ω-Menger by allocating infinitely many turns to each k and applying Menger to the covers by kth powers of ω-cover members.

Finally any continuous real function distinguishes only countably many pairs of twins. For each positive integer n cover X by countably many basic intervals with countable deletions on which the oscillation is below 1/n, by Lindelöfness. Only countably many twins can be separated by membership in these intervals, by the endpoints and deletions.

Thus countably many continuous real functions cannot distinguish all points, excluding a separable metrizable compression. Conversely assume MA at ω₁ and ¬CH. The space would be Lindelöf since ω-Menger implies Lindelöf (use the ω-cover of finite unions for a cover without finite subcover). It must be uncountable since countably many separating continuous functions suffice on a countable space.

By homogeneity all nonempty opens are uncountable, else Lindelöfness gives countability. Every nowhere dense subset is closed discrete by nodec and hence countable. Thus ccc holds since a transversal of disjoint nonempty opens is discrete and nowhere dense in a crowded T1 space. Every countable collection of continuous real functions has countable joint image.

Otherwise choose E of size ω₁ on which the joint map is injective. Its image in a separable metric space is a Q-set by MA at ω₁. Partition this image into ω₁ uncountable pieces, each containing an uncountable relatively closed subset since the pieces are relatively Fσ. Pull those subsets back to E. Their closures in X have nonempty interiors by nodec and Lindelöfness, pairwise disjoint since the original subsets are relatively closed and disjoint in E.

This contradicts ccc. There is no separable nonempty open set. Otherwise countably many functions separating a countable dense set in it have countable joint image, so some closed fibre has interior there (nowhere dense subsets of an open set are nowhere dense in X and countable). This contradicts separation on the dense set.

Thus every countable set is nowhere dense and closed. Now take ω₁ continuous functions separating a fixed ω₁-set E pairwise. At each countable ordinal α consider the initial α-value strings attained uncountably often on E, ordered by extension. These form a tree with nonempty countable levels. Each node gives the nonempty open interior of the closure of its E-fibre.

Incompatible nodes have disjoint opens by continuity, so the tree is ccc. It has no cofinal branch: along such a branch, splittings to incomparable extensions occur only boundedly often, since otherwise uncountably many side nodes form an antichain. Above the last possible splitting stage, choose a node on the branch with open interior O as above.

At every later level all but countably many members of that node’s E-fibre follow the branch, by countability of the entire joint image. They are dense in O since the fibre is dense there and countable sets are closed with empty interior. Consequently each function is constant on O, contradicting separation of the uncountably many E points there. This gives a Suslin tree, impossible under MA at ω₁. Both set-theoretic assumptions are relatively consistent by the usual constructible universe and forcing results.

### E076

**Proposed independence.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Nodec](../../../content/properties/nodec.md) · [Separable](../../../content/properties/separable.md)

**Excluded**  [Locally has a countable network](../../../content/properties/locally-countable-network.md)

Assume CH. In the Cantor Boolean group K construct a dense subgroup H of size ω₁ meeting each meagre set in at most countably many points. Start with a countable dense subgroup, enumerate the meagre Fσ sets in ω₁ steps, and at each step adjoin an element outside the old countable group and all translates by old elements of the meagre sets so far listed, possible by Baire.

All new elements then avoid these sets. Let B be the complete Boolean algebra of regular opens of K and choose an ultrafilter p on B containing all clopen neighbourhoods of 0 with this further property. For each nowhere dense C missing 0 it contains some U with closure disjoint from C. Indeed list all closed nowhere dense sets minus 0 in ω₁ steps.

At a step there are only countably many previous requirements. Enumerate them, including the initial clopen base. Inside the intersection of the first n, and within distance 1/(n+1) of 0, take a nonempty clopen piece disjoint from the current closed nowhere dense set. This is possible by the finite intersection property with the initial base.

The regular open join of the pieces meets every earlier finite intersection and its closure adds at most 0 to their union. Adjoin this join and finally extend to an ultrafilter. Take X={h+p:h∈H} in the Stone space of B, with translation acting on regular opens. The label h is recovered continuously from the clopen traces on K.

A nonempty basic clopen [U] includes all labels in H∩U and only labels in closure U. Thus X is dense in the Stone space, and preimages of the countable clopen base of K give a π-base. It is crowded, homogeneous by translations, zero-dimensional Hausdorff and extremally disconnected, since the Stone space of a complete Boolean algebra is extremally disconnected and dense subspaces inherit this property (disjoint relative opens lift to disjoint opens).

If A⊂X is nowhere dense, its labels are nowhere dense in K. Otherwise on some open part of K the labels are dense, and every nonempty relative basic open over that part meets A, a contradiction. Thus A is countable and it is closed, since at each external h+p the ultrafilter property after translation gives a basic neighbourhood missing A.

Every open subspace is Lindelöf. From a cover choose countably many sets dense in their union using the π-base, then the uncovered remainder is nowhere dense in X and countable. Regularity now gives hereditary normality. No injective sequence converges in a Hausdorff regular extremally disconnected space, since one can recursively take a subsequence in disjoint open annuli about the limit, whose even and odd unions would have intersecting closures.

Hence any subspace with countable network is countable, by using its network as a subbase of a finer second countable topology, which must be discrete since it still admits no injective convergent sequences. If every point locally had a countable network, each would have a countable open neighbourhood by the preceding argument.

Lindelöfness would then make X countable. In the opposite direction it is consistent that 2^ω₁&gt;c and the bounding number b&gt;ω₁. For instance start from GCH, add ω₃ subsets to ω₁ with countable conditions (countably closed and ω₂-cc by CH), then use the finite support ccc iteration of Hechler forcing of length ω₂.

The latter has a dense presentation of size ω₂ using nice real names since (ω₂)^ω=ω₂ before it, so c=ω₂, the added subsets of ω₁ remain distinct, and every ω₁-family of reals occurs at a bounded stage and is eventually dominated later. In this model every separable normal T1 nodec space S is countable.

Each closed discrete set is countable by Jones’s argument: all its subsets can be separated from their complements there by continuous real functions, of which separability allows only c. Every nowhere dense set is thus countable, since all its subsets are closed. The isolated points are countable. If S is uncountable and their union is dense then its complement is nowhere dense, a contradiction.

Otherwise work in the nonempty crowded open part W outside their closure. Nowhere dense subsets of W remain nowhere dense in S. With a countable dense set D={d_i} of distinct points in W, every singleton in W is Gδ. Indeed at x we can intersect countably many closed neighbourhoods excluding D minus x by regularity.

This intersection is nowhere dense since D minus x is dense, hence countable. Intersect the interiors and remove all remaining unwanted points. Take decreasing open neighbourhoods U_{i,n} intersecting to {d_i}. If W were uncountable take E⊂W minus D of size ω₁. For each e∈E record as a function of i the first n excluding e.

A common eventual bound g exists, so E is covered by countably many sets each missing all U_{i,g(i)} for i beyond a fixed stage. These sets are nowhere dense in W since each tail of D is dense, a contradiction. The same argument applies to any crowded open part. If W is countable, S is countable since the remaining boundary of the isolated points is nowhere dense. All hypotheses of the countability argument hold directly, and a countable space has a countable network everywhere.

Related arguments include [E001](assumptions.md#e001), [E041](assumptions.md#e041).

### E082

**Proposed independence.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Bihomogeneous](../../../content/properties/bihomogeneous.md)

On the negative side use the standard consistency theorem for the nonexistence of S-spaces (in particular Todorcevic's theorem under PFA, relative to a supercompact cardinal). A regular Hausdorff space of countable spread must then be hereditarily Lindelöf. Otherwise from an open cover of a subspace with no countable subcover one obtains a right-separated sequence of length omega-one by picking each point outside all earlier chosen cover members.

This subspace is non-Lindelöf by the resulting initial-segment cover and hereditarily separable, since a nonseparable subspace would give a left-separated sequence of length omega-one and thinning its original indices to be increasing would yield an uncountable discrete set. That is an S-space. Consequently countable compactness gives compactness, then anticompactness gives finiteness, and a finite Hausdorff space is bihomogeneous.

For the other side work under diamond on omega-one, hence CH, available in the constructible universe. Here are details of the compact-space construction used. Build an inverse system K_alpha of compact metrizable zero-dimensional spaces with no isolated points by starting with Cantor space and adding one binary coordinate at each successor.

Use surjective projections and full inverse limits at limits. At each countable stage alpha let diamond guess a countable set D_alpha in K_alpha. The guesses can be arranged to capture the projections of the first alpha terms of any omega-one sequence in the final limit stationarily often, and likewise the projections of a countable sequence.

Indeed code the binary coordinate matrix of the sequence by a subset of omega-one using fixed pairings, using the first countably many coordinates for the starting Cantor factor. On a club of countable limits the codes restricted below alpha give exactly the square below alpha, or the countable-by-alpha rectangle, with a tag to distinguish the two formats.

Ignore invalid guesses. Maintain the following condition at all stages beta at least alpha. Every neighbourhood of a point over an accumulation point of D_alpha contains the entire projection fibres at beta of infinitely many members of D_alpha. It is automatic at alpha and persists at limits by cylinder neighbourhoods.

At a successor choose a point p of K_beta to split in two. Partition its punctured space into two relatively clopen sets accumulating at p. For every earlier guess including beta for which p lies over an accumulation point, arrange that both sides contain entire fibres of infinitely many of those guessed points arbitrarily near p.

There are only countably many requirements. Use successive shrinking clopen neighbourhoods of p, scheduling each requirement infinitely often for each colour. Inside the current neighbourhood choose an entire such fibre missing p by the maintained condition, then shrink past this compact fibre, and colour the intervening annulus accordingly.

Include both colours infinitely often with nonempty annuli even if there are no requirements, and make diameters tend to zero. Take the graph of the colours with both points over p added. It is compact with no isolated points and preserves the condition at the two new points by construction, and elsewhere by restricting to the appropriate clopen side locally.

By bookkeeping ensure every point of every countable stage eventually has a lift split. Enumerate each stage's points in length omega-one by CH, and assign each pair of stage and index a distinct later splitting time by recursion of length omega-one. The final compact limit K is hereditarily separable.

Otherwise take a left-separated sequence of length omega-one. On a club of countable limit stages alpha every late term projects to an accumulation point of the projections of the earlier terms. Indeed close alpha under bounds for coordinates distinguishing pairs of earlier terms and under choices of the first countably many terms, or all if finite, in each finite-coordinate cylinder below alpha.

Each cylinder containing a late term then contains infinitely many earlier terms with distinct projections. At a correct diamond guess there, the preserved fibre condition puts every late term in the closure of the earlier terms, a contradiction. Also every infinite closed subset of K has cardinal at least 2 to the omega-one.

Guess a countably infinite sequence of its distinct points at a stage where their projections are distinct. A cluster point in that stage has its entire final fibre in the closed set by the condition. Each such fibre contains a binary tree of choices of height omega-one. Above any current point go to a later split of a lift and choose either successor, taking coherent inverse limits at countable limits.

Distinct full branches give distinct points. Finally start with countably many distinct points of K and for omega-one steps adjoin a cluster point of each infinite countable subset so far. The union has size at most continuum, is countably compact by boundedness of countable sets of stages, and has no infinite compact subspace by the size bound on closed sets and CH. It inherits countable spread and complete regularity. Add one isolated point as a disjoint summand. All these properties persist and the infinite countably compact part has a nonisolated point, ruling out bihomogeneity.

### E119

**Proposed independence.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Cardinality less than $\mathfrak{c}$](../../../content/properties/cardinality-less-than-c.md)

Under ¬CH no example exists. Turning a countable network on a neighbourhood into a subbase for a finer topology gives a second countable sequentially discrete space, hence a discrete countable space (a nested countable base at a nonisolated point gives a sequence). Thus there are countable open neighbourhoods, and weak Lindelöfness yields a countable dense set by taking countably many of them.

Sequential discreteness implies T1. On a subset of size c&gt;ω₁ assign to each point the trace of its chosen neighbourhood minus itself. By Hajnal’s free set theorem for countable set mappings there is a free subset D of size c, so D is discrete. In the open union of the chosen neighbourhoods of its members, D is also closed by T1.

This open space is separable and normal by complete normality. Each subset of D can be separated from the rest by a real-valued continuous function, giving at least 2^c functions when only c are possible by separability. For the other direction assume diamond on ω₁, in particular CH. We construct on ω₁ a zero-dimensional Hausdorff topology with countable open initial segments at limit ordinals.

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

If B is uncountable then the closure of A must be countable, since otherwise it would contain a tail and meet B. It therefore lies in a countable clopen, inside which one separates A and the trace of B, assigning the clopen complement to B. The opposite case is symmetric. This proves complete normality. Countable open neighbourhoods have countable networks, separability gives weak Lindelöfness, and the size is ω₁=c. Diamond and ¬CH are each relatively consistent by the constructible universe and forcing respectively.

Related arguments include [E101](game.md#e101).

### F104

**Proposed independence.**

**Required**  [Čech complete](../../../content/properties/cech-complete.md) · [All compact subsets are countable](../../../content/properties/compact-sets-countable.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Alster](../../../content/properties/alster.md)

Under diamond use the classical Ostaszewski space, an uncountable locally countable, locally compact Hausdorff, perfectly normal, countably compact space. It is Čech complete by local compactness, has countable extent by countable compactness and T₁, and has only countable compact subsets by the countable open neighborhoods.

The cover by such neighborhoods is a Gδ family covering compact sets finitely with no countable subcover. Conversely work in a model with no S-spaces, as given by the standard consistency theorem for the nonexistence of S-spaces (also a consequence of PFA). Perfect normality and countable extent give countable spread, since a discrete subset is closed in some open set and the latter is Fσ.

A regular space of countable spread in this model must be hereditarily Lindelöf. Otherwise a cover of a subspace with no countable subcover gives an ω₁-long right-separated sequence. Its range is hereditarily separable: a nonseparable subspace would give a left-separated ω₁-sequence, which can be thinned to increasing indices in the first order and thus an uncountable discrete set.

This would give an S-space. Next a Čech complete space with only countable compact sets is scattered. Otherwise take a nonempty closed subspace without isolated points and write the space as the intersection of countably many opens in a compactification. In the compact closure of the subspace, recursively split each open node into two relatively open children with disjoint closures inside the node and inside the next prescribed open, each meeting the subspace.

The intersection of the finite unions of closures at successive levels is compact, lies in the space, and has at least one point per binary branch, a contradiction. An uncountable scattered space has an ω₁-long right-separated sequence by repeatedly removing an isolated point, impossible under hereditary Lindelöfness. The resulting countable space is Alster by choosing one member per point.

### O056

**Proposed independence.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

**Status.** The two consistency arguments here have no corresponding checked proof term. The positive assessment below records an informal reading only.

**Earlier argument**

The negative consistency direction uses PFA (consistent relative to a supercompact cardinal). By Balogh's Moore–Mrówka theorem every countably tight compact Hausdorff space is sequential there. Countable tightness and absence of injective convergent sequences pass to subspaces, so all compact subspaces in the question are discrete and finite.

For a K-analytic representation, every index f has a neighbourhood over which the union of the compact values is finite. Otherwise take g_n→f with distinct points in K_{g_n}. The union of these compact values and K_f is compact, since any open cover covers K_f by finitely many members whose union contains every sufficiently late K_{g_n}.

This contradicts finiteness. The Lindelöf index space therefore gives a countable X. A finite Hausdorff space cannot have a cut point. For positive consistency use diamond on ω₁, available in L. Here is an inverse limit construction to make the needed connected example explicit. Begin with X₀=[0,1]. At each countable stage α build a compact connected nonsingleton metric X_α in the cube with coordinates the initial interval and all stages below α.

At limits take inverse limits, with surjective coordinate projections. Diamond guesses at stage α a sequence of length α of points in X_α, with unusable guesses ignored. This guesses the projected initial segment of every ω₁-sequence of points of the final cube stationarily often: encode all rational cuts of all its coordinates as a subset of ω₁ using a fixed coding of triples of ordinals and integers, and intersect the guessing set with the club of countable limit ordinals closed under coding and decoding.

Let S_α be the range of the guessed sequence. If its first ω entries form an injective convergent sequence, use their range instead when the remaining entries repeat only these first entries and take the limit as the splitting point p_α. In all other cases use the full range and any splitting point. Invalid guesses use an empty range and arbitrary point.

Maintain for every δ≤β and every x in X_β projecting to an accumulation point of S_δ that every neighbourhood of x contains the entire β-stage fibres over infinitely many distinct s in S_δ. This holds at δ itself and passes to limits by basic neighbourhoods. At β split p=p_β by taking the graph of a continuous function X_β minus {p} → [0,1] together with the vertical interval over p.

For each of the countably many δ≤β for which p projects to an accumulation point of S_δ, and each rational height in [0,1], prescribe that height on a sequence of whole δ-fibres approaching p. Interleave all requests, repeating each infinitely often, each time choosing by the maintained condition a compact fibre contained within distance 1/n of p and avoiding p and all finitely many already chosen compact fibres.

This is possible by first shrinking the ball and omitting the one fibre through p. Add requests on individual points approaching p for every rational height as well, possible since the continuum has no isolated points. These pairwise disjoint compact sets form a locally finite family off p. Extend the assigned function from their closed union there by Tietze.

The graph with interval is compact, connected by the closed projection with connected fibres onto a connected space, and satisfies the maintained condition: above p use the prescribed fibres at heights inside the given neighbourhood, and elsewhere use continuity off p and the earlier condition. All bonding maps are onto.

At ω₁ take the compact connected limit Y. No injective sequence in Y converges. Encode it as the first ω terms of a sequence continued by repeating the first point. Above a countable stage the projections are distinct. A correct guess there would have split their supposed projected limit so that the actual lifted sequence has subsequences approaching two different heights already at the next stage.

Also Y is hereditarily separable. Otherwise choose ω₁ points left-separated, each outside the closure of its predecessors. On a club of countable limit α the first α projections are pairwise distinct in X_α, and for every basic rational cylinder supported below α the first two members of the entire sequence in it, when present, already occur below α (including the first if there is just one).

These club requirements follow by closure under the witness-coordinate and first-occurrence functions on finite tuples. Take a correct guess on this club. Its range is the full initial range, since the entries are distinct. The αth point projects to an accumulation point of that range: each cylinder about it contains at least two earlier entries with distinct projections by the club condition.

The maintained property at the final limit now puts the αth point in the closure of its predecessors, a contradiction. Hereditary separability gives countable tightness by taking a countable dense subset of any tested subset. Finally wedge two copies of Y at a point. This is compact Hausdorff, hence K-analytic by constant values, connected with the wedge point a cut point, and uncountable by the original interval projection. Hereditary separability persists by finite union and a convergent injective sequence would give one in a closed copy. Thus all signs hold in the diamond model.

**Informal check**

Under PFA the compact sequentiality theorem applies to each compact subspace. In a Hausdorff space without injective convergent sequences all convergent sequences are eventually constant, so every compact subspace is discrete and finite. Upper semicontinuity over a convergent index sequence gives the finite local unions and hence countability.

In the diamond construction the countable requirements on whole fibres can be interleaved, since earlier compact choices avoid the splitting point and neighbourhoods contain infinitely many eligible fibres. Off that point they form a locally finite family, so extension and the successor invariant work.

At limits projection cylinders preserve the invariant. Guessing a repeated sequence forces incompatible heights. The club capturing first cylinder occurrences and distinguishing coordinates makes a guessed left-separated sequence violate the same invariant, proving hereditary separability and countable tightness. The two closed copies in the wedge rule out convergent injective sequences, remain hereditarily separable, and give an uncountable connected compact Hausdorff space with a cut point and constant compact representation. Both consistency arguments are substantial.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
