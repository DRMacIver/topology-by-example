# Stars, kernels and refinements

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Several attempts choose points from a discrete set or capture a subfamily of an open cover by a star. The order in which points and covers are chosen matters.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O019

**Example.** [Lean term for this direction](../terms/o016.md#o019).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Shrinking](../../../content/properties/shrinking.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Countable spread](../../../content/properties/countable-spread.md)

Here is a clopen refinement construction. Write λ=2^c. Take a set X in Cantor space containing a distinguished subset D of size c and a reserve R=X minus D. On R choose λ binary functions b_i such that inside every nonempty basic Cantor cylinder each finite bit pattern is realized. For example place c reserve points in every cylinder, disjointly across the countable list of cylinders and leaving c points for D.

In each batch label the points by the finite tables (F,H) with F a finite subset of a fixed set of size c and H a collection of subsets of F. Index the bits by all subsets B of that fixed set, giving value one when B∩F lies in H. F can distinguish any finitely many different indices. Set the bits arbitrarily on D.

Start with the subspace topology. Add clopens by recursion, maintaining that each nonempty open contains the reserve points satisfying some nonempty basic Cantor cylinder and some finite pattern of used bits, with every such test nonempty. This implies ccc, since disjoint opens give incompatible finite conditions in the cube on countably many Cantor coordinates and λ bit coordinates, and the Δ-system lemma excludes uncountably many pairwise incompatible ones.

To make D relatively discrete first add one clopen per d in D whose trace there is {d}, with value elsewhere a fresh bit. This preserves the condition by taking the matching bit on the reserve. Two other kinds of steps suffice. First, for two disjoint open sets that are each countable unions of basic clopens, declare the closure of the first in the current topology clopen.

It misses the second, and the condition persists since any old open meeting this closure meets the first open, while the complement is already open. Second, given a current open cover O_j with at most c indices, allocate a fresh bit for each index and give each point x membership in W_j precisely for the indices with x∈O_j and bit one, except that if it obtains no memberships, assign it one arbitrary eligible index.

Declare all W_j clopen simultaneously. These cover and lie inside the corresponding opens. To check preservation, take a witness x in an old open with finitely many new positive and negative membership requirements. Pick an actual assigned index k of x. Restrict the old open further by the O_j for the positive indices and by O_k.

It is still nonempty. Use its reserve test and prescribe the new bits one for the positive indices and k, zero for the negative indices. Every reserve point in this test witnesses the requirements, since the fallback is unnecessary. At limits the condition holds by finite basic intersections. For clarity on bookkeeping, use c⁺ successive rounds.

In each round handle every pair as in the first step from the start of the round, and every cover of at most c opens that are each unions of at most c basic clopens from the start of the round. There are at most λ requests per round since the base remains of size at most λ and λ^c=λ. Reserve disjoint pools of λ bits per round, and enough distinct bits for all requests within it.

Every at-most-c-sized collection of final basic clopens occurs by the start of some round by cofinality. Any final cover can be reduced by picking a basic clopen at each point inside a chosen member, and grouping these by the chosen members. The corresponding step gives a clopen shrinking, extended by empties.

Any two disjoint final opens contain dense-in-them countable unions of basic clopens by ccc and maximal disjoint families. The corresponding pair step separated these unions by a clopen, so also their final closures are disjoint. Thus X is extremally disconnected, in particular basically disconnected. The initial Cantor injection supplies a Gδ diagonal, D supplies uncountable spread, and ccc gives weak Lindelöfness by taking maximal disjoint nonempty open refinements and their containing cover members.

**Informal check**

The finite tables realize all finite bit patterns in any cylinder. The reserve invariant survives adjoining a closure since every old open meeting it meets the original open. For a cover step, choosing an assigned positive index, even when no positive condition was requested, prevents fallback and preserves all negative requirements.

Finite tests give ccc by the Δ-system lemma. The number of requests and the cofinality of the rounds suffice to capture both the reduced covers and the two countable dense subunions in disjoint opens. Permanently clopen separators then give open closures, and the clopen assignments shrink every cover. The initial injection gives the diagonal, the special clopens isolate an uncountable subspace, and ccc gives a countable dense subunion. The recursion is non-immediate.

### O107

**Example.** [Lean term for this direction](../terms/o092.md#o107).

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

I construct a hereditarily Lindelöf nonseparable real vector subspace L of the product of omega_1 real lines. Use Moore's oscillation theorem for uncountable families of disjoint finite blocks of fixed respective lengths: given N there are an earlier block a in the first family and later blocks b_m in the second, m&lt;N, for which osc(alpha,b_m(j))=osc(alpha,b_0(j))+m for every alpha in a and all positions j.

Choose r_alpha rationally independent together with one and distinct p_beta in (1,2). On the circle punctured at zero use f_p(t)=sin(1/t)/t^p for representatives 0&lt;t&lt;1. Define v_beta(alpha) to be zero for alpha at least beta, and f_{p_beta} of the fractional part of r_alpha times (osc(alpha,beta)+1) otherwise.

Take L to be their real linear span. Every countable subset vanishes beyond some countable index, whereas the vectors have nonzero values unboundedly far out (for each alpha, multiples of r_alpha in a long oscillation progression visit an open subinterval with sine nonzero). Thus L is nonseparable. To see hereditary Lindelöfness, suppose a sequence of length omega_1 is right separated by finite-coordinate boxes missing all later points.

Write the points as finite combinations with nonzero coefficients. Thin to delta systems for both the supports of the combinations and the tested coordinates, with common respective sizes and fixed rational open test intervals by position on roots and petals. Root tests then hold at all points. Empty coordinate petals are impossible, as are empty combination petals by second countability on a fixed finite span.

Thin to coordinate petals beyond all root indices, and to both kinds of petals in successive disjoint ordinal intervals. For the ordered combination petals, further thin to coefficients in fixed compact intervals away from zero and exponents in pairwise disjoint compact subintervals of (1,2), by countably many choices.

Fix a coordinate petal a. For arbitrary allowed coefficients c_j and exponents p_j and arbitrary circle phases d_{alpha,j}, the function of s given by the sum over j of c_j f_{p_j}(s+d_{alpha,j}) hits the target open interval for coordinate alpha away from its singularities. Indeed approach the singularity of the term with largest exponent from the positive side.

All coincident lower-exponent terms are negligible alongside its alternating unbounded peaks and the other terms are bounded, so use continuity between peaks. Choose such shifts independently at each coordinate. By Kronecker the simultaneous shifts m r_alpha modulo one hit the resulting open set. Since satisfaction off the singularities is open in all phases, exponents and coefficients, compactness of their parameter product gives a finite bound m&lt;N uniform over them, for this petal.

Thin to uncountably many with common N. Apply the oscillation theorem to coordinate petals and combination petals at disjoint alternating sequence positions. Their separation in successive ordinal intervals ensures the chosen combination petals come later. To allow coefficients and exponents to vary with the chosen later block, first strengthen the uniform bound observation: for this fixed petal and each phase and parameter tuple choose a product neighbourhood of phases and parameter tuple on which one m works.

A finite such cover has a positive Lebesgue number. Thin the earlier petals also to a common positive lower bound for this number, then thin the combination family to parameter diameter smaller than that bound. With initial phases r_alpha times (osc(alpha,b_0(j))+1), the entire finite list of parameter tuples at those same initial phases then lies in one such product, and its m works for the actual m-th block by the progression.

The root terms of the linear combination vanish on a. Thus a later point lies in the earlier box, impossible. This proves the claim. Take X to be L times a two-point indiscrete space. Opens and closed sets pull back from L, giving ccc and perfect normality because regular hereditary Lindelöf spaces are perfectly normal.

Nonseparability makes countable dense homogeneity vacuous. The product contracts and is rationally acyclic. Basic convex finite-coordinate cylinders in L admit supported homeomorphisms moving any two points therein. Split L continuously as the kernel of the tested projection times its finite-dimensional image by choosing a linear section.

In the image move the projected points by a homeomorphism supported in the open convex box (use small ball moves along a segment), then translate the kernel by the required difference multiplied by a continuous bump in the box equal to one at the target. This also works for a zero-dimensional image. Lift to X and freely permute the two points of a target fibre, obtaining strong local homogeneity. No nonempty closed set is discrete since it contains an indiscrete pair, so the D-space condition fails.

**Informal check**

Moore's simultaneous finite-block progression applies after thinning the two petal families. The greatest differing exponent dominates along alternating peaks at the chosen singularity, allowing prescribed intervals by continuity. Rational independence handles the simultaneous coordinates. The finite product cover and uniform Lebesgue number after thinning correctly control coefficients and powers that vary with the later block.

Thus no uncountable right-separated sequence exists. For nonseparability the parenthetical “for each alpha” is too strong for the cited theorem, which chooses its earlier block. Only unboundedly many coordinates are needed, and the stated uniform return-bound thinning applied to singleton petals in any uncountable tail gives exactly this.

Thus the excess quantifier is inessential. Hereditary Lindelöfness and regularity yield ccc and perfect normality, preserved by indiscrete doubling. Nonseparability makes the countable dense condition vacuous. Contraction gives rational acyclicity, finite projection splitting and a supported translation give the required local moves, and no nonempty closed set can be discrete. This relies on a substantial theorem and construction.

## Proposed constructions

### A005

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

**Excluded**  [Menger](../../../content/properties/menger.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

In Z take a symmetric set P such that P and its complement both contain arbitrarily long intervals, for example by alternating blocks of increasing lengths in the absolute value. Generate a topology by translates of P. Each finite intersection of translates is nonempty, and no finite family of translates covers, by the two interval properties.

This space is hyperconnected and second countable. Take its countable power times a two-point indiscrete space. It is still second countable (hence hereditarily Lindelöf) and hyperconnected by finite-coordinate boxes. Every real-valued continuous function is constant, implying basic disconnectedness.

Coordinatewise reflections z↦a+b−z and the suitable permutation of the indiscrete factor interchange any two given points. At inning n cover by the translates in coordinate n. Any finite selections miss a point chosen coordinatewise, proving failure of Menger. Every nonempty closed subset contains both points of an indiscrete fibre and cannot be discrete, so D fails.

### B003

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md)

Write E for the finite subsets of an index set I of size continuum. The topology that can specify the trace on any countable subset of I is Lindelöf, also on finite powers by using disjoint copies of I. Indeed start with countably many indices and at each step for each finite subset of the indices so far choose a basic covering neighbourhood and add its countable coordinates.

After omega steps every finite set has the same trace on the final indices as a finite subset treated at some stage, and is covered. Use a coarser topology on E as follows. Enumerate all pairs (C,S) where C is countable in I and S is finite in C, in continuum many stages. For each choose a fresh t outside C and all earlier used coordinates including all earlier C.

Take as binary coordinates the functions 1[E intersect C = S] XOR 1[t in E], evaluated at the variable finite subset. Every finite pattern is realized by successively setting the corresponding fresh bits in order. The image is dense in a binary cube, thus ccc by the finite delta-system lemma. Every countable set is closed since one can take C to contain all its supports and the support S of an outside point and use the corresponding coordinate.

This also separates points, so the induced topology is zero-dimensional Hausdorff, nonseparable and anticompact. Take its disjoint sum with a two-point indiscrete space. This destroys Hausdorffness, preserves ccc and anticompactness, and countable dense homogeneity holds vacuously. The first summand is regular Lindelöf hence paracompact Hausdorff and shrinking.

The finite indiscrete summand has shrinking trivially, and the property holds componentwise. All finite powers are Lindelöf by the coarser topology observation and finite sums with indiscrete factors. Applying this to the powers of members of any k-cover gives countable selections covering all finite powers, which suffice since all compact subsets are finite.

### B053

**Proposed construction.**

**Required**  [Cardinality equal to $2^{\mathfrak c}$](../../../content/properties/cardinality-2-to-c.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Shrinking](../../../content/properties/shrinking.md)

Take the topological sum of the real continuous functions on [0,1] with the pointwise topology, the countably infinite chain ℕ with the initial segment topology and an indiscrete space of size 2^c. The function space has a countable network since the finer uniform topology has a countable base by polynomial approximation.

Hence all its subspaces are separable and Lindelöf, and as regular Hausdorff spaces are normal. A discrete family is countable by separability, and a countable discrete closed family in a normal Hausdorff space can be expanded disjointly by successively shrinking neighbourhoods with closures missing the other members and previous closures.

Both other summands have at most one nonempty member in any discrete family in any subspace. This verifies hereditary collectionwise normality and hereditary separability for the sum. The function space has size at most continuum, and has no countable π-base since a countable family of basic nonempty pointwise cylinders mentions only countably many coordinates.

At a different coordinate an open bound contains none of those cylinders by finite interpolation. Any countable π-base could have been shrunk to such cylinders. The chain’s subspaces have a least point when nonempty, lying in every nonempty open set, giving the same hereditary properties. Cover it by finite initial segments and add the other summands to the cover. On the chain no nonempty open has closure contained in a finite segment. Thus there is no shrinking.

### B057

**Proposed construction.**

**Required**  [Has a separable metrizable compression](../../../content/properties/separable-compression.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Cozero complemented](../../../content/properties/cozero-complemented.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Use a countable rooted tree Y in which each internal vertex has children indexed by the positive integers, even indices continuing as internal vertices and odd indices terminal. A set of nodes is open when at each included internal node the omitted indices have finite sum of reciprocals. This gives a clopen base by retaining at a given node just the descendants reached entirely within an open set.

These retained subtrees are open and their complements are open since an outside vertex loses at most one child. Adjoin the set D of infinite branches as isolated points. For each open U in Y let D(U) be branches with all sufficiently late prefixes in U. Use basic sets U union (D(U) minus C) for arbitrary countable C⊆D, and isolated singletons in D.

This is a base by the intersection rule and these sets are clopen for clopen U, using D(Y minus U) at outside nodes. Ordinary prefix cylinders of finite or infinite strings and their complements are open. Thus there is a coarser separable metric topology by coding a finite string with a trailing infinite block of zeros in ℕ^ℕ.

Every cover admits a countable clopen refinement covering Y by taking one basic clopen per node, and these can be disjointified by subtracting predecessors. The remainder consists of isolated points, so adding their singletons gives a disjoint open cover. Grouping pieces according to original cover members gives a clopen shrinking.

No injective sequence tends to a node. Branch terms can be excluded countably at a time, and node terms would have to stay eventually in its cone but eventually avoid each individual child cone. One can delete infinitely many visited child cones with summable reciprocals. Terminal vertices are countably many clopen singletons, hence their union is cozero, and its closure is exactly Y.

A disjoint cozero giving a dense union would have to equal D since all branches are isolated. But every countable family of opens O_n containing Y has an infinite branch in its intersection. For each n and node s choose a basic neighbourhood therein with node trace U_{n,s} and countable exceptions. Enumerate the union of all exception lists.

Starting at the root, at step n add U_{n,s} for the current node s to a finite list of requirements and extend by one internal child still in all the listed opens, avoiding the nth exceptional branch. Infinitely many internal children remain since the even reciprocals have divergent sum. The resulting branch is eventually in every chosen trace and avoids all exceptions. Thus Y is not Gδ and D cannot be cozero.

### B065

**Proposed construction.**

**Required**  [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Let T be the metric realization of the rooted binary tree with unit edges. Choose for each α&lt;ω₁ a distinct binary ray b_α and a set A_α of vertices consisting of one tail of each b_ξ for ξ≤α. Require the tails within A_α to be disjoint with no edges between distinct tails, and their total vertex weight (weight 2 to the minus depth) finite.

For α&lt;β the tails of old rays in A_β must agree with those in A_α except on finitely many vertices in total. Here is the recursion. At a countable limit first combine older families using a strictly increasing cofinal sequence of stages. Start with the first family, then add rays new at the next listed stage with their tails from that stage.

At each step the previously included tails differ only finitely from their counterparts there, so only finitely many intersections or adjacencies arise by local finiteness. Trim finitely many new tails to remove these and trim finitely many further to make the new block's weight at most 2 to the minus block number.

This preserves coherence at each listed stage, hence all earlier stages. At every stage add a fresh ray avoiding the assembled tails and their immediate neighbours eventually. Their vertex weight is finite by bounded degree and comparable weights, so almost every random fair binary ray visits them only finitely often by summability. Trim the new ray accordingly. This also handles zero and successors.

Adjoin a point x_α for each ray. Keep T open and use basic neighbourhoods at x_α consisting of points x_ξ for β&lt;ξ≤α together with open metric r-neighbourhoods in T of the vertices of A_α minus A_β minus a finite set, where 1/2&lt;r&lt;1. Allow no lower bound, omitting A_β then. Coherence gives the base conditions since bands for smaller upper endpoints inside the ordinal interval are contained modulo finite in the larger band.

The closed remainder is [0,ω₁) with its usual topology. Disjoint ordinal bands have no intersections or adjacency of their vertex sets after finite deletions, by comparing both with the tails in the larger stage. This separates distinct remainder points, and bounded parts of T are avoided by finite deletions.

The space is regular by decreasing r inside a basic neighbourhood, keeping the same ordinal band (clopen on the remainder), and using the same separation for outside ordinals. For normality, of two disjoint closed sets at least one has bounded remainder trace since two closed unbounded subsets of ω₁ meet.

That trace is compact, so cover it by finitely many opens with closures missing the other closed set. What remains of the first closed set is closed in X and lies inside T. Thicken each of its points in T by an open radius less than 1/(1+distance to root) and less than half the distance to the other set's trace in T (ignore an empty trace).

The closure misses that trace by the distance inequality, and misses every remainder point since a basic neighbourhood missing the unthickened set can have its radius reduced by a positive amount and finitely many bounded vertices deleted. Combining the opens proves normality. The closed remainder precludes the D property. It is countably compact noncompact, hence not D since a closed discrete kernel would be finite. Closed subspaces inherit D by extending their assignments to ambient opens and assigning the complement outside.

The vertices and rational edge points form a countable dispersion set. After deleting them every remaining tree point has arbitrarily small clopen intervals in the subspace cut out by rational endpoints (bounded closed intervals are closed in X), and the remainder is totally disconnected. Every b_α extends to an arc ending at x_α by coherence, so X is path connected.

For acyclicity consider any finite collection of singular simplices. Their compact image union meets the closed remainder in a bounded set, say through α. Use the basic open U for that whole initial segment with vertex set A_α and radius 3/4. On U map each point of a tail's metric neighbourhood to that tail's ordinal and each remainder point to its own ordinal in [0,α].

The metric neighbourhoods are disjoint, and the map is continuous at the remainder by coherence of all earlier bands after finite deletions. The complement of U in the image union is compact in T and hence bounded. Cover the simplex domains by connected relatively open sets mapping into U or a bounded open part of T, and pass to finite subcovers.

Each connected piece mapping to U uses a single ordinal, so all the images lie in a bounded finite tree together with finitely many specified rays, their endpoints and adjacent edges. Enlarge the finite tree to a full finite initial tree past the branching of these rays. Collapse the extra side edges along each ray linearly to the ray, fixing the tree and rays.

This deformation is continuous also at the added endpoints since there the relative neighbourhoods can be taken as a tail with initial segments of the side edges of uniform radius r, preserved by the collapse (coherence and separation from the finitely many other rays give this base). The resulting finite tree with finitely many attached closed arcs is contractible. Thus every singular cycle in positive degree bounds within such a contractible subspace, giving the required rational acyclicity.

### E078

**Proposed construction.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Use the following one-column consequence of J. T. Moore’s oscillation theorem. There is c:[ω₁]²→2 such that given uncountably many pairwise disjoint increasing k-tuples a, an uncountable B⊂ω₁, and prescribed bits i_j, some a and β∈B above a satisfy c(a_j,β)=i_j for all j. Indeed use the sign of the real part of z_α raised to osc(α,β)+1, with the z_α rationally independent rotations.

For each tuple of rotations, Kronecker density and compactness of the torus give a finite length hitting the prescribed product of open semicircles from every initial phase. Thin to uncountably many tuples with the same length. Moore’s theorem gives a tuple and that many β in B for which all the oscillation counts advance by one at each step.

This yields the required bits. On X=ω₁ use binary coordinates f_α with f_α(β)=c(α,β) for β&gt;α. Assign the values on β≤α so that for every ξ there are unboundedly many α≥ξ with f_α on [0,α] the indicator of ξ, using disjoint unbounded sets of rows. Give X the topology generated by these coordinates. Every countable set is closed, since a sufficiently late indicator row separates any external point from it.

This also gives a zero-dimensional Hausdorff space. It is hereditarily Lindelöf. Otherwise there is a right-separated ω₁-sequence, with each term having a finite coordinate cylinder excluding all later terms, by choosing successively uncovered points of a subspace cover without countable subcover. Thin the supports to a Δ-system with common bits on the root and a fixed sequence of bits on the ordered petals.

The petals can be assumed nonempty since otherwise the same cylinder recurs. Thin further so each later point index is larger than all earlier supports, and later petals are above all earlier point indices, using disjointness of the petals. The coloring applied to these petals and the point indices of a disjoint uncountable subsequence (take petals only from the other subsequence) puts a later point inside an earlier cylinder, a contradiction.

Take Y=X×I with I the indiscrete two-point space. All opens are pulled back from X. Every subspace is the inverse image, within that subspace, of its projection in this sense, so hereditary Lindelöfness and hereditary normality follow from the corresponding properties of X (all its subspaces are regular Lindelöf).

Any convergent sequence projects to one eventually constant, since every countable subspace of X is discrete. The fibres are finite, ruling out injective convergent sequences. No countable subset is dense, since its projection is countable closed and proper, so countable dense homogeneity is vacuous. Nonempty closed subsets contain entire indistinguishable pairs, hence none is discrete and no neighbourhood assignment admits a closed discrete kernel.

Related arguments include [E013](symmetry.md#e013), [E022](paths.md#e022), [E043](remainders.md#e043), [E045](compacta.md#e045).

### F027

**Proposed construction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Has a σ-locally finite $\pi$-base](../../../content/properties/sigma-locally-finite-pi-base.md)

**Excluded**  [$k_2$-space](../../../content/properties/k2-space.md) · [Submetacompact](../../../content/properties/submetacompact.md)

Take ω₁×(ω+1) with its order-product topology refined by making all points of finite second coordinate isolated. This Hausdorff space is locally countable, and the isolated singletons form a π-base locally finite at each fixed finite level. It is hereditarily normal. In any subspace, traces of two disjoint relatively closed sets on the top level are separated as subsets of the ordered space ω₁, hence have disjoint open expansions there by hereditary normality of ordered spaces.

Around the top points take neighbourhoods projecting inside the respective expansions and avoiding the opposite closed set. Then add the isolated members on each side. The closed top copy of ω₁ is not submetacompact. For its cover by bounded open initial segments, any open refinement covering ω₁ has, at every nonzero limit λ, a member containing (f(λ),λ] for some f(λ)&lt;λ.

By pressing down, on an unbounded set of λ this lower bound is fixed. Every ordinal above the bound is in infinitely many distinct such members since they are bounded. Countably many refining covers still leave a tail where every one has infinite multiplicity. Submetacompactness passes to closed subspaces by adjoining the open complement to an extended cover and restricting refinements.

Finally take the disjoint sum with a countable space consisting of isolated naturals and one point with a free ultrafilter for its neighbourhood traces on the naturals. It is hereditarily normal Hausdorff (at most one nonisolated point), with countable network and countable π-base, preserving the local and π-base requirements.

It has only finite compact subsets, since each infinite set of naturals has an infinite subset outside the ultrafilter, closed discrete even in the whole summand. The naturals are not closed there but pull back to closed sets under every map from a compact Hausdorff space to the sum. Indeed the preimage of this summand is clopen compact and its image in the summand is finite Hausdorff. This witnesses failure of k₂.

### F073

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Projectively Menger](../../../content/properties/projectively-menger.md)

Use Baire space Z=N^N and refine its topology. At each x choose disjoint ordinary clopen cylinders J_n tending to but avoiding x. In each choose y_n and disjoint clopen cylinders B_nj avoiding and tending to y_n, leaving open gaps arbitrarily near y_n. Require all the rows J_m at the child y_n to lie in these gaps.

Also for every nonempty perfect K arrange a root x∈K for which every B_nj meets K. This can be done by enumerating all nonempty perfect sets and all points in continuum many steps. Start a tree at a fresh point of each perfect set and at any enumerated point not yet assigned. For a perfect-set root choose J_n meeting K by taking points of K approaching the root in disjoint small cylinders; choose fresh y_n in K∩J_n, and choose B_nj meeting K by approaching y_n similarly, skipping alternate cylinders to leave gaps.

For all other vertices choose arbitrary allowed rows and fresh children and leave gaps in the same way. Complete all countably many levels at a step, always taking new children. Fewer than continuum many vertices have been used before any step, and relevant nonempty open pieces of perfect sets have continuum size.

A basic neighbourhood of x is {x} together with the B_nj for n≥N, j≥f(n). These give a topology finer than the old one, since the blocks are ordinarily open and rows tend to x. The basic sets are clopen: their only possible added ordinary closure points are the children y_n, whose neighbourhoods avoid their parent's blocks.

Every cover has ordinary interiors covering all but a countable closed set by the perfect-set requirement and the perfect set theorem. Thus X is Lindelöf, as the ordinary topology has a countable base. Any cover has a countable clopen refinement, disjointified by removing earlier members. Grouping the pieces under the original members gives a clopen shrinking.

The ordinary base is a countable π-base, hence ccc. At a closure point x outside A, unboundedly many rows must meet A in blocks of arbitrarily large j, or one neighbourhood misses A. In each such row choose one A-point per occupied block; the countably many tails of those rows are infinite and witness Pytkeev.

A sequence converging to x meets each row only finitely often by ordinary convergence, so raising f(n) past all used indices in each row precludes injective convergence. Finally the identity maps onto ordinary Baire space, which is not Menger by the covers imposing upper bounds on coordinate n at inning n and diagonalizing above all chosen bounds.

## Proposed obstructions

### A038

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [$T_D$](../../../content/properties/t-d.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

First, any countably compact completely normal Hausdorff basically disconnected space M is finite. Otherwise regularity gives countably many disjoint nonempty cozero neighbourhoods (repeatedly split an infinite open set retaining an infinite open part). Their closures are pairwise disjoint clopens by basic disconnectedness.

Index these by (n,k), choose one point d(n,k) in each, and let C_n be the clopen closure of the union of row n, again pairwise disjoint since countable unions of cozero sets are cozero. Take a cluster point b_n of each row of points. Let B consist of the b_n and A of all cluster points of sequences choosing one d(n,k) from each row.

A misses every C_n. For each such transversal, the union of its selected clopens and the union of all unselected clopens have disjoint closures, with the first containing its cluster points and the second containing B. Thus A misses the closure of B and the two sets are separated. Yet every open neighbourhood of B meets each row of points and hence its closure meets A, contradicting complete normality.

Now in X, T_D gives T0. Each point x has compact closure of its singleton, so has a minimal specialization predecessor by the closed-chain intersection argument. This is a closed point. Two different such predecessors cannot occur since they could not have disjoint neighbourhoods. Write r(x) for the unique one and M for the subspace of closed points.

The retraction r is continuous. For a closed subset F of M, write F = H ∩ M with H closed in X. If r(x) is outside F, separate its singleton from H by normality. The open side containing r(x) contains x and its closure avoids H, hence all points on that side have predecessors outside F. Thus M is countably compact and T1, completely normal Hausdorff, and basically disconnected since real functions pull back under r and the closure of a pulled-back set intersects M in its original closure by continuity and the retraction identity.

Therefore M is finite. It is closed discrete in X and every neighbourhood assignment on M covers X via the specialization relation. This forces the D property.

## Partial results and failed approaches

### A040

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

A discrete sum of uncountably many copies of a countable crowded zero-dimensional Hausdorff example would handle the global requirements. Each countable copy is paracompact and hence admits a complete compatible uniformity, and is D by taking the first still-uncovered point of an enumeration repeatedly.

Later chosen points miss each previously chosen neighborhood, so the chosen set is closed discrete by T₁. These properties pass to sums, which would fail separability. The obstacle is the simultaneous local selection and anticompactness condition. To kill converging sequences a neighborhood filter on a countable set must be able to omit an infinite subset of every infinite set of other points.

With density-one filters, taking the successive sets to be tails starting past n² forces every one-point selection to have density zero, defeating strong fan tightness. I do not have an unconditional suitable replacement.

### A066

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

If the space is separable, countable dense homogeneity first forces all indistinguishability classes to be singletons: a countable dense set can meet each class at most once, then one may add two members of any nonsingleton class and contradict homogeneity of such sets. The regular extremally disconnected quotient cannot have any nontrivial convergent injective sequence since the alternating terms could be enclosed in disjoint open sets.

Nonseparability leaves dense homogeneity vacuous, so I also considered nonseparable extremally disconnected spaces of countable spread. Failure of Lindelöfness there would suffice for failure of D since all closed discrete sets are countable. I could not construct such a non-Lindelöf example or prove the D property even in the Lindelöf case.

### A074

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

A ccc Lindelöf completely regular weak P example can be obtained by coding finite supports. Take an index set I of size c and well-order it in type c. Enumerate all countable subsets B and assign to each a disjoint countably infinite block of markers M_B above B and all previously assigned blocks. For this illustrative construction one may work under CH so that every stage is countable.

For a finite support E use a discrete natural-number coordinate f_B coding E intersect B injectively when no marker is present, and otherwise output the index of the largest marker present. To ensure simultaneous finite prescriptions, arrange markers above all members of B in a well-order of cofinality greater than ω, and add the markers in increasing rank order of their blocks, with disjoint ordered blocks.

The resulting image in a power of N is dense, hence ccc, and any countably many supports are distinguished simultaneously by one coordinate on their union, so countable sets are closed. It is a continuous image of the finite-support space with arbitrary countable restrictions, which is Lindelöf by finite powers of the one-point Lindelöfization, hence the image is Dieudonné complete. This approach cannot give the desired failure because a regular Lindelöf space is paracompact. Passing to a large product loses closedness of countable sets via sequences varying fresh coordinates.

### B032

**Partial result or failed approach.**

**Required**  [Acyclic](../../../content/properties/acyclic.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Shrinking](../../../content/properties/shrinking.md)

The points condition gives T₁ and acyclicity gives path connectedness and nonemptiness. A singleton has shrinking, so X has no isolated points. For κ=|X| every nonempty open has complement smaller than κ, since otherwise this complement with one point of the open gives a full-sized copy with an isolated point.

The Gδ condition then writes X as a countable union of smaller closed sets plus one point. Countably infinite X is impossible by the theorem of Sierpiński on a continuum not being a countable disjoint union of nonempty closed sets, applied to path fibres. Thus one needs an uncountable κ of countable cofinality. I do not see how to eliminate this case. A path can have its entire image in a smaller subset, so the closed cover of X does not directly force the path to be constant.

### B062

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Cut-point space](../../../content/properties/cut-point-space.md) · [Proximal](../../../content/properties/proximal.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

A nonempty cut-point space cannot have indistinguishable points, since deleting one of a pair is the image of a continuous retraction replacing it by the other, preserving connectedness. Hence the compatible uniformity is separated. In the metrizable case the D property holds, and a possible obstruction would need a nonmetric uniformity.

Taking a large countably compact Sigma-product gives a familiar proximal non-D candidate: a countably compact T1 D-space would be compact by applying the assignment to a cover and using finiteness of each closed discrete kernel. But the coordinate freedom of such products lets one bypass any proposed cut point. I cannot place a comparable obstruction in a ccc cut-point space or extract a closed discrete kernel from the game in general.

### B084

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Strongly locally homogeneous](../../../content/properties/strongly-locally-homogeneous.md) · [T₀](../../../content/properties/t0.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Anticompactness makes each principal specialization upper cone finite since any open containing its least point covers that cone. If x&lt;y strictly, a basic supported homogeneity neighbourhood of x contains y, so a homeomorphism moving x to y gives by iteration an infinite strictly ascending chain, impossible.

Thus T0 improves to T1. In the hyperconnected case every proper closed subset would have to be countable if all its subsets were closed, and the resulting co-countable neighbourhoods would immediately yield a D-kernel by taking one point followed by the countable remainder when closed discrete. However hereditary Lindelöfness does not give that hereditary closedness in general. I lack a way to control the residual closed sets after using the local actions, or a non-D construction satisfying these actions.

### D076

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [$k_1$-space](../../../content/properties/k1-space.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Shrinking](../../../content/properties/shrinking.md)

An infinite set of generalizations of one point would give an injective sequence converging to it. Thus the sets of generalizations are finite. For uncountable cardinality the free set theorem for finite set mappings gives a full-sized T₁ subspace, hence T₁ by Toronto. In that case some infinite compact set is required since otherwise k₁ gives discreteness and shrinking.

If the space is separable, every full-sized subspace is separable and countable dense homogeneous, but without separability the latter condition is vacuous. I cannot find a full-sized subspace with only finite compacts in general, nor show that k₁ forces a sequence in this setting.

### D090

**Partial result or failed approach.**

**Required**  [Every subset is $G_\delta$](../../../content/properties/every-subset-gdelta.md) · [Normal](../../../content/properties/normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly star-Lindelöf](../../../content/properties/strongly-star-lindelof.md)

**Excluded**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

The subset condition makes X T₁ and every subset Fσ. With sequential discreteness any countable-network neighbourhood must be countable, since generating a finer second countable topology from the network as subbase would still prohibit injective convergent sequences, hence be discrete. A natural σ-closed-discrete candidate is a family of almost disjoint branches on a countable isolated set with an ultrafilter at each branch.

It is separable, has the subset condition from its layers and has no convergent injections, but every branch has a countable neighbourhood. Involving a further layer whose neighbourhoods meet uncountably many branches needs simultaneous normal separation of arbitrary branch subfamilies. For separable normal spaces this alone imposes 2^|D|≤continuum on closed discrete D by restricting Urysohn functions to a countable dense set. I cannot settle the question with strong star-Lindelöfness in place of separability.

### E052

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Shrinking](../../../content/properties/shrinking.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

In a regular P-space weak Lindelöfness would imply Lindelöfness: shrink neighbourhoods inside a cover and select countably many with dense union, whose closures have closed union. Shrinking implies normality by the two-set cover test, and here T₁ follows from countable closedness. Thus using a P-modified ordinal for failure of submetacompactness loses weak Lindelöfness. Products of regular weak P-spaces can have large closed discrete diagonals, but this does not prove nonsubmetacompactness and maintaining the shrinking property is another obstruction.

### E063

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

Strong KC forces T₁. In a normal basically disconnected space each countable union of clopens has clopen closure, so a countable set witnessing tightness may still have ultrafilter limits rather than sequential ones. In a one-point ultrafilter space the D-property holds by including the special point and all isolated points missed by its neighbourhood. I cannot extend the accumulation structure to force failure of this selection while ruling out nonclosed countably compact sets.

### E069

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

All countable subsets closed rules out nontrivial convergent sequences. A zero-dimensional regular Lindelöf example would be ultraparacompact by disjointifying a countable clopen refinement. Ordered examples using ordinals of uncountable cofinality to prevent countable accumulations usually have uncountable discrete sets, violating spread. I could not construct a shrinking space of countable spread escaping the clopen refinement argument, or deduce that such refinements must exist.

### F063

**Partial result or failed approach.** See the [longer treatment](../studies/local-networks.md).

**Required**  [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Shrinking](../../../content/properties/shrinking.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Productively Lindelöf](../../../content/properties/productively-lindelof.md)

**Earlier argument**

The shrinking condition applied to the complements of two disjoint closed sets gives normality, and sequential discreteness gives T₁. If Lindelöf, the local countable k-networks would combine into a countable network (use interiors of a countable neighbourhood cover). Any countable-network space is productively Lindelöf by grouping covering rectangles according to a network member inside their first factor and applying Lindelöfness in the second factor.

So a witness must be weakly Lindelöf but not Lindelöf. I cannot obtain such a space with all the local and shrinking requirements. For instance a closed copy of the countable ordinals could obstruct Lindelöfness but carries forbidden convergent sequences.

### F087

**Partial result or failed approach.** See the [longer treatment](../studies/stars.md).

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Star-compact](../../../content/properties/star-compact.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Countable chain condition](../../../content/properties/countable-chain-condition.md)

**Earlier argument**

Countable subsets must be closed discrete. For disjoint nonempty opens Un pick xn in Un. For every free ultrafilter p on the indices there must be some x such that each neighborhood meets Un for a p-large set of n. Otherwise choose a neighborhood at each point outside the marked countable set avoiding that set and meeting Un on a p-small set.

Together with the Un these cover, and no finite union meets all Un. Since xn is covered only by Un, this violates star-compactness. I do not see how to turn these neighborhood intersections into accumulation of actual marked points. Ordinary compact or countably compact constructions would contradict closed discreteness.

### F097

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countably many clopen sets](../../../content/properties/countably-many-clopen-sets.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

An initial-segment topology on an uncountable ordinal has few clopens and resists point-finite refinements, but has nonclosed nowhere dense singletons. More generally any nonclosed singleton must have closure with nonempty interior, hence an open neighbourhood contained in its own closure, since every nonempty open meeting its closure contains the point.

Complete normality also prohibits two incomparable points below a common point in the specialization order. Thus the straightforward chain obstruction disappears. In the T₁ direction boundaries of opens would be closed discrete by nodec, but I cannot show these admit enough simultaneous neighbourhood refinements to get submetacompactness, or construct an example with few clopens.

### F115

**Partial result or failed approach.**

**Required**  [Homogeneous](../../../content/properties/homogeneous.md) · [Nodec](../../../content/properties/nodec.md) · [Normal](../../../content/properties/normal.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

If the space is hyperconnected, normality forces any two nonempty closed sets to meet. The nodec condition forces every proper closed set to have all its subsets closed. Thus every proper nonempty closed set would be a singleton and there can be only one such singleton. Homogeneity then gives either the trivial case or an indiscrete space, both submetacompact.

Homogeneous examples from ordered Alexandrov topologies fail nodec because bounded subsets need not be closed. I do not have an argument for general homogeneous normal spaces with disjoint nonempty opens, or a non-submetacompact construction satisfying nodec.

### F120

**Partial result or failed approach.** See the [longer treatment](../studies/cech-stars.md).

**Required**  [Čech complete](../../../content/properties/cech-complete.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Strongly star-Lindelöf](../../../content/properties/strongly-star-lindelof.md)

**Earlier argument**

Čech completeness gives a Baire regular space. It must be ccc. For any disjoint family of nonempty opens their union is a countable union of closed sets F_n by perfect normality. Cover by the family together with the complement of F_n. Weak Lindelöfness forces only countably many family members to meet the interior of F_n, and Baire ensures each member does so for some n.

Failure of the strong star condition would nevertheless yield an uncountable closed discrete set, selecting points recursively outside the stars of all earlier points for a fixed offending cover. Each cover member then meets at most one selected point. Normality separates bipartitions of this set, but I cannot get disjoint open expansions of all its points to contradict ccc. Replacing weak Lindelöfness by separability would give countable stars immediately, and I have not proved the needed intermediate assertion.

### O011

**Partial result or failed approach.**

**Required**  [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Has a σ-locally finite network](../../../content/properties/sigma-locally-finite-network.md) · [Toronto](../../../content/properties/toronto.md)

**Excluded**  [Submetacompact](../../../content/properties/submetacompact.md)

A finite or discrete space is submetacompact. With open orbits any isolated points in a nondiscrete Toronto space are impossible. Either there are enough to give a full discrete subspace or removing them leaves a full open subspace with none. Every nonempty open therefore has complement of smaller size, since retaining just one point of it otherwise creates an isolated point.

Thus there is only one orbit, since the orbits are clopen. In a homogeneous T₀ space a greatest point forces a singleton, so the following reduction leaves the T₁ case. For an infinite Toronto space of cardinal κ, either an indistinguishability class has size κ, making the space indiscrete, or the space is T₀.

Indeed with κ classes take a transversal, and with fewer smaller classes one can create a singleton class by deleting the rest of one class, whereas deleting all singleton classes leaves κ points with none. In the T₀ noncompact case every principal upper cone in the specialization order has size below κ, since it is compact.

If any lower cone has size κ, the space has a greatest point by Toronto. Then every κ-sized subspace has a greatest point. Two incomparable points would contradict this by deleting their upper cones except for the two points themselves. Hence the order is linear. Otherwise all comparability neighbourhoods have size below κ.

One can isolate a point from all comparabilities in a κ-sized subspace, so X has such a point. If the points with a distinct comparable partner numbered κ, they alone would give a full subspace with no such isolated point. Thus deleting them gives a full antichain, implying T₁. Compactness itself gives submetacompactness.

For a T₁ example one cannot extract a union of countably many closed discrete sets of size κ, since such a subspace is submetacompact: at turn n refine the cover to meet the nth closed discrete set only at individually assigned points, one neighbourhood per point and all other opens off that set. In particular the σ-locally finite network cannot give that many distinct representatives across its levels. I cannot make the nondiscrete portions of the network give point-finite refinements or rule out a homogeneous noncompact example.

Related arguments include [O012](toronto.md#o012), [O099](toronto.md#o099), [O117](toronto.md#o117).

### O028

**Partial result or failed approach.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

Sequential discreteness forces T₁ by constant sequences. Shrinking gives normality by shrinking the two complements of disjoint closed sets, hence regular Hausdorffness. A Lindelöf candidate would be paracompact and would have the diagonal square-root property, using an open star refinement of boxes about the diagonal and the union of squares of its members.

A locally connected candidate is also impossible. Two disjoint open connected neighbourhoods each have more than one point in a nontrivial connected T₁ space. Close one and take the component of its complement containing the other. All the complement components are open and have closure meeting the closed connected set by connectedness.

The selected component and the closed connected set with all remaining components added give a prohibited partition. The obstacle is obtaining such a partition without local connectedness, or constructing a non-Lindelöf shrinking biconnected space without sequences which fails the square-root condition.

### O101

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Cardinality equal to $2^{\mathfrak c}$](../../../content/properties/cardinality-2-to-c.md) · [Separable](../../../content/properties/separable.md) · [Shrinking](../../../content/properties/shrinking.md)

The natural compactification with a countable dense set and the required cardinality is βℕ. Choosing a subspace containing ℕ while omitting a point from the closure of each countably infinite subset could prevent infinite compacta, since compact sets are closed there. But shrinking requires separation already for two-member covers, and the induced topology of an arbitrary such subspace need not even be normal. I did not find a thinning preserving shrinking at full cardinality or a cardinal upper bound from the shrinking axiom without further hypotheses.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
