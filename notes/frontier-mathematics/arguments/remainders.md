# Compactifications and remainders

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Many of the reductions compare compact subsets of the proposed space with compact subsets of a larger space.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O030

**Example.** [Lean term for this direction](../terms/o016.md#o030).

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [$G_\delta$ space](../../../content/properties/gdelta-space.md)

Use the tree of finite words over [0,1], including the empty word. A basic neighbourhood of a word x consists of x together with the full descendant subtrees rooted at its immediate children except those with labels in a set E whose ordinary closure in [0,1] is countable. These sets form a clopen base.

Indeed finite unions of exceptions are allowed and an ancestor can exclude the one child leading toward x. Distinct points are separated in this way. Every infinite set has an infinite closed discrete subset. Starting at the root, if infinitely many child subtrees meet the set, choose points from distinct such subtrees with their labels forming an ordinarily convergent sequence.

The parent can exclude those labels and the chosen points form a closed discrete subset. Otherwise descend into a child where infinitely many remain and repeat. If this continues forever, choose distinct points successively deeper in the nested subtrees. Each word can avoid a tail by excluding the child leading along the branch, or is off the branch and has a subtree missing the tail.

This again yields an infinite closed discrete subset. Hence compact sets are finite. The space is strongly locally homogeneous. In a basic neighbourhood at x any two points can be put into disjoint clopen neighbourhoods of the displayed form inside it by excluding a child when necessary. These rooted pieces are homeomorphic taking root to root.

Indeed the allowed child label sets are isomorphic for the small-set ideal by a bijection equal to the identity outside the union of both exception sets and a further countably infinite convergent sequence of spare labels. This union is small and the two remaining portions inside it are countably infinite.

Use the bijection at the root and keep all subsequent labels unchanged. Swapping the two clopen pieces suffices. The second player can cover the space in the ordinary Menger game. Start with the root and at each turn cover a scheduled node by one member. Only countably many of its child subtrees are not covered whole by that member.

Schedule their roots in a fair queue, for example assigning each newly listed child index j born at turn n the priority n+j, always processing the lowest available priority with ties broken by age. Only finitely many items ever have priority below any given bound. Every point is covered by induction on depth.

This also gives Lindelöfness by repeating a cover. The same clopen swaps work globally, proving homogeneity. At each node the whole subtrees for a countable ordinarily dense set of child labels form a local pi-base, since no small exception contains all those labels. A singleton is closed but cannot be G-delta: countably many neighbourhoods at its word exclude whole subtrees at only countably many labels.

Finally Lindelöf Tychonoff spaces are realcompact. For instance a missing point in the closure of the evaluation image can be separated from each image point by a bounded continuous coordinate-dependent function vanishing near the missing point. Take countably many whose positive sets cover the image and sum with summable positive weights. Its reciprocal on the image is a continuous coordinate unbounded in every neighbourhood of the missing point, a contradiction.

**Informal check**

The small-exception ideal gives a Hausdorff clopen base and is invariant under the proposed label bijections. Disjoint basic pieces can therefore be swapped, also globally. The transversal and infinite-descent cases each give an infinite closed discrete subset, using T1 to discard finitely many initial terms.

Dense child labels supply a countable local pi-base while countably many small exceptions cannot remove every child, so closed singletons fail the G-delta condition. The queue serves each node it schedules by finite lower priorities, hence gives Lindelöfness. The clopen base gives complete regularity, and the usual closed evaluation argument for Lindelöf Tychonoff spaces applies. This depends on the specially chosen ideal and tree.

Related arguments include [O090](symmetry.md#o090).

### O035

**Example.** [Lean term for this direction](../terms/o034.md#o035).

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Monotonically normal](../../../content/properties/monotonically-normal.md)

Use Moore's oscillation theorem on omega_1 in its finite-block form. For uncountable disjoint families of fixed-size finite blocks a and singleton blocks b and any positive integer N, one can find a and N later b_j from the respective families with osc(alpha,b_j)=osc(alpha,b_0)+j simultaneously for alpha in a and j&lt;N.

Choose reals r_alpha rationally independent together with 1. Let h on omega_1 have unbounded fibres (partition into omega_1 unbounded sets). Define w_beta in the circle power indexed by omega_1 by setting coordinate alpha to r_alpha times osc(alpha,beta) modulo one if alpha&lt;beta, and otherwise to 1/2 if h(alpha)=beta and zero if not.

The points are distinct and every countable subspace discrete, by using for each of its indices beta a coordinate above the countable set of indices with h(alpha)=beta. Hence countable sets are closed. The space is hereditarily Lindelöf. Otherwise a right-separated sequence of length omega_1 would give basic boxes at its points missing all later points.

Thin to indices increasing, supports a delta system with fixed size petals, and fixed basic arcs on the root and by position on petals. The root is satisfied by all remaining points. If petals are empty this is already impossible. For each petal a the rotation by its vector of r_alpha on the corresponding finite torus has dense positive orbit by Kronecker.

Thus by compactness there is a finite N such that from every starting vector one of the first N iterates lies in the prescribed arcs. Thin again for a common N, and arrange in sequence order that later indices exceed all earlier supports and later petals exceed all earlier indices and supports. Apply the theorem to the petals and the singleton indices, discarding alternate sequence positions for each family so that the position of a chosen singleton beyond a petal must be strictly later.

One of the N rotations places its later point in the forbidden earlier box. This proves the claim and gives countable spread and realcompactness, since Lindelöf Tychonoff spaces are realcompact. If a monotone normal operator existed, take a nonisolated point x (the space is uncountable Lindelöf). For every open region missing x one may take an operator neighbourhood inside it, intersecting the operator value with its input if needed.

A maximal disjoint family of such neighbourhoods is countable by countable spread and has dense union. The centres are closed by the countable-set property, so an operator neighbourhood of x for their complement is disjoint from the whole family by the operator rule, a contradiction.

**Informal check**

A high coding coordinate separates any point from the other members of a countable subspace. In the right-separation argument the delta-system roots are satisfied by all retained points. Petal arcs are simultaneously hit by rotations using rational independence and a uniform finite return bound after thinning.

Moore's finite-block theorem then provides a later point in an earlier box, since alternating indices prevent using the same position. This gives hereditary Lindelöfness, hence countable spread, and realcompactness follows for this Tychonoff subspace. The maximal disjoint operator neighbourhoods have countably many centres and dense union since the omitted point is nonisolated. The operator for the complement of those centres contradicts density. This invokes a substantial oscillation theorem.

### O038

**Impossibility.** [Lean term for this direction](../terms/o034.md#o038).

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Pseudocompact](../../../content/properties/pseudocompact.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Inside each open metrizable chart, the compact open basis elements lying there are closed in the chart by Hausdorffness. Thus the chart is totally disconnected. Each point has a connected open neighbourhood inside that chart by the local path condition, so the space is discrete. A pseudocompact discrete space is finite, since otherwise it supports an unbounded function. A finite space is already relatively compact.

**Informal check**

Taking the interior of a metrizable neighbourhood gives an open Hausdorff chart with a clopen base. Connected open neighbourhoods there must be singletons. An infinite discrete space admits an unbounded real function, while a finite one satisfies the relative covering condition. These are short elementary deductions.

## Proposed constructions

### A029

**Proposed construction.**

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Connected](../../../content/properties/connected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md)

**Excluded**  [Countably metacompact](../../../content/properties/countably-metacompact.md)

Take disjoint sets C countably infinite and D uncountable. Add points p(A,n) for every countably infinite subset A of D and natural n. Basic neighbourhoods of c in C are cofinite parts of C containing c, those of d in D are d together with a cofinite part of C, and those of p(A,n) are the point together with a cofinite part of A and a cofinite part of C.

These form a base by inspection. All are compact since a cover member containing the centre misses at most finitely many points of the basic neighbourhood. The space is hyperconnected via C. Singletons are countable intersections of these basic neighbourhoods. Take the increasing open cover U_m consisting of C, D and the points with n ≤ m.

For a point-finite open refinement assign each member an m for which it lies inside U_m. At each d the maximum of the finitely many assigned m's of sets containing d is a natural number g(d). Some countably infinite A has g constant, say k, on A. A refinement member covering p(A,k+1) has assigned index at least k+1 and contains almost all of A, a contradiction.

### A109

**Proposed construction.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Shrinking](../../../content/properties/shrinking.md) · [Totally path disconnected](../../../content/properties/totally-path-disconnected.md)

**Excluded**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md)

