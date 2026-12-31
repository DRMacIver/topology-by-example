# Category and completeness

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

The examples distinguish category in the ambient space, category in a subspace and the stronger game properties.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O092

**Example.** [Lean term for this direction](../terms/o092.md#o092).

**Required**  [Baire](../../../content/properties/baire.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Zero-dimensional](../../../content/properties/zero-dimensional.md)

**Excluded**  [Separable](../../../content/properties/separable.md)

Build a dense graph over Cantor space C in C×2^I for a set I of size c. Give every countable subset A of C a coordinate prescribed to be zero there and every injective sequence in C a separate coordinate prescribed alternately zero and one on that sequence. Each coordinate thus has only countably many prescribed inputs.

For each countable J⊂I, each nonempty basic open box in C×2^J and each countable sequence of dense open sets there, require the graph projection to meet their intersection in the box. There are at most c requirements. At the corresponding recursion step choose a fresh first coordinate x outside all prescribed inputs of J and a point above x in the required intersection.

There are c choices of x by the Kuratowski–Ulam theorem and the perfect set theorem for comeagre subsets of an open Cantor set. Assign the J values there and complete all remaining entries consistently at the end. This graph is dense and zero-dimensional Hausdorff with Gδ points by its first coordinate.

The ambient cube is ccc by the Δ-system lemma, so its dense subspace is ccc. For Baireness, lift countably many dense graph opens to dense ambient opens, and in each take a maximal disjoint family of basic boxes lying inside. Each such family is countable and its union dense. All these unions and any prescribed basic test box together involve only countably many coordinates beyond C.

The construction meets them simultaneously, proving Baireness. No countable set is dense by its assigned zero coordinate and density of the graph. No injective sequence converges by its alternating coordinate, and T₁ then implies sequential discreteness.

**Informal check**

The fresh Cantor coordinates can be chosen because each countable projection excludes only countably many prescribed inputs, and the category theorem supplies continuum many possible first coordinates. There are at most continuum many requirements. Density and the cube Δ-system argument give ccc. Countable maximal disjoint box families reduce the Baire test to a scheduled countable projection.

The first coordinate separates points by countable intersections, cylinder traces are clopen, each countable set misses a nonempty bit-open set, and an alternating coordinate precludes injective convergence. This is a specialized graph recursion.

## Proposed constructions

### A001

**Proposed construction.**

**Required**  [$k_3$-space](../../../content/properties/k3-space.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Locally relatively compact](../../../content/properties/locally-relatively-compact.md)

**Excluded**  [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Let C=[0,1]^N, with coordinates j≥1. On X=C×(0,1] choose an ordinarily continuous map g:X→C, putting g_j(c,s)=c_j if js≤1 or s=1, and for s≤1/2 and js≥2 putting g_j(c,s)=s. More explicitly interpolate by g_j=(1-w)c_j+ws where w=min(1,max(0,js−1)) min(1,2−2s). Thus g(c,1)=c, g preserves the first m coordinates for s≤1/m, and for s≤1/2 its output is eventually constant with value s.

Give x=(c,s) basic neighborhoods B ∪ (P×(0,δ)), where P is a basic convex open box about g(x) depending on the first m coordinates, δ&lt;min(s/2,1/m), and B is an ordinary convex basic box around x above height 2δ with g(B)⊂P (decrease δ as needed). These form an open basis: for each point of either piece its g-value is in P so smaller boxes and shorter tails fit inside, also for finite intersections.

This is first countable and T1 by shrinking B and δ. Each closed slab s≥1/n has its usual compact topology and is nowhere dense. The whole space is compact since neighborhoods covering the top level have P's covering C, so finitely many cover all sufficiently low levels and a compact slab remains. It is meagre and nonempty, so cannot be strongly Choquet (the first player can successively avoid each closed slab).

Each basic neighborhood is injectively path connected. Both pieces are convex in ordinary coordinates and ordinary paths remain continuous. From x one can enter the tail by the path of positive heights u tending down to 0 with C-coordinate tending to g(x), assigning x at 0. In particular join x to any tail point (d,t) by height u and coordinate (1−u/t)g(x)+(u/t)d.

Join a B-point to x first if necessary, keeping the two pieces disjoint apart from the joining endpoint. To test a nonclosed set A choose x in its closure outside it. If x is in the ordinary closure, an ordinary convergent sequence with x is compact Hausdorff also here, being bounded away from height 0 after thinning.

Otherwise choose a sequence y_i=(d_i,t_i) in A with t_i strictly decreasing to 0 and d_i→g(x), using neighborhoods with B disjoint from A. At most one sufficiently low term has g(y_i)=g(x), by the eventually constant output, so discard such terms. The sequence converges to x and every term is isolated in the sequence plus x: take a P around its g-value missing the eventual d_i's and avoid finitely many other points by T1.

Hence this subspace is a compact Hausdorff convergent sequence witnessing failure of relative closedness. Finally take the topological sum with the closed long ray ω₁×[0,1) in lexicographic order. This ray has interval charts (each bounded closed initial interval, indexed by only countably many ordinals, is a separable linear continuum), hence is locally arc connected, locally compact Hausdorff and k3.

It is countably compact since every sequence is bounded in a compact initial interval, and noncompact by its bounded open initial segments. All closed discrete subsets there are finite, so choosing bounded neighborhoods defeats D. Both the D obstruction and the first player's strategy in X persist on the sum, and the positive local and compact-test properties pass to the sum.

### A009

**Proposed construction.**

**Required**  [Baire](../../../content/properties/baire.md) · [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Submetrizable](../../../content/properties/submetrizable.md)

**Excluded**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md)

Let C be Cantor space and K the Stone space of its complete Boolean algebra RO(C) of regular opens. Write [U] for the clopen of ultrafilters containing U. Completeness gives extremal disconnectedness, since the closure of a union of [U] is the clopen of their join (every nonzero element below the join meets a summand).

Restriction to the ordinary clopens gives a continuous surjection q:K→C by ultrafilter extension. Each [U] contains q⁻¹(B) for any nonempty clopen B ⊆ U. Take X to consist of one point over each x ∈ C. Thus X is dense, inherits extremal disconnectedness (closures of open traces are traces of closures), hence is basically disconnected, and q gives a metric compression.

For every dense open in X the union of base clopens B in C whose entire trace lifts inside it is dense open, by the preceding refinement property applied over each clopen. The Baire theorem on C therefore gives Baireness of X using that every nonempty open contains one such lift. There is no injective convergent sequence in a Hausdorff zero-dimensional extremally disconnected space, since a subsequence would lie in successive disjoint clopen annuli about the limit and the even and odd unions would have intersecting closures.

Compact subsets embed metrically via q, hence are finite. There are no isolated points, so none has interior.

Choose the representatives to witness failure of complete normality. Fix a Cantor copy F ⊆ C closed nowhere dense. For each x ∈ F take disjoint nonempty clopens outside F shrinking to x (in successive small annuli), and let U_x be the regularization of their union. Its closure meets F only at x. Choose the representative at x in [U_x] over x, possible by the finite intersection property with all clopen neighborhoods of x.

Then q⁻¹(F) ∩ X is closed discrete of size continuum, isolated relatively by these [U_x]. X is separable by the countable π-base of clopen lifts. If normal, every subset of the closed discrete set could be distinguished from its complement in that set by a continuous real function by Urysohn's lemma. A countable dense set allows at most continuum such functions, a contradiction.

### A045

**Proposed construction.**

**Required**  [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Second category](../../../content/properties/second-category.md) · [Strongly connected](../../../content/properties/strongly-connected.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [$W$-space](../../../content/properties/w-space.md)

**Excluded**  [Second countable](../../../content/properties/second-countable.md)

Start with copies of the irrationals at heights 0,1,1/2,… . The positive levels are open ordinary copies. Basic neighborhoods of (x,0) consist of a small interval at height zero about x and the same interval punctured at x in all levels 1/n with n sufficiently large. These are open by shrinking at other base points to avoid x.

Add countably many points, each linked to a pair of distinct missing rational coordinates in positive levels. Choose all coordinates in the disjoint union of positive real lines without reuse, with the ordered pairs dense in its square, by meeting a countable box base successively. Each new point has basic neighborhoods consisting of itself and ordinary irrational intervals shrinking around the two coordinates in their levels.

The space is Hausdorff by separating the finitely many different coordinates involved, and at height zero by omitting finitely many levels as necessary. It is first countable, hence W by choosing a decreasing local base, and strongly KC: a missing closure point of a countably compact subspace would be a sequence limit from within, while any cluster point in the subspace must equal that limit by Hausdorffness.

An open positive level is Baire, giving second category. Positive levels together are dense. If a continuous real function took different values there, two open intervals of positive levels would have images in sets with disjoint closures. A linked pair inside these intervals forces the value at its added point into both closures, impossible.

Thus all such functions are constant. There is no countable base: for a fixed open B the x with (x,0) in B and the entire positive vertical line over x missed by B form a discrete ordinary subspace, since a basic neighborhood at x in B includes all nearby other columns at sufficiently low positive heights.

This accounts for only countably many x per B, whereas a base must account for all irrationals. The space is a continuous image of a Polish space by taking the disjoint sum of all levels with their ordinary topologies and the extra points singly, hence all finite powers are Lindelöf. Here is the groupability argument.

Each finite power is Lindelöf, so by applying this to the covers by U^r for each r≥1 reduce any ω-cover to a countable one, enumerated without repetition as U_n. For each finite tuple t let H_t be the indices containing the whole tuple. These sets generate a proper free filter F on N: each is infinite by adding one point omitted by each of finitely many specified members.

For each length r pull the relation H_t⊂B back along the continuous surjection from the corresponding Polish power times the identity on 2^N. This is closed since violation at any index is open. Its projection is analytic, so the countable union F over r is analytic. By the classical Baire-property theorem for analytic sets, F has the Baire property in 2^N.

It is meagre: invariance under finite changes makes a nonmeagre such set comeagre, since it is comeagre on one cylinder and finitely many bit flips transfer this to all cylinders of that length. The bitwise complement image would also be comeagre yet disjoint. Cover F by increasing closed nowhere dense C_k.

Successively choose nonempty consecutive finite intervals J_k partitioning N and a pattern on each such that copying that pattern avoids C_k irrespective of the previous prefix. This is possible by extending the pattern successively for the finitely many prefixes, using nowhere denseness. Every filter member meets all but finitely many J_k: otherwise on missed intervals insert the prescribed patterns, obtaining a superset escaping all C_k. Apply this to each H_t to get the required blocks.

Related arguments include [A034](disconnection.md#a034).

### C017

**Proposed construction.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Normal](../../../content/properties/normal.md) · [ω-resolvable](../../../content/properties/omega-resolvable.md) · [Second category](../../../content/properties/second-category.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

On C=2^N write A_n(x) for the clopen annulus of points first differing from x at coordinate n. At each x choose a free ultrafilter p_x on N and take basic neighbourhoods {x} ∪ ⋃_{n∈P} A_n(x) for P∈p_x. These are clopen, since away from x membership is locally constant in the ordinary topology, and they refine that topology.

For each nonempty perfect subset F of C choose a fresh x∈F and take p_x to contain the infinite set of indices of annuli meeting F. Recursion works since there are continuum many perfect sets of size continuum. Use arbitrary free ultrafilters at unused points. From any basic open cover take countably many members covering the union of their ordinary open annular parts, by second countability of C.

The remaining ordinary closed set must be countable: otherwise it contains a nonempty perfect F, and the member covering the point assigned to F necessarily meets F in its annular part. Hence this regular space is Lindelöf and normal. Points are Gδ by the ordinary topology. Convergence to x of infinitely many terms other than x is impossible, since their first-difference indices cannot converge to a free ultrafilter (omit a repeated index or split distinct ones into two infinite sets).

Every nonempty open contains an ordinary cylinder, so countably many pairwise disjoint ordinary dense sets remain dense. Further, the ordinary interiors of dense open sets are ordinary dense, since every cylinder meets a dense open in a nonempty new open. Ordinary Baire category now gives second category.

### C058

**Proposed construction.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Normal](../../../content/properties/normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Nodec](../../../content/properties/nodec.md)

Take A of cardinal c, partitioned into disjoint blocks B_x of cardinal c indexed by x∈X=A^N. Basic neighbourhoods of x consist of x together with all y whose first difference m from x satisfies m≥n and y_m∈B_x∖E_m, where n and the countable exceptions E_m are arbitrary. Away from x membership is locally constant on ordinary cylinders, so these form a base, closed in the ordinary discrete-alphabet product.

Cylinders are open, giving Gδ points. No point is isolated. Every countable set missing x can be avoided by excluding its letters at the respective first differences. If two basic sets meet, one contains the other's centre: a third point first departing both branches simultaneously would have to use a letter in two disjoint blocks, and if it departs one sooner then the other centre belongs to that set.

Thus disjoint closed sets are separated by the unions of basic neighbourhoods at their points chosen to miss the other set. For strong Choquet reply with a basic set inside the move, with n at least the round number. These nested nonempty sets are closed in the complete ordinary product ultrametric, with diameters tending to zero, so their intersection is nonempty.

Since countable sets are closed, their subspaces are discrete, ruling out any convergent sequence not eventually its limit. Choose C⊆A taking half of each block, both halves of cardinal c. Then C^N is closed, has empty interior by the omitted halves, and has no relatively isolated point by the retained halves. Deleting any one point from it gives a nonclosed nowhere dense set.

Related arguments include [C016](omega-selection.md#c016).

### D107

**Proposed construction.**

**Required**  [Baire](../../../content/properties/baire.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Submetrizable](../../../content/properties/submetrizable.md)

**Excluded**  [Submaximal](../../../content/properties/submaximal.md)

Start with Cantor space. For each nonempty ordinary perfect set P designate a distinct x_P in P, possible recursively since there are at most continuum many such sets and each has size continuum. At x_P let a free ultrafilter on ω contain the infinite set of first disagreement indices of x_P with other members of P.

Give all other points arbitrary free ultrafilters. Basic neighbourhoods at x consist of x and all y whose first disagreement with x lies in a specified ultrafilter member. They are clopen, as membership is ordinarily locally constant off x, and the topology refines the usual one. In a basic open cover take countably many members whose ordinary interiors have the same union as all ordinary interiors.

The ordinary closed remainder F is countable, for otherwise it contains a perfect P. The cover neighbourhood of x_P contains another point of P in its ordinary interior by the ultrafilter choice, impossible. Thus X is regular Lindelöf, hence paracompact Hausdorff and collectionwise normal. Every nonempty open contains a usual open, and the usual interior of every dense open is usual dense.

The ordinary Baire theorem gives Baire also here. Two disjoint ordinary dense sets remain dense, excluding submaximality. A sequence converging to x converges ordinarily. Infinitely many terms different from x would yield a subsequence with strictly increasing disagreement indices. Split these indices into two infinite sets and omit the one outside the ultrafilter, a contradiction. Every compact subset embeds in ordinary Cantor space by the continuous identity, so must be finite by sequential discreteness. Finite sets have empty interior.

### E032

**Proposed construction.**

**Required**  [Baire](../../../content/properties/baire.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md) · [Submetrizable](../../../content/properties/submetrizable.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

Use the Cantor set C = 2^N. Write S_n(x) for the clopen cylinder of sequences first differing from x at n. For every nonempty ordinary perfect set P choose a distinct x_P in P (there are at most continuum many P and each has size continuum). Give each x a bijection b_x from N to the rationals, making the indices n with S_n(x) meeting P have dense image when x = x_P.

This is possible since those indices are infinite, by assigning a dense coinfinite subset to an infinite subcollection leaving infinitely many indices. Basic neighbourhoods of x consist of x and all S_n(x) except those whose b_x(n) lie in a prescribed nowhere dense set in the rationals. These form bases since finite unions of forbidden sets are forbidden and the included shells are ordinarily open.

They are clopen since excluded shells are open. Finite exclusions give the ordinary topology as a coarser metric topology. Every nonempty open set contains an ordinary open set. Thus there are no isolated points, and the ordinary interiors of dense open sets are ordinarily dense, so the usual Baire theorem gives the Baire property here.

An injective sequence converging to x would be ordinarily convergent and visit infinitely many different shells. Their labels contain an infinite nowhere dense subset (take an ordinary monotone subsequence), which can be excluded. This also rules out every noneventually constant convergent sequence by T1.

Given a cover by basic sets, take the union O of their ordinary interiors. Its closed complement is countable, since otherwise it contains a perfect P and a basic member at x_P contains a full shell meeting P. Here one may refine the original cover with one basic set centred at each point. By ordinary second countability countably many interiors cover O, and the remaining countably many points can be covered separately. Disjointifying this countable clopen refinement by subtracting preceding members gives a star-finite open refinement.

## Proposed obstructions

### C012

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Scattered](../../../content/properties/scattered.md)

Point-star refinement gives normality: for disjoint closed A,B refine the cover by their complements, and take unions of refinement members meeting A and meeting B respectively. An intersection would give a star meeting both. With T1 we get regularity and complete regularity. Suppose D is nonempty crowded.

Pass to an open neighbourhood W meeting D and having countable network, and put Y=cl_W(D∩W), still crowded. W is regular hereditarily Lindelöf by its network, so each closed set in W is Gδ by covering its complement by countably many open sets whose closures miss it. Y is strongly Choquet: play the strategy on W (open in X), lifting relative moves to open moves inside the preceding response and the first n open sets defining Y, and restricting replies to Y.

Thus Y is Baire, since the first player can force the moves into successive dense open sets starting in any given open set. Take a countable network on Y and close its members, still a network by regularity. A point outside all their nowhere dense boundaries has a countable local base given by their interiors.

Crowdedness then supplies an injective sequence converging to this point. This is impossible: pass to a subsequence in disjoint open sets by repeatedly shrinking around the limit and splitting off one term. Shrink around each chosen term to a cozero neighbourhood. The union of even ones is cozero by a uniformly convergent sum of bounded nonnegative functions with positive summable weights. Its closure contains the limit but misses the odd terms, so cannot be open.

### D004

**Proposed obstruction.**

**Required**  [Baire](../../../content/properties/baire.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [F-space](../../../content/properties/f-space.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

First every compact subset is finite. Otherwise use a nonisolated point of an infinite compact subset to find points x_n of it in disjoint cozero neighbourhoods U_n, by repeatedly retaining a smaller neighbourhood of the nonisolated point disjoint from the next chosen neighbourhood. Normal Hausdorff separation ensures the cozero choices.

The closures of unions of U_n over disjoint index sets are disjoint by the F property and closure of cozero sets under countable unions via uniformly summable functions. Take continuum many almost disjoint infinite subsets A of ω (branches coded by finite prefixes), and for each a cluster point p_A of the corresponding subsequence in the compactum.

The p_A are distinct and discrete. Indeed p_A belongs to the closure of the union over A, and all other cluster points lie in the closure of the union over its complement. In the subspace consisting of all these points and all x_n, the cluster points are also closed since the x_n are isolated there. This subspace would be normal by complete normality, so Urysohn separation applied to every partition of the cluster points gives at least 2^continuum continuous real functions. There are at most continuum many since the x_n are dense, a contradiction.

Now fix a proposed winning Menger strategy. After each history h intersect, over all possible next covers, the closures of the unions of its finite responses. This closed kernel is compact. Indeed given an open cover of X refine by opens whose closures refine it, using regularity. The finite response to that refinement has closures covering the kernel.

This gives compactness since the kernel is closed. Hence the kernel is finite and nowhere dense since there are no isolated points. The space is nonempty since the empty space has cofinite topology. Starting with X, inside each nonempty open node choose a maximal disjoint family of nonempty open children each missing the closure of some next response after the node's history.

Record that cover in the child's history. The children have dense union in the node by nowhere denseness of its kernel. The level unions are dense open, so Baire gives a point in them all. The unique nested nodes containing it specify a play in which every response misses it, contradicting the strategy.

### E003

**Proposed obstruction.**

**Required**  [Locally connected](../../../content/properties/locally-connected.md) · [Nodec](../../../content/properties/nodec.md) · [Normal](../../../content/properties/normal.md) · [ω-Menger](../../../content/properties/omega-menger.md)

**Excluded**  [Countable](../../../content/properties/countable.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

The space is Lindelöf. Given a cover without a finite subcover, its finite unions form an ω-cover, so apply ω-Menger to the constant sequence and unpack the countably many selected unions. Components are clopen by local connectedness, hence Lindelöf, normal and nodec, and there are countably many. On a component C every continuous real function f is constant.

Otherwise choose a Cantor set K inside an interval of values. For each r in K the fibre is a proper nonempty closed set in C, hence has a boundary point. Every connected open neighbourhood of that point has f-image containing a nontrivial interval starting at r and hence meeting the complement of K. Thus the boundary of the closed set f⁻¹(K) contains points at uncountably many levels.

But it is closed nowhere dense, so discrete by nodec and countable by Lindelöfness. By Urysohn's lemma, any two nonempty closed sets in C therefore meet. Write y≤x if y belongs to the closure of {x}, with &lt; denoting strict comparison modulo equivalence. There is no z&lt;y&lt;x. Indeed {y} would be nonclosed, so its closure would have nonempty interior by nodec.

Any nonempty open subset of that closure contains y, thus x too, which contradicts y&lt;x. Hence C has a minimal point m (descend once if necessary). Each point x has a common lower bound with m since their closures meet. Minimality gives m≤x. If C were infinite, an injective sequence in C would converge to m. Thus all components are finite and the space is countable.

### E046

**Proposed obstruction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [Ordinal space](../../../content/properties/ordinal-space.md)

The k-Lindelöf property implies Lindelöfness by applying it to the finite unions of an open cover with no finite subcover, which form a k-cover. Components are open by local connectedness and are closed, hence Lindelöf, normal Hausdorff and nodec. A nonsingleton component would admit a nonconstant continuous f to the reals by normality.

Choose a Cantor set K in the interior of its interval of values. Each fibre over K is nonempty proper closed, so by connectedness has a boundary point. In every connected open neighbourhood of this point the image contains a nondegenerate interval through the fibre value, so meets the complement of K. These points all lie on the boundary of f⁻¹(K). This closed nowhere dense set is discrete by nodec and Lindelöf, hence countable, impossible. Thus the space is discrete and countable, homeomorphic to a finite ordinal or ω.

## Partial results and failed approaches

### A008

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

I can do this under CH but lack an unconditional decision or an opposite consistency proof. Under CH in the cube 2^{ω₁} list the basic boxes and the dense opens which are countable unions of boxes in ω₁ stages. Every dense open contains one of the latter by ccc (the finite-support Δ-system argument).

Pick x_α meeting all dense-open tasks up to stage α. At coordinate β&gt;α prescribe x_α(β)=1 iff t(β)=α, where t(β)&lt;β visits each ordinal unboundedly often. To reconcile the prescriptions, first pass to a club of ordinals α closed under earlier tasks' supports, reindex the chosen points by this club and at stage α meet just the tasks indexed below α, which use only coordinates below α.

Arrange that each box is visited uncountably often by also prescribing one earlier box at each such stage with unbounded repetitions; Baire category in the countable subcube allows the choices. Markers t(β) isolate any one point relative to any countable set by choosing β above all its indices. The dense subspace meets any closed nowhere dense set countably and every box uncountably.

Hence it is Baire, ccc, crowded and not cofinite. It is hereditarily Lindelöf: in any open union choose a countable subunion dense in it by ccc and only countably many boundary points remain. A clopen base and Lindelöfness give disjoint clopen separation of closed pairs by disjointifying a countable refining clopen cover. The enumeration of tasks is where I need CH.

### B102

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Strongly Choquet](../../../content/properties/strongly-choquet.md)

I have a construction under CH but neither a ZFC construction nor a converse consistency argument. Take a Sierpinski set S in the unit interval and lift each x to an ultrafilter extending the filter of measurable sets having density one at x in the complete measure algebra. Take these lifts in its Stone space.

They have a continuous injection into the usual interval by the labels x. Countable sets are closed since the countably many other labels can be covered by intervals whose union has density zero at a given x (take lengths at most 2 to the minus i times the squared distance to x, staying at least half that distance from x).

In particular all countably compact subsets are finite. Arrange that S meets every positive Borel set and meets each null set countably, by the usual omega_1 recursion avoiding earlier null sets under CH. This makes the lifts dense by the density theorem, so they inherit extremal disconnectedness from the Stone space.

Thus disjoint cozeros have disjoint clopen closures, themselves zero sets. Lindelöfness would give ultranormality by disjointifying countably many clopens subordinate to any two-set open cover, hence empty partitions for all closed pairs. For a cover by basic clopens select countably many representatives maximizing the union measure by approaching the supremum.

Any other representative is contained in that measurable union modulo null sets. A covered label is therefore a density point of the union, and except for a null set is a density point of some selected representative. Thus only countably many points remain. This gives a nonseparable space so countable dense homogeneity is vacuous, and the injection gives the diagonal condition.

The space cannot be strongly Choquet. It has no isolated points by density in the atomless Stone space. A winning strategy would allow a binary tree of plays branching into disjoint closed metric intervals of shrinking diameter inside the preceding metric interval, by the continuous injection. Each branch would yield its unique limit label in S. This gives a Cantor subset of S, impossible since every Cantor subset contains a null Cantor subset, obtained by taking sufficiently short nested intervals. I have no way to remove the set-theoretic hypothesis or establish nonexistence in another model.

Related arguments include [B004](omega-selection.md#b004).

### C001

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Projectively Rothberger](../../../content/properties/projectively-rothberger.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. We can also ensure the projection to the first ω bits is injective.

At stages α ≥ ω avoid the countably many earlier projected values using dense open requirements, and at the first ω stages give distinct tails consistently with the finite earlier coordinates, reserving the marker coordinates above ω. The projected set meets every positive closed subset of Cantor space because the corresponding positive algebra element is prescribed.

It therefore has full outer measure and is not Rothberger by covers of arbitrarily small summable total chosen measure. X is Baire since meagre sets are countable and no nonempty open is countable. It is sequentially discrete by the countable-subset condition, and Lindelöf implies weakly Lindelöf. The projection witnesses the remaining negative condition.

Related arguments include [C021](category.md#c021), [C040](selection.md#c040), [C090](remainders.md#c090), [C102](dense.md#c102), [C114](f-spaces.md#c114).

### C008

**Partial result or failed approach.**

**Required**  [Homogeneous](../../../content/properties/homogeneous.md) · [Menger](../../../content/properties/menger.md) · [Nodec](../../../content/properties/nodec.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Menger gives Lindelöfness, and each closed nowhere dense set must be countable, since all its subsets are closed by nodec and it is Lindelöf. If the topology is T1 and crowded this rules out injective convergent sequences, whose compact range plus limit would be nowhere dense. The natural remaining target is a homogeneous Lindelöf space with no infinite compacta and with Menger failing in a finite power. I cannot obtain that last failure while retaining nodec and perfect normality, or deduce its impossibility.

### C021

**Partial result or failed approach.**

**Required**  [Completely Baire](../../../content/properties/completely-baire.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Functionally countable](../../../content/properties/functionally-countable.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. We can also ensure the projection to the first ω bits is injective.

At stages α ≥ ω avoid the countably many earlier projected values using dense open requirements, and at the first ω stages give distinct tails consistently with the finite earlier coordinates, reserving the marker coordinates above ω. The projected set meets every positive closed subset of Cantor space because the corresponding positive algebra element is prescribed.

It therefore has full outer measure and is not Rothberger by covers of arbitrarily small summable total chosen measure. X is completely Baire. A closed subspace outside the closure of its own interior has only isolated points there, since its boundary is countable closed discrete. Any open part of that subspace meeting its interior meets a Baire open subspace of X, since countable unions of nowhere dense sets in X are countable and nonempty opens are uncountable. The countable-subset condition prevents nontrivial convergent sequences. The projection embeds as an uncountable real image.

Related arguments include [C001](category.md#c001), [C040](selection.md#c040), [C090](remainders.md#c090), [C102](dense.md#c102), [C114](f-spaces.md#c114).

### C086

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [k-Menger](../../../content/properties/k-menger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

An infinite compactum would contain a countably infinite discrete family of points with disjoint cozero neighbourhoods. The zero-set F property separates the two halves of every partition by disjoint closed sets. Cluster points indexed by a continuum-sized almost disjoint family of infinite subsets then form a discrete set of size continuum in the compactum, closed in the subspace obtained by adjoining the original points.

That separable subspace cannot be normal by the cardinality of real functions, a contradiction. So k-Menger here amounts to finite selections from ω-covers. I cannot decide whether those selections are compatible with a nonempty crowded Baire open subspace of such an F-space.

### D016

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Completely normal](../../../content/properties/completely-normal.md) · [F-space](../../../content/properties/f-space.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [Pseudometrizable](../../../content/properties/pseudometrizable.md)

Under CH a dense uncountable Luzin subgroup of the Cantor Boolean group is obtained by starting with a countable dense subgroup and adjoining one generator per countable stage outside the old subgroup and its translates of the earlier enumerated closed nowhere dense sets. For a dense Luzin subset of the Cantor group use the refinement with basic neighbourhoods of x consisting of x and the trace of an open neighbourhood of a remote point over x in the Stone–Čech compactification of the punctured group, supplied by the van Douwen remote point theorem.

The topology is regular by shrinking in the compactification and includes the ordinary topology. Every nonempty open contains an ordinary open trace, so refined nowhere dense sets are ordinarily nowhere dense and hence countable. They are closed by remoteness. This also gives hereditary Lindelöfness, since in an open subspace a countable subfamily of a cover can be chosen with dense union by the ordinary π-base and the remainder is countable.

The refinement is extremally disconnected. Two disjoint refined opens have disjoint ordinary open interiors in the following sense: take the unions of ambient opens whose traces lie in each of the refined opens. They are disjoint by density, and their traces are dense in the respective refined opens.

In the punctured space their ordinary closures meet only in a nowhere dense set. Its Stone–Čech closure misses the remote point. Shrink a compactification neighbourhood of that point off this intersection and the two resulting disjoint closed traces in the punctured space have disjoint Stone–Čech closures by normality.

Thus the remote point cannot adhere to both sides, and neither can x in the refinement. Take the remote points to be translates of a fixed one. Translations then swap prescribed pairs, the refinement is completely normal and an F-space, and it is crowded since every nonempty open contains an ordinary open trace.

It has no nontrivial convergent sequences by extremal disconnectedness, so it cannot be pseudometrizable. The construction can make every ordinary basic open meet the subgroup uncountably by prescribing the generator there cofinally often. Thus the refinement is Baire since meagre sets are countable. Its compact subsets are finite by the injection into the ordinary metric group. I cannot extend the covering argument to a k-Menger selection, which needs simultaneous coverage of finite subsets. The remaining difficulty also includes avoiding a Luzin assumption.

Related arguments include [D006](compact-covers.md#d006), [D015](compact-covers.md#d015), [D103](omega-selection.md#d103), [D106](normality.md#d106).

### D023

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Swapping each pair makes specialization symmetric. The quotient by indistinguishability is consequently T₁, completely normal and Hausdorff, and covers and compactness tests descend to this quotient since open sets are saturated. Nodec passes down as well. In a crowded T₁ nodec space every discrete subset is nowhere dense and hence closed.

Any infinite compact Hausdorff subspace has an infinite discrete subset, so in the crowded quotient compact subsets are finite. The isolated case gives a homogeneous discrete quotient, countable by Hurewicz and thus k-Rothberger. I cannot decide whether a crowded bihomogeneous nodec quotient can be Hurewicz while failing ω-Rothberger.

### D031

**Partial result or failed approach.**

**Required**  [Nodec](../../../content/properties/nodec.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

Reznichenko forces T₁ (apply it to a singleton) and countable tightness. With nodec, any set accumulating at an outside point has to be somewhere dense. Thus each nonisolated point is in the closure of a countable set with somewhere dense trace in every neighborhood. A wedge of countable crowded examples does not supply the missing pseudocharacter: for disjoint open countable branches and a single remaining point, enumerating the branches in parallel gives countably many transversals.

Each is nowhere dense by crowdedness, hence closed by nodec, so the remaining point is Gδ. I do not know how to combine the required larger local structure with strong collectionwise normality and the finite-set convergence witnesses.

### D087

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [k-Menger](../../../content/properties/k-menger.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

I can construct a conditional example under CH. Build rows r_α in the binary cube on ω₁ columns. On each column β, prescribe the entries at rows α≤β so that for any countable initial group of rows and any specified row in it some later column isolates that row among the group (schedule each request in a fresh later column).

The entries of row α on columns below α are chosen to satisfy genericity requirements. Require that on every countable set of columns and for every meagre Borel set in a finite power of that coordinate cube, all tuples of distinct sufficiently late rows avoid the set. There are ω₁ requirements under CH.

Activate each beyond its column bound, together with all the lower-dimensional meagre exceptional sets of one-variable sections given by Kuratowski–Ulam for every order of variables. At a new row choose its earlier-column values outside the countably many active meagre one-variable restrictions, also realizing a scheduled finite pattern.

The sections at this row of the higher-dimensional active restrictions are meagre by those exceptional-set requirements. Carry them forward in the same manner, giving the tuple property by induction. Repeat every finite pattern cofinally, and at each row after ω choose the first ω bits distinct from those of all previous rows, another countable meagre avoidance.

This yields an uncountable dense row space X with no isolated points. Countable subsets are closed discrete by the prescribed columns. Every nowhere dense subset is countable: a dense open avoiding it contains a family of ordinary basic cylinder traces whose ambient union is dense, reducible to countably many by ccc of the cube and hence supported on countably many columns.

The complement then captures only countably many rows. Thus X is Baire, and compact subsets are finite. All finite powers satisfy one-choice selection for ordinary covers. In some innings choose basic boxes inside cover members with union dense in the ambient power. Indeed for each cover a countable subfamily of basic boxes from its refinement has dense ambient union by ccc and density of X.

Take the countable union of all their supports across the sequence, enumerate finite conditions on that support and hit each by a choice in its own inning. The missed tuples now belong to a countably supported nowhere dense set, so have a repeated coordinate or a coordinate among countably many early rows.

Cover these countably many copies of lower powers by induction on separate infinite sets of remaining innings. Applying this on disjoint sets of innings to the covers by n-th powers of k-cover members gives k-Menger. This regular example uses CH to leave only countably many exceptional rows for each meagre requirement. I do not know how to obtain it without the hypothesis or prove nonexistence in another model.

Related arguments include [D120](compacta.md#d120).

### D115

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [k-Menger](../../../content/properties/k-menger.md) · [Semiregular](../../../content/properties/semiregular.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

**Excluded**  [Has a σ-point-finite base](../../../content/properties/sigma-point-finite-base.md)

If the space is first countable, k-Menger forces local compactness. Indeed at a point with no compact neighborhood and decreasing open base U_n, the covers by complements of singletons in U_n are k-covers. For any finite selections the omitted points together with the center form a compact set escaping all choices.

Local compactness plus metric compression gives locally second countable, hence second countable by Lindelöfness. A tempting non-first-countable topology refines Cantor space by allowing deletion of convergent sequences. This kills infinite compact subsets and preserves Baire behavior, but regular open sets cannot see the deletions and semiregularity fails. I cannot resolve the non-first-countable semiregular case.

### E023

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

The countable-closed condition implies T₁, and the partition condition implies normality by repeating a fixed pair. The finite-support part of the binary cube on ω₁ with countable-coordinate cylinders is a natural crowded weak P-space. It is meagre, since the subsets with support size at most n are closed nowhere dense, so it cannot be strongly Choquet. Allowing all countable supports repairs the nested-play obstruction but projecting onto countably many coordinates now gives an uncountable discrete image, contradicting Lindelöfness. I cannot reconcile the two requirements.

### E106

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

Restricting to a nonempty crowded open part suggests constructing nested disjoint open moves in a winning strong Choquet strategy. This gives many distinct branch witnesses, but without first countability or compact neighbourhoods it does not give a continuous choice of witnesses, hence no contradiction to anticompactness. Conversely the familiar crowded Lindelöf P-space of finite supports with countable coordinate restrictions is not strongly Choquet: the first player can force increasingly many nonzero coordinates. I could not bridge the gap with groupability of ω-subcovers.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