Let κ be the least cardinal with 2^κ greater than c, and let τ be the tower number, the least length of a strictly decreasing modulo finite sequence of infinite subsets of N with no infinite almost-lower-bound. This exists by recursively diagonalizing against all infinite subsets, stopping early if no lower bound exists.

It is regular uncountable by passing to cofinal subsequences and the countable diagonal argument. First suppose τ &lt; κ. Use the Stone space K of the algebra generated by finite sets and such a tower T_α (α &lt; τ), starting at N. N consists of dense isolated points. The nonprincipal points correspond exactly to cuts δ in [1,τ] by T_α being in the ultrafilter iff α &lt; δ.

Every cut is possible by strict descent, and their topology is the ordinal topology by these clopens. Delete the last point to form Y. Sequences in the ordinal part have convergent subsequences by regularity and ordinal compactness on bounded intervals. For any infinite B in N take the least β with B minus T_β infinite.

An injective sequence in this difference converges to the cut β, by the generators. This gives sequential compactness. Any closed subset F of Y bounded on the ordinal part is compact: if its ordinal points are ≤ α, only finitely many of its isolated points can be in T_α, as otherwise the preceding subsequence argument gives a cut greater than α in F.

The remaining points lie in the compact clopen complement of T_α. To shrink an open cover, for each limit ordinal δ below τ select a member containing it and a final segment (γ_δ,δ] within that member on the ordinal part. By the pressing-down lemma there is a stationary set with common γ. If one member handles unboundedly many such δ it contains the whole ordinal tail, which can be included in an open shrink of that member by normality: Y is normal since disjoint closed sets cannot both be unbounded on the ordinal part by the club intersection property, so one is compact.

Otherwise take cofinally many such δ with distinct assigned members and give each a clopen neighbourhood of the compact interval (γ,δ] inside its member. Either way the leftover closed set is compact by the preceding argument and can be covered by finitely many additional open sets with closures inside their assigned members, taking finite unions per member.

Now take countably many copies of Y and add a point with neighbourhoods containing all but finitely many whole copies. This space is sequentially compact, zero dimensional and shrinking (assign a clopen tail with the point to one cover member and shrink on finitely many copies). The new point has no compact neighbourhood since each contains a closed copy of noncompact Y, whose ordinal part is closed unbounded without a last point.

The isolated points give countable π-weight and the cardinal is τ &lt; c. In the other case τ ≥ κ, build a binary tree of infinite subsets A_s of N for all bit strings of length less than κ. Start at N, split every node into two infinite pieces, and at each limit take an infinite almost-lower-bound of the preceding branch, available by the definition of τ (a cofinal subsequence suffices).

Incomparable nodes are almost disjoint. The Stone space of the algebra generated by these sets and finite sets has cardinal at least 2^κ by extending each branch to a free ultrafilter, and has countable π-weight from N. Here is a direct check of sequential compactness. For an injective sequence of ultrafilters, call a node active if infinitely many terms contain its set.

If some active node has linearly ordered active descendants, restrict to its terms. Incomparable nodes then occur only finitely often (also for principal terms), and ancestors occur cofinitely. Within the active chain, if there is a first node missed infinitely often, restrict to those misses. Later nodes then occur only finitely often and earlier ones cofinitely.

If none is missed infinitely often there is nothing to do. In either case every generator stabilizes. Otherwise recursively choose two incomparable active extensions at each step, keeping one for the next step and the other as a side branch. The retained nodes have union string s of limit length δ &lt; κ: indeed cf κ is uncountable since c^ℵ0 = c and 2^λ ≤ c for λ &lt; κ.

From each side branch choose a fresh term missing A_s and lying in all retained ancestors from previous steps. This is possible since only finitely many terms violate each relevant almost inclusion or almost disjointness. Every proper prefix of s is eventually followed in the sense of membership if the terms are nonprincipal.

For principal terms the same conclusion needs a simultaneous diagonal adjustment: in that case use the infinite set of chosen integers. Its intersection with every prefix set is infinite, and it avoids A_s. Intersect those prefix sets with this infinite set and take an infinite almost-lower-bound, again possible since δ &lt; τ (drop repetitions modulo finite).

Pass to that subsequence. Now every generator stabilizes, since nodes extending s are eventually missed and nodes incompatible with a prefix are eventually missed. Mixed sequences can first be restricted to one kind of term. Stabilization of the generators gives convergence in the Stone space. Finally take its disjoint sum with a nondegenerate metric pseudo-arc, using the classical existence theorem.

A pseudo-arc has no nonconstant paths since a nonconstant path in a metric space contains an arc, impossible by hereditary indecomposability. This finite sum is compact Hausdorff hence shrinking, sequentially compact, totally path disconnected and still has countable π-weight and size greater than c. A compact open basis would give a clopen basis, impossible on the connected pseudo-arc summand.

### B017

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [k-Rothberger](../../../content/properties/k-rothberger.md)

Use ℵ₁ disjoint copies of the tree of finite sequences of positive integers, declaring a set open if at each included node s the omitted children si have indices with finite sum of 1/i. This topology is crowded and Hausdorff with a clopen base. The descendant cones are clopen, and inside an open set at s retain the descendants reached from s entirely within the set.

This is open and its complement is open since each outside node loses at most one child. An injective sequence converging to s must eventually be in its cone and eventually avoid each individual child cone. Choose infinitely many visited child indices with summable reciprocals, then delete those cones to contradict convergence.

Infinite compacta cannot occur since compacta meet finitely many summands and an infinite countable compact Hausdorff space contains a nontrivial convergent sequence (a nonisolated point has a countable neighbourhood base by separating it from each other point and using compactness). Repeatedly offering all finite unions of summands now gives k-covers defeating k-Rothberger.

For the closure of A iterate addition of nodes with divergent reciprocal sum of children already present, taking unions at limits. Stabilization gives precisely the closure by the definition of opens. Induct on the entry rank of a point s outside A to find the desired disjoint blocks inside its cone.

If children in A have divergent weight use disjoint finite blocks of those with weight at least one. Otherwise children of smaller positive rank have divergent weight. Enumerate them, and for block n take the union of their respective inductive blocks numbered n for the first n children. Cones are disjoint, and every neighbourhood of s contains at least one enumerated child so meets all late blocks.

Finally any subspace Y is realcompact. Embed by evaluation of all continuous real functions, an embedding by the clopen base. Label summands by distinct reals, and include both the label function and for every real r the reciprocal of distance to r on other labels, with value zero at r. A closure point with label r must be in the closure of that single summand's part of Y, since a bound on the reciprocal and proximity to r force equality.

Each such part is countable and clopen in Y. If the closure point differed from all its points, choose for each point a clopen neighbourhood in the part whose indicator has coordinate zero at the closure point, using the clopen base and a separating evaluation coordinate. Disjointify this countable cover by subtracting predecessors. The function assigning each piece its positive integer index, zero off the part, is continuous. A bound on this coordinate forces membership in finitely many pieces, which their indicators exclude, a contradiction. Thus the evaluation image is closed.

### B034

**Proposed construction.**

**Required**  [Separable](../../../content/properties/separable.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md) · [Totally path disconnected](../../../content/properties/totally-path-disconnected.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md)

Write t for the least length of a strictly decreasing modulo finite chain of infinite subsets of N with no infinite pseudointersection (a set almost contained in each). Such chains exist by recursively killing possible pseudointersections as long as the recursion continues, t is regular by passing to cofinal subsequences, and t&gt;ω by diagonalization.

In each Stone space below the algebra contains all finite sets, so principal points form a countable dense set. First suppose t&lt;c. Take such a tower T_α for α&lt;t starting with N and let K be the Stone space of the algebra it generates with the finite sets. Free points are exactly the nonempty initial segments of t, recording the tower members in the ultrafilter.

Each appears by strict decrease and finite intersection, and the generators determine the point. Let p represent the full segment and put Z=K minus {p}. Sequences of free points have monotone convergent subsequences by the initial-segment description, and cannot converge to p from Z by regular uncountable cofinality.

For injective sequences of integers take the least α with infinitely many terms outside T_α, existing by the tower property. Those terms converge to the cut at α since earlier memberships eventually hold and later ones eventually fail. Thus K is sequentially compact and p is not approached by a sequence in Z.

Two disjoint relatively closed subsets of Z cannot both accumulate at p. Each doing so must contain cofinally many free cuts, since otherwise a clopen tower neighbourhood of p would meet it in infinitely many integers but no free points, contradicting the sequence argument. Alternating increasing free cuts from the two sets gives a common limit below p.

Now let L=ω+1 and take X=(Z × L) union {(p,ω)} inside K × L. It has size t, is separable and totally disconnected, and is sequentially compact by passing either to the constant corner or to a subsequence in Z × L. Any two disjoint closed sets in X have disjoint closures in K × L, since intersections could only occur at omitted points (p,n), and each such isolated row is governed by the preceding observation.

The compact zero-dimensional ambient space therefore separates them by a clopen partition, giving empty partitions in the dimension test. There is no compact neighbourhood of the corner in X, since every ambient neighbourhood there contains omitted points and X is dense. Now suppose t=c. Construct modulo finite nested infinite sets A_s indexed by binary strings of ordinal length below c, starting with N and with incompatible strings almost disjoint.

The tree has size c. Indeed without extra constraints one can first construct such sets level by level by splitting at successors and taking pseudointersections at limits of length &lt;t. Distinct nodes on any level give distinct subsets of N, so each level has size ≤c. In the actual construction meet also the c requirements that each infinite D in N have an infinite subset H unsplit by all the A_s, meaning almost contained or almost disjoint.

Process nodes and requirements in c stages, inserting missing ancestors before a node and assigning siblings simultaneously. At each stage fewer than c sets have been used by regularity of t. Maintain protected infinite sets H pairwise almost disjoint such that each current node remains infinite after subtracting finitely many protected sets.

For a new node take an infinite pseudointersection of its ancestor chain. To ensure avoidance of all protected sets one needs a pseudointersection of the joint family of ancestors and complements of protected sets. This family has size &lt;c and the strong finite intersection property by the invariant, so this follows from the classical equality p=t of the pseudointersection and tower numbers.

Split the result into two infinite sets for siblings, or use it directly at a limit. To handle D, if it meets a protected set infinitely it is already handled. Otherwise thin D to an infinite set unsplit by all existing nodes, choosing an infinite side for each node in succession and taking pseudointersections at limits of length &lt;t, including the end if necessary.

Protect only half of this thinned set, leaving an infinite half to preserve the invariant in every node almost containing it. All future nodes almost avoid it. Take the Stone space K of this tree algebra with finite sets. It has at least 2^c points since every full branch has the finite intersection property and different branches are incompatible.

Every sequence of distinct integers has a convergent subsequence by the protections and the generating sets. A free point is determined by the chain of nodes it contains, an initial path possibly stopping early. Order these paths lexicographically, treating termination as preceding further bits. Membership in each fixed node is convex, so a monotone subsequence of any sequence of paths has eventually constant membership in every generator and converges by compactness.

Thus K is separable, sequentially compact and zero-dimensional. Take its disjoint sum with a pseudo-arc, using the classical nondegenerate one-dimensional hereditarily indecomposable metric continuum. It admits no nonconstant path since a nonconstant Hausdorff path image contains an arc, which is decomposable.

Its connectedness excludes a compact open base. The dimension separation theorem in dimension one supplies disjoint partitions for the first two pairs on the pseudo-arc, and ordinary normality handles the rest. On K all partitions may be empty by clopen separation. The sum has the required properties and size greater than c.

### B046

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Normal](../../../content/properties/normal.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Paracompact](../../../content/properties/paracompact.md)

Let I=ω₁ and K the binary cube on I with fair product probability. In the space of continuous binary functions on K with pointwise convergence take D consisting of the coordinate projections, and E consisting of functions whose 1-set has measure at most 1/4. On X=D union E isolate E, retaining pointwise basic neighbourhoods at D.

E realizes every finite consistent prescription of values at points of K. Indeed use sufficiently small clopen cylinders at the finitely many positive points avoiding the negative points. D is closed discrete, with the coordinate indexed by i isolated in D by evaluating at the characteristic function of {i}.

For disjoint closed subsets of X first separate their D-parts by evaluation at the characteristic function of one index set. From the two resulting complementary clopens remove the opposite closed sets, then add to each side any still uncovered isolated points of its own closed set. This proves normality, and X is Hausdorff.

It is not paracompact, since the closed discrete D cannot have disjoint open expansions. Any uncountable family of basic pointwise neighbourhoods at its points has two with consistent finite prescriptions by the Δ-system lemma and thinning on the common root. Hence two meet in E. For countable tightness suppose f in D is in the closure of A.

For each positive integer n the open sets of tuples in K^n on which a given g in A agrees coordinatewise with f cover K^n as g varies. By compactness finitely many g suffice at each n, giving a countable witness. No sequence from E can converge to a projection since bounded convergence of integrals would contradict its measure 1/2.

A compact subspace can contain only finitely many points of D, and if infinite would have a nonisolated point among those finitely many. By taking a closed neighbourhood within the compact space excluding the other D-points one gets an infinite compact space with just one possible nonisolated point. Its other points converge cofinitely to that point, impossible here.

Finally K has a countable dense set by the Hewitt–Marczewski–Pondiczery theorem since |I|≤c. Restriction to it is a continuous injection of X into a countable binary product. This implies realcompactness for Tychonoff X. Its image in the metric space is second countable hence realcompact. Any point in the closure of the real evaluation image of X must therefore project on functions pulled back from that metric image to evaluation at some y there.

Let x be its unique inverse. If some function h had coordinate a different from h(x), the positive continuous function given by pulled-back distance to y plus |h-a| would have limit zero there, impossible since its reciprocal also has a finite coordinate. Thus the evaluation image is closed.

### B066

**Proposed construction.**

**Required**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Open components](../../../content/properties/open-components.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [σ-locally compact](../../../content/properties/sigma-locally-compact.md)

Use the open core Y=(beta-N minus a free ultrafilter p) times the Cantor set. It has a compact clopen base and is countably compact. Indeed beta-N has no injective convergent sequence by extremal disconnectedness (separate alternating subsequences in disjoint opens). If p were the only cluster point of an injective sequence in the compact space it would converge there, so deleting p preserves countable compactness.

Product with the compact metric factor preserves this. Y is not sigma-compact, since that would give compactness by countable compactness, while its projection is a nonclosed proper dense subspace. Pick a countable dense set D in the union of the natural-number rows. For each distinct pair a,b of D add a point q_ab.

In their metrizable rows choose disjoint nonempty compact clopen pieces tending alternately to a and b, avoiding the endpoints and pairwise disjoint within this sequence. Basic neighbourhoods of q_ab consist of it and a tail of these pieces. They are compact open by the tail description. The new points form a countable closed discrete set, giving countable extent together with the core.

Every clopen must take the same membership value on a,b and q_ab by the pieces, so density gives connectedness and hence open components. A compact subset meets only finitely many new points. On the core together with those points map to beta-N times the Cantor set with the corresponding finitely many endpoint pairs identified, sending each added point to its identified pair.

This is continuous by the tail description. The target is totally separated since finitely many equivalence classes of endpoints can be respected by clopen separations in the original zero-dimensional compactum. The fibres are finite T1, so every connected subset of this domain is a singleton. This proves punctiformity for compact connected sets. Finally any compact subset is contained in finitely many compact core neighbourhoods and finitely many added-point neighbourhoods. The latter meet only finitely many compact natural-number rows, so sigma-compactness would make Y sigma-compact, impossible.

### B068

**Proposed construction.**

**Required**  [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Open components](../../../content/properties/open-components.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Refine the plane as follows. Make at most two approach requirements at each point x, each naming a set accumulating at x that every new neighbourhood must meet off x. For every nonempty ordinary perfect set choose a fresh x in it and name that set. Also, for each pair of disjoint nonempty ordinary opens A,B whose closures intersect in continuum many points, choose a fresh x in the intersection and name both A and B. One can make these choices in a single recursion of length continuum since there are only continuum many tasks.

At x let H_n be the closed annulus of radii 2^(−n−1) through 2^(−n) for n≥0. Choose positive weights w_n tending to zero with divergent sum on ℕ and on the infinite annulus-index set of each named approach, with neighbouring weights within a factor two. Start with 1/(n+1), add 1/k at the kth index of each named set, then convolve with the summable kernel 2^(−|i−j|).

A basic neighbourhood at x is {x} union an ordinarily open set O off x. Require that the indices with H_n not contained in O have finite total weight. Also the angular measures and the radial lengths multiplied by 2^n of the respective projections of H_n minus O must tend to zero. These rules are stable under finite intersection and ordinary neighbourhoods qualify, hence define a topology.

They ensure every named approach is met. No injective sequence converges: ordinary convergence to x would allow a subsequence with strictly increasing annulus indices of summable weight. Deleting its points from the punctured plane is allowed since each projection per annulus is finite and neighbouring weights are comparable.

Here are details of regularity. For all sufficiently large n use the enlarged open shell of radii 2^(−n−2) to 2^(−n+1). In its closed shell the omitted points of O have compact radial and angular projections of vanishing relative measures, by the three-annulus bound. Take open sets of safe radii and safe angles whose closures miss those projections and whose omitted relative measures still tend to zero, by outer regularity, taking all radii and angles when nothing was omitted.

Within the open shell retain the points having safe radius OR safe angle. This is connected since every retained full circle meets every retained radial segment, and both kinds exist for large n. Successive shells' retained sets overlap by the large angular measures. Their union is ordinarily open, has ordinary closure off x contained in O by local finiteness off x and the safe closures, and together with x qualifies as a basic neighbourhood.

Indeed omitted indices have expanded by at most neighbouring indices (and finitely many initial ones), and on H_n the omissions project inside both small unsafe sets of shell n. This gives regularity.

Any cover by basic opens has ordinary interiors whose union misses only countably many points. Otherwise its closed complement contains a nonempty perfect set, and the chosen x of that set has a covering basic neighbourhood whose ordinary open part must meet the set, impossible. Hence the refinement is Lindelöf.

It is connected: in a clopen partition into nonempty pieces their ordinary interiors A,B are nonempty, disjoint and have dense union by the basic neighbourhood description. The closed intersection of their closures separates the plane (outside it the two closures give complementary relatively clopen nonempty sets).

It cannot be countable since the plane minus a countable set is path connected by two-segment detours. It therefore has size continuum. Its designated point cannot have a new neighbourhood in either piece, a contradiction. Thus components are open. A regular Hausdorff Lindelöf space is realcompact, and here every subspace is realcompact.

Indeed project any closure point of the subspace's real-function evaluation embedding to the ambient function coordinates. By realcompactness it gives an ambient point x. If x is outside the subspace the reciprocal of ordinary distance to x precludes finite convergence of all coordinates. If x is inside, convergence in the ambient topology already forces all subspace coordinates, proving closedness.

Finally every compact subset is finite since the ordinary plane compression metrizes compact subsets and there are no nontrivial convergent sequences. In a K-analytic presentation every parameter would then have a neighbourhood with finite union of values: otherwise choose approaching parameters with distinct representatives, compact together with the limiting value by upper semicontinuity. A countable cover of parameter space by these neighbourhoods would make the plane countable.

### B074

**Proposed construction.**

**Required**  [ω-bounded](../../../content/properties/omega-bounded.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Čech complete](../../../content/properties/cech-complete.md)

Take a set I of cardinal greater than continuum c and put E equal to the finite subsets of I. Let S be the Stone space of the Boolean algebra of all subsets of E whose membership depends on the trace on some countable subset of I. Each C in I's power set gives a continuous retraction r_C of S induced by F going to F intersect C on E, since inverse images preserve the algebra.

Its image S_C is the closure of the finite subsets of C, viewed as principal points. Put X equal to the union of S_C for |C| at most c. This is omega-bounded since countably many points lie together in one compact S_C. S has no injective convergent sequence. Countably many clopens suffice to distinguish any countably many distinct points, so one countable set A of indices supports them all.

Retraction to S_A preserves their distinctness, but S_A is the Stone space of the full power set of the finite subsets of A. Such a space is extremally disconnected by completeness and forbids injective convergent sequences by separating alternating terms of a subsequence with disjoint opens and hence disjoint closures.

Hausdorffness then gives sequential discreteness. X contains the dense principal points but is not G-delta in S. Any countably many open sets containing the empty support contain basic neighbourhoods there using together only countably many indices. An ultrafilter requiring omission of all these indices and inclusion of each other index exists by finite consistency (use the single Boolean condition of empty trace on the countable set).

It is outside X but in all those opens. The compactification criterion excludes Cech completeness. For strong collectionwise normality let R be open containing the diagonal and suppose no finite family of clopens of S has its agreement relation on X inside R. Build increasing sets C of indices of size at most c for omega_1 steps.

At each successor include supports of size at most c for both points of a counterexample pair outside R for every finite family of clopens depending on countable subsets of the previous C. There are at most c such families since c to the aleph-zero is c and the finite subsets of a countable set are countable.

Take unions at limits. For the final C every such finite family now has a counterexample in S_C squared by countable boundedness in omega_1. Compactness of S_C squared minus R gives a pair agreeing on every clopen supported within C. This forces equality since on S_C any clopen agrees with its inverse image by r_C, supported within C. This contradiction gives a finite agreement relation inside R, an open equivalence relation equal to its own square.

### C095

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md)

Let C be the Cantor group 2^N × 2^N, and K the Stone space of its complete algebra of regular opens. It is extremally disconnected since closures of unions of clopens are represented by joins in the algebra. Restriction of ultrafilters to ordinary clopens gives a continuous surjection π onto C. The clopen [U] of a regular open U contains π⁻¹(U) and is contained in π⁻¹(cl U).

Translations lift to homeomorphisms of K by acting on the algebra. Write D = 2^N × {0}. Take the open union over n of the clopen boxes where the second coordinate first has a 1 at n and the first coordinate is zero up to and including n. Its closure meets D just at 0. Regularize it by taking interior of closure, giving U with the same closure.

Choose u over 0 in [U], possible by compactness since every ordinary neighbourhood of 0 meets U. Let S consist of the translates x+u, one above each x in C. This is homogeneous and dense in K since every nonempty [V] contains the full inverse image of a nonempty ordinary open. Hence S is extremally disconnected (closures of relative opens are traces of closures) and is an F-space.

The continuous bijection π restricted to S gives a Gδ diagonal. S is realcompact. For any t in K outside S take a clopen around t excluding the unique S point above π(t). Intersect it with inverse images of shrinking clopen neighbourhoods of π(t) to obtain decreasing clopens containing t whose intersection misses S.

On S the first index of nonmembership is a continuous real function diverging towards t. Embed S in K times the product of real lines by the inclusion and these functions. Its graph is closed by divergence at every omitted point and continuity at the others. Compact Hausdorff K itself embeds as a closed subspace of a cube.

Finally π⁻¹(D) in S is a closed discrete set of size c by the translates of [U]. The points above a countable dense subset of C are dense in S. In a separable normal space every subset of a closed discrete set is the trace of a regular open by separating it from the complementary subset. There are at most c regular opens, determined by the traces of the opens on a countable dense set via closure. This contradicts 2^c &gt; c. Hence even normality fails.

### C103

**Proposed construction.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Realcompact](../../../content/properties/realcompact.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Fix a free ultrafilter p on N. Give Y=N^{&lt;ω} basic neighbourhoods at t consisting of t and the full cones at children indexed by some P∈p. This is countable crowded zero-dimensional Hausdorff with clopen cones and clopen basic neighbourhoods. There is no convergent injective sequence, since the child indices of terms eventually in the limit's cone would have to converge to p, impossible by omitting a repeated index or splitting distinct indices in two.

Every compact subset is finite, since a countable compact Hausdorff space is first countable by separating a point from each other point and using compactness. Let B be the compact split interval and D a countable dense subset. Form X from B and clopen copies Y_{n,d}, for n∈N, d∈D. Basic opens at B are relatively open U in B together with all copies for n∈P and d∈U, P∈p.

This is Hausdorff with a clopen base, using clopen U. Projection onto N∪{p}, with B mapped to p and copies to n, is continuous, so compact sets meet only finitely many levels by the same sequence argument. Each level is clopen and a sum of copies and therefore contributes finitely many points to a compact set.

Every nonempty open meets a crowded copy in an infinite set, proving nowhere local compactness. B plus successive finite initial segments of its countable complement form a cofinal compact sequence, so choosing a member covering the nth compactum on turn n wins k-Rothberger. The space is Lindelöf Tychonoff, hence realcompact by the standard Lindelöf realcompactness theorem.

B has countable spread: in a discrete set the lower copies have disjoint left isolating intervals in the real projection, and the upper copies disjoint right ones, apart from endpoints. Yet no countable network exists on B, since each initial ray ending at a lower copy needs a different network member containing its endpoint. The countable complement of B preserves countable spread, and the subspace B precludes cosmicity.

### C116

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Almost P-space](../../../content/properties/almost-p-space.md) · [Small diagonal](../../../content/properties/small-diagonal.md)

Take the topological sum of N∪{p} with a free ultrafilter neighbourhood filter at p and of D∪{q} with D uncountable discrete and cocountable neighbourhoods at q. All other points are isolated. Both spaces have clopen bases, are Lindelöf and Tychonoff, hence their sum is realcompact. Every subspace in either summand has at most one nonisolated point, so a cover member there followed by singletons outside gives a disjoint open refinement, proving hereditary paracompactness also for the sum.

The first summand is extremally disconnected by the ultrafilter dichotomy and the second has all countable intersections of opens open, hence cozero sets clopen. Both give the F-space condition. The singleton p is Gδ with empty interior. Uncountably many disjoint ordered pairs from D have the property that every uncountable subfamily accumulates at (q,q), refuting small diagonal.

### E043

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Use the following one-column consequence of J. T. Moore’s oscillation theorem. There is c:[ω₁]²→2 such that given uncountably many pairwise disjoint increasing k-tuples a, an uncountable B⊂ω₁, and prescribed bits i_j, some a and β∈B above a satisfy c(a_j,β)=i_j for all j. Indeed use the sign of the real part of z_α raised to osc(α,β)+1, with the z_α rationally independent rotations.

For each tuple of rotations, Kronecker density and compactness of the torus give a finite length hitting the prescribed product of open semicircles from every initial phase. Thin to uncountably many tuples with the same length. Moore’s theorem gives a tuple and that many β in B for which all the oscillation counts advance by one at each step.

This yields the required bits. Use points x_β,y_β for β&lt;ω₁ and binary coordinates f_α, both values equal to c(α,β) for β&gt;α. Partition the rows into two unbounded sets. On the first, assign for every ξ unboundedly many rows α≥ξ on which, for β≤α, both values are the indicator of β=ξ. On the second choose a distinct row d(ξ)≥ξ for each ξ and set the values for β≤d(ξ) to zero except for a one on y_ξ.

Use zero for any remaining unspecified values. The coordinate topology is zero-dimensional Hausdorff and all countable sets are closed, since late indicator rows separate a point from any countable set of other indices and the row d separates twins. In addition give each pair a common distinct real label, make that real map continuous, and separate the two copies by making each copy clopen.

It is hereditarily Lindelöf. Otherwise there is a right-separated ω₁-sequence, with each term having a finite coordinate cylinder excluding all later terms, by choosing successively uncovered points of a subspace cover without countable subcover. Thin the supports to a Δ-system with common bits on the root and a fixed sequence of bits on the ordered petals.

The petals can be assumed nonempty since otherwise the same cylinder recurs. Thin further so each later point index is larger than all earlier supports, and later petals are above all earlier point indices, using disjointness of the petals. The coloring applied to these petals and the point indices of a disjoint uncountable subsequence (take petals only from the other subsequence) puts a later point inside an earlier cylinder, a contradiction.

In this argument first restrict to one copy and a common real basic interval in the witnessing neighbourhoods, so the later points also meet those extra conditions. Thus the space is ccc and every subspace is regular Lindelöf, hence realcompact by the Lindelöf realcompactness theorem. Compact sets are finite since a countably infinite subset is closed discrete.

For any diagonal neighbourhood take an open cover by sets whose squares it includes. Paracompactness (regular Lindelöf) gives an open star-refinement. The union of the squares of the refining sets composes with itself into the original relation, since two intersecting refining sets lie inside one original cover member.

The square contains a closed discrete uncountable subset {(x_β,y_β)}. Closedness follows by equality of real labels on the clopen product of the two copies, and row d(β) separates that pair from all others by requiring unequal bits. Consequently the square is not Lindelöf. If ω-Rothberger held, every ω-cover would have a countable ω-subcover by repetition.

Given an open cover of the square with no countable subcover, take the family of all open U whose square is finitely covered. These are proper and form an ω-cover by taking sufficiently small rectangles about all pairs in a finite set and intersecting the finitely many neighbourhoods at each point. A countable ω-subcover would produce a countable subcover of the square, impossible.

Related arguments include [E013](symmetry.md#e013), [E022](paths.md#e022), [E045](compacta.md#e045), [E078](star.md#e078).

### F009

**Proposed construction.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [strategically k-Rothberger](../../../content/properties/strategically-k-rothberger.md)

**Excluded**  [Has a basis of compact open sets](../../../content/properties/compact-open-basis.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

Take the Boolean group X of finite subsets of ω₁ under symmetric difference. Let I consist of sets of order type less than ω². It is an ideal, since if a union included ω successive infinite blocks then one of the two sets would meet infinitely many blocks infinitely, giving type at least ω². Basic neighbourhoods of x require agreement with x on a given member of I.

These are clopen, translations give transitivity, the cardinality is ℵ₁ and no point is isolated. For a sequence of nonempty finite sets converging to the empty set, each coordinate would eventually be absent. Thus one can choose a subsequence with distinct selected coordinates and thin to coordinates of type ω, contradicted by the neighbourhood avoiding those coordinates.

Translation and taking a subsequence prove sequential discreteness. Every compact set is finite. Otherwise take a countably infinite subset with countable union C of supports. The compact set intersected with the closed subspace of supports in C is still infinite compact and injects continuously into the metrizable cube on C, hence is homeomorphic to its image and supplies a forbidden sequence.

This also rules out a compact open base. To verify tightness suppose a family A of finite sets has no transversal in I. For each countable ordinal λ construct a countable subfamily B_λ of A with the following property. For each possible finite trace P on λ and each finite set E outside λ, if some member of A with trace P avoids E, so does some member of B_λ with that trace.

Indeed, for each P start by selecting one witness if possible, and repeatedly select witnesses for every finite E from the supports so far outside λ. After countably many stages arbitrary finite E can be intersected with this accumulated support, proving the property. Choose increasing ordinals λ_n with λ_{n+1} strictly above all supports of B_{λ_n}, and put δ=sup λ_n.

If H in I hit all these countable subfamilies, then for some n the part of H in [λ_n,δ) would have finite intersection with each bounded initial segment of δ. Otherwise recursively take ω successive infinite pieces of H below δ. Write E=H∩[λ_n,λ_{n+1}), finite. Some member of A avoids (H∩λ_n)∪E, so by the trace property some member of B_{λ_n} does as well, hence misses H altogether.

This contradiction gives countable tightness at zero, hence everywhere. For the strategy, on any finite power X^r with ordinary open covers one can strategically cover the subspace of tuples with total support size ≤m by one choice per inning. Induct on m. The first choice at the zero tuple leaves only tuples containing some coordinate from a fixed countable list of coordinate-position pairs.

For each such pair fix that entry to one by adding its singleton to a tuple of bound m−1. These continuous images of the previous space can be covered by splitting the remaining innings among them and using their pulled-back covers. The zero bound is trivial. Split the innings among all positive r and all m, applying these strategies to covers by rth powers of offered k-cover members. Pick a corresponding original member each time. This captures every finite tuple and hence every compact subset, using only the observed history.

## Proposed obstructions

### B028

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [strategically Menger](../../../content/properties/strategically-menger.md)

**Excluded**  [Countable chain condition](../../../content/properties/countable-chain-condition.md)

X is Tychonoff by realcompactness. Every nonisolated p is a Gδ point. Indeed every continuous real function on X minus p has a limit at p in the compact extended real line, as two distinct cluster values would give disjoint open sets both accumulating at p, impossible by extremal disconnectedness. Embed X minus p as a closed subspace of a product of real lines.

If all coordinate limits were finite they would specify a point of that subspace to which the punctured neighbourhood filter converges, impossible in Hausdorff X. A coordinate with infinite limit gives countably many open neighbourhoods of p intersecting in p. There are no infinite compact subsets. Otherwise choose countably many disjoint clopen sets meeting one, splitting repeatedly and retaining an infinite piece (clopens form a base by regularity and extremal disconnectedness).

A cluster point of representatives in the compact set has a countable local base there since it is Gδ. A subsequence would converge there, but the unions of alternate corresponding clopens are disjoint opens whose closures then meet. Now fix a winning strategy. For each finite history h of covers take K_h the intersection, over possible next covers, of closures of the unions of the finite responses.

This closed set is compact, since any open cover of X can first be refined by opens with closures subordinate to the cover, and the response then covers K_h by finitely many of the original sets. Thus K_h is finite and Gδ. X is Lindelöf by repeating a cover, so X minus K_h is Lindelöf as a countable union of closed sets.

Choose countably many next covers whose corresponding complements of the closed response unions cover that difference. Starting from the empty history this gives a countably branching tree. A point outside all its K_h would allow a play down the tree missing it throughout. Hence X is countable, contradicting failure of the countable chain condition.

### D022

**Proposed obstruction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Realcompactness gives Tychonoff separation. If K were infinite compact, choose points x_n with pairwise disjoint open neighborhoods in X by repeatedly splitting an open set meeting K infinitely, or separating isolated points of an infinite relatively discrete open part (one can inductively keep an open set meeting K infinitely by fixing a nonisolated point of K and splitting off another point at each step).

Put L = closure of those points, a compact subspace of K. Every partition of the points into two parts has disjoint closures by extremal disconnectedness applied to the corresponding unions of neighborhoods. Hence no subsequence converges, by splitting its terms alternately. Take an accumulation point p in L outside the sequence.

L minus p is separable and paracompact by hypothesis, hence Lindelöf since any locally finite open refinement is countable. By compact Hausdorff regularity, countably many open sets with closures avoiding p cover L minus p. Thus p is Gδ and has a countable neighborhood base in compact L, giving a convergent subsequence, a contradiction.

All compact sets are finite. Encode each nonempty covering compact K by the binary sequence of network members containing K. If coded sets not contained in K have codes converging to that of K, take an outside point from each. They are eventually in every neighborhood of K by the network condition. Each outside point is excluded eventually by Hausdorffness.

Pass to distinct points and then to an infinite subsequence in one of pairwise disjoint neighborhoods of the finitely many members of K. Shrinking that one neighborhood shows convergence to its center, impossible since there is no infinite compact set. Thus each code has a neighborhood over which all covering sets are contained in a fixed finite set. A countable subcover of the codes proves X countable and locally countable.

### E100

**Proposed obstruction.**

**Required**  [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Menger](../../../content/properties/menger.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [Ordinal space](../../../content/properties/ordinal-space.md)

Menger implies Lindelöf by repeating a cover. If a point is nonisolated there is a connected open neighbourhood containing two different points. Realcompactness gives a continuous function f to R taking different values there, by a coordinate of the embedding. Choose a Cantor set C strictly between these two values.

For every t in C the boundary of {f&lt;t} meets the connected neighbourhood, since it meets both the open set and the exterior. Let A be the union of those boundaries. It is uncountable, since the t-boundary has value t. Yet A is nowhere dense. Any nonempty open subset of its closure would contain a nonempty connected open V, and f(V) ⊂ C would be a singleton.

On such a V no point belongs to any of the boundaries, contradicting V ⊂ closure A. Nodec makes A and all its subsets closed, giving an uncountable closed discrete set in a Lindelöf space. Thus X is discrete and countable, hence an ordinal space (finite or ω).

## Partial results and failed approaches

### A120

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md) · [Realcompact](../../../content/properties/realcompact.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

A Lindelöf P-space cannot work: taking intersections along the sequence of covers about each finite subset gives open sets, and a countable ω-subfamily allows one selection per inning. More generally for the given realcompact, basically disconnected space the topology has a clopen base by closing cozero neighborhoods.

Since ω-Lindelöf implies Lindelöf, countable clopen approximations to covers and metric images seem relevant. A large compact Stone space of a complete Boolean algebra is basically disconnected and can map onto Cantor space to obstruct ω-Rothberger, but large compact extremally disconnected spaces have nonclosed countably compact subspaces (deleting a point leaves a countably compact subspace, since there are no injective convergent sequences). I cannot retain ω-Lindelöfness and a sufficiently large metric image on a strongly KC subspace.

### B111

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Locally metrizable](../../../content/properties/locally-metrizable.md)

**Excluded**  [Metrizable](../../../content/properties/metrizable.md)

Local metrizability gives T₁ and collectionwise normality gives normality and hence Hausdorff separation here. Paracompactness would force metrizability by the local metrization theorem. The usual nonparacompact long-manifold construction fails hereditary realcompactness because it contains a closed copy of ω₁.

This is countably compact noncompact and cannot be realcompact, since every coordinate in a real product would be bounded there, forcing a closed image in a product of compact intervals to be compact. I cannot deduce paracompactness from the absence of such subspaces and the local path assumptions, or find a different nonmetrizable mechanism.

### C054

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Realcompact](../../../content/properties/realcompact.md) · [Star-Lindelöf](../../../content/properties/star-lindelof.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

A promising source of extremally disconnected spaces is a dense subspace of the Stone space of regular opens of a separable compactum. A countable dense set gives star-Lindelöfness. But a discrete subspace of uncountable size off the dense set prevents hereditary collectionwise normality: adjoining the dense set makes it closed discrete if the dense set is isolated, and disjoint open expansions are then impossible. I have not produced a realcompact example avoiding this obstruction while still violating Lindelöfness of the countable power.

### C090

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. We can also ensure the projection to the first ω bits is injective.

At stages α ≥ ω avoid the countably many earlier projected values using dense open requirements, and at the first ω stages give distinct tails consistently with the finite earlier coordinates, reserving the marker coordinates above ω. The projected set meets every positive closed subset of Cantor space because the corresponding positive algebra element is prescribed.

It therefore has full outer measure and is not Rothberger by covers of arbitrarily small summable total chosen measure. Extremal disconnectedness implies basic disconnectedness. Every subspace is Lindelöf Tychonoff and therefore realcompact. Any two disjoint closed sets can be separated by a clopen using normality and extremal disconnectedness, giving empty partitions.

Compact subsets are finite because every countable subset is closed discrete. If X were k-Rothberger its finite images of compacta would allow selection from finite-set covers. More directly, take in the projected space the nth cover by all open sets of measure below 2^{−n−2}, pull it back, and note that each finite subset lies in one such proper set while a selection cannot cover the projection.

Related arguments include [C001](category.md#c001), [C021](category.md#c021), [C040](selection.md#c040), [C102](dense.md#c102), [C114](f-spaces.md#c114).

### C094

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Star-Lindelöf](../../../content/properties/star-lindelof.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Hereditary realcompactness gives Tychonoff, and hereditary collectionwise normality gives hereditary normality. An infinite compact subspace would contain βN using disjoint open neighbourhoods of a sequence and extremal disconnectedness for every complementary split. That contradicts hereditary normality by the almost-disjoint family closed-discrete obstruction in a separable subspace of βN.

Thus k-Rothberger reduces to omega-Rothberger. Countable spaces satisfy this trivially, whereas an uncountable discrete sum violates star-Lindelöf. I cannot obtain an uncountable example with the necessary covering balance.

### D040

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

In a Tychonoff ccc space basic disconnectedness gives extremal disconnectedness, by taking a maximal pairwise disjoint family of nonempty cozero sets inside an open set. Their countable union is cozero and dense there. A compact example such as βℕ would fail hereditary collectionwise normality: it contains an uncountable relatively discrete family of free ultrafilters chosen on almost disjoint subsets of ℕ, and adjoining the dense isolated integers gives a separable subspace with this family closed discrete.

I cannot keep hereditary collectionwise normality and realcompactness while finding an ω-cover whose lower-limit closure omits the space.

### D047

**Partial result or failed approach.**

**Required**  [Baire](../../../content/properties/baire.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

I have a construction under CH using the Stone space S of the atomless Cantor probability algebra of Borel sets modulo null sets. S is compact Hausdorff and extremally disconnected by completeness of the algebra. Over each Cantor point x choose an ultrafilter p_x containing every measurable set with density one there along the basic cylinders.

This is possible by finite intersections. The cylinder coordinates give a continuous map returning x. Use CH to select distinct x_α, α&lt;ω₁, meeting each positive Borel set in uncountably many density-one points, with every Borel null set in a finite power avoided by all tuples of distinct x_α from a sufficiently late tail.

Indeed enumerate the null constraints in ω₁ steps and the positive sets with cofinal repetitions. When activating a constraint also activate all permutations and recursively the null sets of prefixes with positive-measure sections, by Fubini. At each step avoid the countably many forbidden null sections for distinct previously selected entries since activation. Prefix avoidance ensures nullity, and the density theorem leaves a choice in the prescribed positive set.

The resulting X={p_{x_α}} is dense in S by the positive-set condition, hence extremally disconnected since disjoint open traces lift to disjoint opens in S. Every nowhere dense subset of X is countable: take a maximal disjoint family of clopens away from its closure in S. The family is countable by positive measures, and its join is 1 by density.

Almost every Cantor point has density one in some representative, so only countably many chosen points can be missed. Similarly any open cover can be thinned to a countable one by first taking clopens of dense union and covering the countable remainder. The same works on open subspaces, yielding hereditary Lindelöfness, perfect normality by regularity, and hereditary realcompactness.

The space is Baire and crowded because every nonempty open is uncountable. The disjoint clopen closures for disjoint cozero sets give the zero-set F condition. It is nonseparable, since any countable list of ultrafilters can be covered by clopens with total measure below 1/2 and the complement of their join still meets X.

Thus the condition about pairs of countable dense sets holds vacuously. The continuous injection into Cantor space makes compact subsets metrizable and hence finite since extremal disconnectedness precludes injective convergent sequences. Finite powers are Lindelöf by induction. Given a cover by basic rectangles, take a countable subfamily whose union B of corresponding measurable rectangles downstairs attains the supremum of finite union measures.

Every cover rectangle lies in B modulo null sets. For a chosen tuple upstairs in a rectangle the coordinates need not be density-one points of its factors, but the associated product ultrafilter information can fall on exceptional boundary points of that particular rectangle, which varies with the tuple. I cannot justify reducing all such exceptions to a single null set. Thus the one-dimensional argument leaves a gap for k-Lindelöfness, which here requires countable subcovers covering all finite subsets, in addition to requiring CH.

Related arguments include [D057](selection.md#d057), [D108](f-spaces.md#d108).

### D075

**Partial result or failed approach.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Realcompact](../../../content/properties/realcompact.md) · [σ-discrete](../../../content/properties/sigma-discrete.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Realcompactness gives regular Hausdorff separation, and k-Menger implies Lindelöf by using the finite unions of an open cover with no finite subcover. An uncountable discrete layer is necessary, as a countable space has a countable network. If the discrete layers were closed, Lindelöfness would make each countable. The one-point Lindelöfization construction keeps a large nonclosed discrete layer but loses Gδ at the added point. I cannot replace it with enough Gδ points while maintaining k-Menger.

### E049

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [F-space](../../../content/properties/f-space.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

Realcompactness gives Tychonoff. In a ccc F-space two disjoint opens have disjoint closures: in each take a maximal disjoint family of nonempty cozero subsets. These families are countable, so their dense unions in the respective opens are disjoint cozeros. Hence the space is extremally disconnected. It has a clopen base, and Lindelöfness would therefore give ultraparacompactness. Collectionwise normality and ccc also force countable extent. I could not decide if realcompactness forces Lindelöfness in this particular class or exhibit a counterexample.

### F035

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

Hereditary realcompactness excludes infinite compact subsets in this F-space. An infinite compact subset would contain a sequence of points with disjoint cozero neighbourhoods. Alternating unions and more generally arbitrary disjoint index unions have disjoint closures. Thus the compact closure of those points is βℕ.

This contains a non-realcompact subspace, for example βℕ minus a nonprincipal ultrafilter, countably compact since βℕ has no injective convergent sequence, but noncompact. So k-covers reduce to ω-covers. I cannot decide whether the resulting finite-selection property can fall short of single selection under hereditary realcompactness and the cozero separation condition. The usual metric Menger examples have converging sequences, excluded here by alternating cozero sets.

### F058

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Hereditary realcompactness gives Tychonoff separation. In such a space any nonisolated point with a countable neighborhood base yields a convergent injective sequence and an infinite compact subset. Thus first countability would force discreteness and the square assumption would give countability, contradicting the π-weight requirement. The given Gδ points only yield countably many neighborhoods with singleton intersection. I cannot force them to be a local base by the strong Choquet strategy or Lindelöfness of the square.

### F061

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

In a regular space almost hereditary Lindelöfness implies hereditary Lindelöfness by applying it to all open neighborhoods with closure contained in a member of the given family. Since local countable networks and Lindelöfness together would give a global countable network, the example must actually fail Lindelöfness.

Realcompactness rules out using a noncompact countably compact space: the coordinate images would be compact and the closed embedding would make the space compact. Countable extent does not itself give countable compactness. I cannot construct the required non-Lindelöf realcompact space with local countable networks and no convergent injective sequences.

### O051

**Partial result or failed approach.**

**Required**  [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Locally connected](../../../content/properties/locally-connected.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Lindelöf Tychonoff spaces have compact closures of relatively compact pieces. Here even an infinite compact subspace is impossible. Removing a point of it leaves a countably compact subspace by sequential discreteness, and hereditary realcompactness makes this subspace compact, so every point of the original compactum would be isolated. Thus a witness needs a nontrivial locally connected Lindelöf Tychonoff space without any infinite compactum. Countable-deletion topologies lose regularity and my regular examples are zero-dimensional.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
