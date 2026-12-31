# Topological groups

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Look for the two separate uses of translations, to transport the local property at the identity and to move countable sets.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O006

**Impossibility.** [Lean term for this direction](../terms/o001.md#o006).

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md)

Write G for such a group. If the closure of the identity is nontrivial, its cosets are indiscrete with at least two points each. A countable dispersion set must remove all but at most one point per coset, so G is countable. Its Hausdorff quotient by that closure is a countable Baire group (strong Choquet gives Baire, and Baire descends through open surjections), hence discrete.

Each coset is then a least neighbourhood, giving even strong fan tightness. In the Hausdorff case embed the Lindelöf, hence ω-narrow, group into a product of Polish groups by Guran's embedding theorem and the Raikov completions of the second countable factors. Use countable bases on the factors. There is a cofinal family of countable coordinate sets J, closed under countable increasing unions, on which the projected groups P_J are closed.

Here are details. Restrict the winning Choquet strategy to basic box moves on G. For each possible next basic box contained in the last basic reply fix a marked point in it, run the strategy and shrink its reply to a basic box still containing that point. This defines a response for each finite legal history of basic first moves.

Take J closed under adjoining the finite supports of those replies to histories supported on J. Iterating countably often gives cofinality and the closure under increasing unions is immediate. In the closure Q of P_J these responses yield a dense Gδ contained in P_J. Starting from Q, inside each current reply take legal basic first boxes of arbitrarily small diameter in Q, with replies a maximal pairwise disjoint collection in Q, of diameter below 2^(−n) at level n.

Interpret boxes by their open traces in Q, intersecting each reply with its first box and prior replies to preserve actual inclusion there. Their union is dense inside the parent since any open part contains a legal box by density. A point in all the level unions determines a play, and the strategy produces a point of G with that projection by the diameter bounds.

Thus P_J contains a dense Gδ in Q, hence equals Q by intersecting this Gδ with any translate in the Baire group Q. Also G itself is closed in the product. A point outside is excluded from agreement on some countable coordinates by a countable subcover of basic neighbourhoods of G avoiding it, and enlarging these coordinates to such a J separates it from the closure.

Suppose no such J has compact kernel. Build increasing good J_α for α&lt;ω₁ using unions at limits. At each successor enlarge J_α so the kernel H of P_{J_{α+1}}→P_{J_α} is noncompact. This is possible since the original kernel is closed in the full product and would be compact if all its coordinate projections had compact closure.

Here H is exactly its projection onto the enlarged coordinates. In the Polish group P=P_{J_{α+1}} choose a compatible left invariant metric. H is not totally bounded, since a precompact Polish group is compact. Choose δ&gt;0 so H cannot be covered by finitely many balls of radius 5δ even with ambient centres.

For every member g of a countable dense set in P and every natural n recursively pick h_{g,n}g in Hg=gH at distance greater than 4δ from all earlier choices, possible in this countable enumeration by left invariance. Let F_n be the union of the closed δ-balls about the choices indexed by n. These disjoint closed sets have closed union, by uniform separation.

Each F_n meets every coset Hp, by approximating p by g and using h_{g,n}p. Impose the closed condition that this successor projection belongs to their union, and the closed pairwise conditions that all the successor labels are distinct (within the closed unions the labels are continuous into the discrete naturals).

Every countable set of these conditions is satisfiable. Work up to a countable bound on its indices, prescribe distinct labels there, lift successively using the coset property and take coherent unions at limits, which belong to the closed projection by finite-coordinate approximation. Lift the last projection to G.

The whole family is impossible by uncountability, contradicting Lindelöfness via complements. Thus some good J has compact kernel. The projection onto P_J is open, since every basic box can be considered in a larger good countable projection and the surjective homomorphism between Polish groups is open.

With compact kernel this is a perfect map (saturating a closed set by a compact group preserves closedness). Consequently G is compactly generated. If a set meets all compact subsets in relatively closed sets and x is in its closure, take any closed neighbourhood V of x. The projection of the set intersected with V is sequentially closed by lifting a convergent sequence inside the compact inverse image of the sequence together with its limit.

It is therefore closed and contains the projection of x. The set thus meets every such V on the compact fibre of x, where it is closed, forcing x to belong to it. Compact Hausdorff inclusions suffice as tests and Hausdorffness gives weak Hausdorffness. This contradicts the negative CGWH condition.

**Informal check**

For a nontrivial identity closure, dispersion leaves at most one point on each indiscrete coset, so the countable Baire Hausdorff quotient is discrete and the least neighbourhoods suffice for single choices. In the Hausdorff case the Guran embedding and the countable support closure of the responses work.

Cutting replies by ancestors keeps the same traces on the dense projected group. Nested shrinking boxes recover the projection of a winning play, giving the claimed dense Gδ and hence closed projections. Lindelöfness then gives closedness in the product. The noncompact kernel construction uses normality of the subgroup and left invariance in the correct order.

Separation makes the label constraints closed, and coherent countable lifts in closed projections contradict Lindelöfness if all kernels are noncompact. Enlarging to a good countable projection proves openness by the Polish group theorem. Compact fibres and closedness give the sequence lifting test for compact generation, and Hausdorffness gives weak Hausdorffness. The named embedding and projection arguments are substantial.

### O052

**Impossibility.** [Lean term for this direction](../terms/o052.md#o052).

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Čech complete](../../../content/properties/cech-complete.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

If the group has indistinguishable points then all cosets of the closure of the identity have at least two points. Each coset is indiscrete, so the countable dispersion set must meet every coset and leave at most one point per coset. This makes G countable, hence hereditarily paracompact since every subspace is countable regular (regularity of topological groups does not require Hausdorffness).

Thus suppose G Hausdorff. For a Hausdorff Lindelöf strongly Choquet group G, there is a cofinal directed family of continuous open surjective homomorphisms to Polish groups. Here cofinal means that any countable list of open identity neighbourhoods can be refined by pullbacks of identity neighbourhoods, and any countable list of previously selected projections can be included as factors.

To see this, begin with Guran's embedding theorem for ω-narrow groups (Lindelöf gives countably many translates for each neighbourhood), writing G in a product of second countable Hausdorff groups, and include the given coordinates. A countable projection has a countable cozero base. Enlarge the coordinates successively to implement a winning strong Choquet strategy in the projected space.

At each stage, for each already recorded finite history (including the empty history) and each current basic pullback U inside its last recorded response, feed each possible marked point z in U with U to the original strategy. Inside its reply choose a basic product cylinder V_z about z pulled back to G.

These cover U, and U is Lindelöf because cozero sets are Fσ. Keep countably many covering cylinders, their histories and the coordinates used. Fix all these choices once for each finite coordinate cylinder and history, using fixed countable bases in the factors. Repeat for countably many stages, retaining earlier cylinders and histories.

The resulting family of countable coordinate sets can be taken closed under increasing countable unions, since every finite cylinder and finite history of the union is already available at a stage and the choices are fixed. In the final countable image a marked point and open move can be refined at that point by a basic U from some sufficiently late stage.

Reply with one of its retained cylinders containing the marked point, simulating the associated z instead of the actual point. This stays within the original strategy's reply and transfers a nonempty intersection. Thus the metrizable second countable image is Polish by the strong Choquet characterization.

Any such projection is open on G. For a neighbourhood choose a finer Polish projection including the old one and pulling back a neighbourhood inside the given one. The bonding map is an open surjection by the Polish group open mapping theorem. Translating proves openness. A compact kernel of such an open projection makes G Čech complete.

Indeed the map is perfect since the saturation of a closed set by a compact subgroup is closed. Perfect preimages of Polish spaces are Čech complete, also seen by lifting the complete covers in the question and using compact fibres and closedness to obtain ultrafilter convergence. Assume all these kernels are noncompact.

Construct a tower of Polish projections P_α for α &lt; ω₁ with open bonding maps, starting with the trivial group. At successors refine so that the kernel of P_{α+1} → P_α is noncompact. The old kernel is closed Lindelöf and noncompact, so has a countable open cover without finite subcover. Refine it by countably many relative product cylinders, and include their coordinates.

Then its image, the new bonding kernel, still has a cover without finite subcover. At countable limits take the union projection. Its image is a dense Polish subgroup of the countable inverse limit, hence is the whole limit, by the Gδ characterization and Baire category applied to its translates. At ω₁ the full inverse limit is a continuous image of G.

The fibres of a compatible tuple are nested nonempty closed subsets of G and every countable subfamily has nonempty intersection by a bounding stage, so use Lindelöfness. Yet this final limit contains a closed copy of ω^ω₁. Inductively build compatible closed copies E_α of ω^α starting with the singleton.

Over E_α the next open map has a continuous section. Indeed use a complete metric upstairs and recursively partition the zero-dimensional second countable base into clopen pieces each admitting lifts into a fixed open set of diameter below 2^(−n), with closures nested inside the previous open choice.

Openness supplies the covers and disjointifying countable clopen refinements gives the partitions. Completeness gives a continuous limiting lift since each fibre is closed. The preimage of E_α is now a product with the kernel by translation, so take a countably infinite closed discrete subset of that noncompact Polish kernel as the new coordinate.

At limits take the closed inverse limit of the copies. Finally ω^ω₁ is not Lindelöf, since the open sets requiring equality at any specified two different coordinates cover by pigeonhole but no countable subfamily covers. This contradicts Lindelöfness of the image.

**Informal check**

An indiscrete identity fibre of size above one makes the dispersion condition force countability, and hereditary regularity then suffices for hereditary paracompactness. In the Hausdorff case the projected game works because each retained cylinder lies in the simulated strategy reply and covers its actual marked point, with subsequent moves legal for that same history.

Cozero Lindelöfness, fixed choices on finite histories and countable closure of the coordinates justify the Polish projections and their countable unions. Refinement plus the Polish open mapping theorem gives openness. A compact kernel would yield Čech completeness by perfectness. Otherwise the cylinder cover of the old kernel witnesses a noncompact bonding kernel.

Polish density gives fullness at countable limits, and Lindelöfness gives it at ω₁. Over each closed zero-dimensional copy the nested clopen partitions give a section by completeness and closed fibres. The resulting product copies stay closed at limits. The equality-coordinate cover contradicts Lindelöfness. This argument uses several substantial theorems and a transfinite construction.

Related arguments include [O062](groups.md#o062).

### O062

**Impossibility.** [Lean term for this direction](../terms/o052.md#o062).

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md)

Realcompactness makes G Tychonoff. For a Hausdorff Lindelöf strongly Choquet group G, there is a cofinal directed family of continuous open surjective homomorphisms to Polish groups. Here cofinal means that any countable list of open identity neighbourhoods can be refined by pullbacks of identity neighbourhoods, and any countable list of previously selected projections can be included as factors.

To see this, begin with Guran's embedding theorem for ω-narrow groups (Lindelöf gives countably many translates for each neighbourhood), writing G in a product of second countable Hausdorff groups, and include the given coordinates. A countable projection has a countable cozero base. Enlarge the coordinates successively to implement a winning strong Choquet strategy in the projected space.

At each stage, for each already recorded finite history (including the empty history) and each current basic pullback U inside its last recorded response, feed each possible marked point z in U with U to the original strategy. Inside its reply choose a basic product cylinder V_z about z pulled back to G.

These cover U, and U is Lindelöf because cozero sets are Fσ. Keep countably many covering cylinders, their histories and the coordinates used. Fix all these choices once for each finite coordinate cylinder and history, using fixed countable bases in the factors. Repeat for countably many stages, retaining earlier cylinders and histories.

The resulting family of countable coordinate sets can be taken closed under increasing countable unions, since every finite cylinder and finite history of the union is already available at a stage and the choices are fixed. In the final countable image a marked point and open move can be refined at that point by a basic U from some sufficiently late stage.

Reply with one of its retained cylinders containing the marked point, simulating the associated z instead of the actual point. This stays within the original strategy's reply and transfers a nonempty intersection. Thus the metrizable second countable image is Polish by the strong Choquet characterization.

Any such projection is open on G. For a neighbourhood choose a finer Polish projection including the old one and pulling back a neighbourhood inside the given one. The bonding map is an open surjection by the Polish group open mapping theorem. Translating proves openness. The group is ccc. Given a family of disjoint nonempty opens start with any such Polish projection.

For each of its countably many basic pullbacks that meets some family member select one witnessing member and a nonempty cylinder inside their intersection. Refine the projection to capture all those cylinders and iterate countably often. The union projection is again in the family, hence open. The selected cylinders are then dense over the family in the sense that every projected basic open meeting an image of a family member meets a selected cylinder image.

Any remaining member has nonempty open image, so it meets an image of a selected cylinder, which is saturated, a contradiction. If the identity e is not Gδ, all fibres of every Polish projection have at least two points. For a continuous real f on G minus {e}, and each positive integer n, take a maximal pairwise disjoint family of open product cylinders avoiding e and having f-oscillation less than 1/n.

Their union is dense by maximality and they are countable by ccc. Capture all of them under a common Polish projection. The function f is constant on each punctured fibre. Indeed for two points in that fibre with distinct values, take open neighbourhoods with values separated by more than 1/n for suitable n.

Their images overlap in a nonempty open set. Some selected cylinder for n projects into contact with that overlap by density, hence by saturation meets both neighbourhoods, impossible. The restriction of the projection to the punctured group is still open and onto, so f descends continuously and extends to e.

This holds for every real function, contradicting realcompactness of the punctured group since its evaluation embedding as a closed subset of a power of the reals would give a limit there for an ultrafilter approaching e. Thus e is Gδ and a Polish projection can be chosen injective. Its openness makes G metrizable, hence of countable strong fan tightness by choosing successively in a decreasing neighbourhood base.

**Informal check**

Hereditary realcompactness gives Hausdorffness and applies to the punctured group. The simulated Choquet plays use legal histories because each chosen cylinder is inside its simulated reply. Countably many cozero-cylinder refinements capture the required moves and are stable at countable unions. Guran's theorem, the metric Choquet characterization and Polish openness consequently give the required open projections.

The repeated choices over projected bases yield ccc by saturation. With nontrivial fibres the punctured projection is open and onto. Saturation of the dense small-oscillation families forces equality of values on each punctured fibre, giving continuous extensions across the identity. This conflicts with the closed realcompact embedding and uniqueness of Hausdorff limits. A Gδ identity gives an injective open Polish projection and hence the required fan selections, contradicting their failure. This requires substantial structure theory.

Related arguments include [O052](groups.md#o052).

### O069

**Impossibility.** [Lean term for this direction](../terms/o068.md#o069).

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Markov k-Rothberger](../../../content/properties/markov-k-rothberger.md)

**Excluded**  [$G_\delta$ points](../../../content/properties/gdelta-points.md)

Realcompactness gives a Tychonoff group. A Markov strategy gives compact sets K_n covering it. In the noncompact case take K_n to be the intersection of all its possible round n choices. Every point belongs to some K_n or one can present a cover at each round making it miss that point. The closure of K_n is compact, and suffices in place of K_n.

Indeed for any open cover of the group take a shrinking by regularity and use all finite unions of the shrunken opens as a k-cover if the original cover has no finite subcover. The chosen finite union then puts the closure of K_n under finitely many original members. This proves compactness of the closed set by adjoining its complement to covers.

In the compact case simply use the group. Some compact set is infinite since a countable T1 space has G-delta points. Any compact subspace K is countably tight: for A in K the union of closures of all countable subsets of A is closed under taking closures of countable subsets, hence countably compact, hence compact by hereditary realcompactness (a countably compact closed subspace of a real power lies in a product of compact intervals).

Thus after translation some countable set C omitting the identity e accumulates at e. Suppose e is not G-delta. For every continuous real function f on the punctured group, intersect countably many open neighbourhoods of e ensuring f(cy) is defined and differs from f(c) by less than 1/n for each c in C and n positive.

For any y other than e in this intersection we have f(cy)=f(c) for all c. Taking a fixed net of c in C tending to e shows that f(y) equals the same real limit for all such y. The filter of punctured countable intersections of identity neighbourhoods is proper and makes every such function converge to a finite value. Under the closed evaluation embedding of the punctured group it must converge to a point of that group. It also converges to e in the Hausdorff group, a contradiction.

**Informal check**

The Markov intersections cover points because a missed point would admit an avoiding sequence of covers. Their closures are compact by using finite unions of regular shrinkings and covering the complement when testing a closed set. Failure of G-delta points forces an infinite compact piece. In such a piece the union of closures of countable parts of a set is countably compact by taking a countable union of witnesses.

Hereditary realcompactness makes this union compact and therefore closed. Countable tightness yields a countable set accumulating at the identity after translation. For a continuous function on the puncture, the countable neighbourhood constraints give equality on all indicated translates. A net converging to the identity forces a common finite value on the punctured intersection.

The resulting proper filter converges by the closed evaluation embedding, contradicting its limit at the identity in a Hausdorff group. Homogeneity transfers failure of G-delta to the identity. These are substantial reductions.

## Proposed constructions

### C060

**Proposed construction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

**Excluded**  [Completely normal](../../../content/properties/completely-normal.md)

Let C = 2^N. Partition C into A,B with |A| = c so that for every n ≥ 1 each Cantor subset of C^n with all coordinate projections injective meets B^n. In a recursion of length c list these closed sets. For each, put all coordinates of a tuple into B avoiding earlier A points (fewer than c tuples are forbidden), then reserve a fresh point for A.

Assign leftovers to B. Make A isolated and keep ordinary neighbourhoods at B, giving X. Every finite power X^n is Lindelöf by induction. From an open cover first cover B^n by countably many ordinary open rectangles refining the cover, using second countability. The remaining ordinary closed subset F of C^n is contained in a countable union of coordinate hyperplanes.

Indeed, otherwise discard all portions in basic open sets covered by countably many such hyperplanes. The nonempty closed remainder has every nonempty relative open portion escaping every countable union of hyperplanes. Choose two points in each portion differing in each coordinate and recurse inside small disjoint closed clopen boxes separated in every coordinate, with diameters tending to zero.

This gives a forbidden Cantor subset of F. Each hyperplane is an X^{n−1}, proving the induction. Let H be the Boolean group of finite subsets of C under symmetric difference, topologized by the homomorphisms taking parity of intersection with each ordinary clopen and each singleton from A, into discrete two-point groups.

The countably many ordinary clopen tests already separate finite sets, giving a coarser metric and hence a Gδ diagonal. The singleton map embeds X into H, and H is a countable union of continuous images of finite powers of X under addition of singletons. Thus G = H × C with coordinatewise group operations has Lindelöf finite powers, using compactness of the extra factors.

This gives ω-Lindelöf by covering each G^n by the corresponding nth powers of the cover members and pooling countable selections. In the embedded X × (ω+1) using a convergent sequence in C, delete B × {ω}. The sets A × {ω} and B × ω are disjoint closed there. Disjoint open neighbourhoods would yield closed subsets F_n of X contained in A by taking the complements of the nth sections of the neighbourhood of B × ω. Their union would cover A by convergence at every point of A × {ω}. Each F_n is Lindelöf discrete and hence countable, impossible. Thus G is not completely normal.

### C092

**Proposed construction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [$\Delta$-space](../../../content/properties/delta-set-space.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Separable](../../../content/properties/separable.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

Take an uncountable almost disjoint family A of infinite subsets of N, for instance branches coded by their finite initial segments. Form the locally compact Hausdorff space with N isolated and points a in A having neighbourhoods {a} together with cofinite parts of a, and take its one-point compactification K by ∞.

The compact open sets {a} ∪ a and isolated singletons cover the original space, hence finite unions cover every compact subset and their complements give a clopen base at ∞. K is separable by N, zero-dimensional, and D = A ∪ {∞} is the one-point compactification of discrete A. Let G be the group of finite subsets of K under symmetric difference, with topology induced by the parity-of-intersection homomorphisms for all clopens of K into the discrete two-point group.

These separate finite subsets, so G is Hausdorff. Singletons embed K and finite sums give continuous images of K^n covering G. Hence G is separable and σ-compact, so Lindelöf regular, paracompact Hausdorff and therefore fully normal by the star-refinement theorem. It is not cosmic because the singleton copy of A is uncountable discrete.

The subgroup H of finite subsets of D is closed by the isolated singleton tests, and has countably many cosets. On H the topology is exactly that of finite supports in the cube on A together with one independent parity bit for total size. Indeed every clopen restricts to a finite or cofinite part of D and individual A-coordinate tests occur by the compact opens above.

For decreasing sets of empty intersection in H let f(s,b) be the first index of nonmembership at support s and bit b. The finite function g(s,b) = max over t ⊆ s of f(t,b) is lower semicontinuous, since the presence of a fixed finite support and a fixed bit is open. The opens where g &gt; n therefore give the required expansions with empty intersection.

This Δ property passes to the countable union of closed cosets. For each coset choose decreasing relative open expansions, and at stage n remove from G the relative closed complements of the nth expansions in the first n cosets. These open sets contain the required sets and have empty intersection.

### C105

**Proposed construction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Alster](../../../content/properties/alster.md) · [Separable](../../../content/properties/separable.md)

**Excluded**  [2-Markov Menger](../../../content/properties/2-markov-menger.md)

Let H be the Boolean group of finite subsets of ω₁ with symmetric difference and basic neighbourhoods obtained by prescribing the trace on a countable initial segment. It is a P-space. A={∅}∪{{ξ}:ξ&lt;ω₁} is closed, a one-point Lindelöfication of discrete ω₁ with point ∞=∅. Every finite power of A is Lindelöf: a box about the all-∞ point leaves a subset of countably many lower-dimensional coordinate slices, so use induction. Thus H² is Lindelöf, being a countable union of continuous images of such finite powers under sums. As a P-space it is Alster.

Embed H² by its restriction maps into the product P of the countable discrete groups of pairs of finite subsets of α, α&lt;ω₁. This is a topological group embedding by the chosen base. P has a countable dense set: label the factors by distinct infinite binary strings and enumerate each factor by integers, then use all functions assigning integer labels according to prefixes of a common finite length.

These realize every finite prescription. In P×2^N choose a countable dense subgroup D whose projection on the second factor is injective. For each pair of a point of the countable dense set and a basic Cantor cylinder take a generator with that first coordinate and a second coordinate in the cylinder linearly independent over F₂ of the preceding ones, possible by finite spans.

Put G=(H²×{0})+D. It is a separable topological group and Alster as a countable union of translates of the Lindelöf P-space H² (restrict the Gδ family to each translate). Its intersection with P×{0} is precisely H²×{0}, giving a closed copy of A².

A 2-Markov winning strategy restricts to closed subspaces by deterministically lifting each cover using ambient opens enlarged by the complement and restricting replies back. But in A² play alternately covers of the first and second coordinate. At even turn 2n choose parameter α_n&lt;ω₁, using the inverse images of the singletons below α_n and the neighbourhood omitting that initial segment.

At odd turn 2n+1 do likewise in the second coordinate with β_n. Write f_n(β_{n-1},α_n)⊂α_n and g_n(α_n,β_n)⊂β_n for the finite lists of selected singleton indices, with a dummy first argument at turn zero. For fixed n and β only finitely many y&lt;β are in g_n(α,β) for all but countably many α: otherwise intersect countably many cocountable sets of α to contradict finiteness.

Consequently only finitely many y are so forced for every β&gt;y, since any countably infinite list would fit below a common β. Choose y outside these finite exceptions for all n. Fix β_n&gt;y so the set S_n of α with y absent from g_n(α,β_n) is uncountable. For each n only finitely many x are in f_n(β_{n-1},α) for all but countably many α in S_n by the same intersection argument. Choose x outside these exceptions for all n. Now choose α_n in S_n greater than x with x absent from f_n. Every reply misses (x,y), the required contradiction.

## Proposed obstructions

### C067

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

The k-cover condition implies ordinary Lindelöfness by taking finite unions of cover members unless a finite subcover already exists. Pass to the Hausdorff group quotient by the closure of the identity. All opens are saturated, so a section identifies the quotient with a subspace, the strong Choquet strategy transfers by lifting marks, and hereditary separability of the quotient would imply that of the original space.

Denote the quotient by G. By Guran's embedding theorem a Lindelöf Hausdorff group (hence ω-narrow) embeds in a product of second countable groups, which we can complete to Polish groups. I claim a cofinal family of countable coordinate sets B, closed under increasing countable unions, has Polish closed projected images H_B.

To see this use a winning strong Choquet strategy in G. For every finite history of basic product cylinders, recursively play as follows. Intersect the next cylinder with the preceding chosen response cylinder in G, mark any point if nonempty, feed this open move to the strategy, and choose a basic cylinder around the mark inside its reply.

Fix these choices once for each history, using countable coordinate bases. Require B to contain the supports of all resulting cylinders for finite input histories supported on B. Closing under these finitary countable choices gives the stated cofinality and union property. In the Polish closure of H_B, starting at the whole closure, each chosen cylinder has child responses inside every relative basic subopen, by density and the rule.

Take a maximal disjoint family of these responses at each node. Their union is dense there, so the intersection of the level unions is a dense Gδ. For each point in that intersection the resulting play has nonempty intersection in G. To ensure its projection is the given point, use only child inputs of diameter below 2^{−n} at depth n, which still refine every open.

Thus H_B contains a dense Gδ and equals its closure by intersecting this Gδ with its translates. Projections H_C → H_B for nested good sets are open by the open mapping theorem for Polish groups. For an increasing chain of such sets the image of G on their union equals the inverse limit if every countable subfamily of matching coordinate conditions can be met.

This last implication follows from Lindelöfness applied to the closed conditions. At a countable limit the inverse-limit assertion follows directly from closedness of the good union image and density by finite-coordinate agreement. Some good B has compact kernel in G. Otherwise recursively construct a continuous increasing chain of good sets B_α for α &lt; ω₁ with noncompact successive kernels.

Given B, if all larger good projections of its kernel were compact, the kernel would be the full compact inverse limit of those projections, by Lindelöfness as above since any countable group of coordinates fits into one good set. This gives each successor step. The resulting ω₁-limit is a continuous image of G by Lindelöfness again.

It contains a closed copy of N^{ω₁}. Start with a singleton and at a successor lift the preceding closed embedding N^α → H_{B_α} continuously through the open surjection, then multiply on the right by a countably infinite closed discrete sequence in the noncompact Polish kernel, indexed by the next coordinate.

The lifted section trivializes the preimage over the embedded base as its product with the kernel, so the new embedding is closed. Continuous lifts used here exist by successively partitioning the zero-dimensional Polish domain into clopen pieces on which the map lands in the images of open sets of diameter tending to zero in a complete metric upstairs, choosing nested closures in the preceding open sets.

Openness supplies the covers and completeness supplies the limit lift. At limits take the compatible closed embeddings, with closed image by the coordinate conditions. But N^{ω₁} is not Lindelöf, as the cover by equality of two distinct coordinates has no countable subcover. This proves the compact-kernel claim.

A compact hereditarily normal group K is metrizable. To check this directly, project the compact group onto increasing initial coordinate sets in the above product, adding one coordinate at a time. These are continuous inverse limits at limits by compactness, with open quotient maps at successors. If uncountably many steps have nontrivial kernel, lift an embedded zero-dimensional compact cube at each step and duplicate the lift by a distinct kernel translate at the first ω₁ nontrivial steps.

The lift argument still works for a nonmetric preceding stage, since only the one new Polish coordinate needs shrinking and the bonding map is open. Clopen partitions of a compact zero-dimensional cube can be taken finite, and closedness of the next image in the old image times the new factor ensures the limit lift.

This embeds 2^{ω₁} in K. That cube contains the product of the one-point compactification of an uncountable discrete set (unit vectors and zero) with a convergent sequence, using disjoint coordinates. Removing the pair of limit points leaves two disjoint closed axes without disjoint open neighbourhoods, since countably many cofinite sets on the uncountable axis still have common points, while each neighbourhood along the other axis contains a sequence tail.

This contradicts hereditary normality. Thus countably many nontrivial steps suffice and those coordinates separate K. Finally G projects openly onto H_B since each basic neighbourhood uses only coordinates in some good C containing B. Its kernel is compact metrizable, so countably many further coordinates separate that kernel. The enlarged good projection is a continuous open bijection onto a Polish group. Thus G is second countable and hereditarily separable, a contradiction.

### C069

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md) · [Limit point compact](../../../content/properties/limit-point-compact.md)

Write G for the group. It is Lindelöf by projection. If not T₀ every point has an indistinguishable twin by translation, so every nonempty set has an accumulation point (a twin of any one of its points). Hence G is Hausdorff. By the standard Guran embedding theorem for ω-narrow groups, embed it in a product of second countable Hausdorff groups indexed by I. The hypothesis holds since translates of any identity neighbourhood admit a countable subcover. Write G_J for its projection on J and p_J for the map. Basic cylinders are Lindelöf, being cozero sets and hence countable unions of closed sets.

There is a cofinal family of countable coordinate sets S, closed under increasing countable unions, for which G_S is Polish. To see this, fix a strong Choquet winning strategy, shrinking its replies to basic cylinders about the mark. Fix countable bases of the factors. Starting at the empty history with reply G, for every history reached and every basic cylinder C with finite support from these bases, take as next open move C intersected with the last reply.

As the marked point varies, the strategy's cylinder replies cover this intersection. Fix a countable subcover with corresponding marked moves and keep those successor histories. Make these choices globally. For finite F⊂I the supports of replies in all finite histories using only C's supported in F have countable union L(F).

Call S admissible if L(F)⊂S for every finite F⊂S. Countable sets can be enlarged to countable admissible ones by iteration and increasing unions preserve admissibility. For countable admissible S, the stored tree projects to a winning strategy on G_S: inside each new open move choose a basic cylinder around its mark, intersect with the preceding reply, then take a stored successor reply covering the mark in projection.

All relevant cylinders are saturated, and the corresponding stored play wins upstairs. By the strong Choquet characterization of completely metrizable spaces, the second countable metrizable group G_S is Polish. Also p_S is open: to project a basic open cylinder, include its support and S in a countable admissible T and apply the Polish group open mapping theorem to G_T→G_S.

If the identity were Gδ in G, a countable admissible S containing the supports of witnessing basic neighbourhoods would make p_S an open continuous bijection, giving cosmicity. Otherwise form a continuous increasing chain S_α of countable admissible sets for α&lt;ω₁ with strictly decreasing kernels, adding at each successor a coordinate detecting a nonidentity element of the preceding kernel.

Put J=⋃S_α. The identity in G_J is not Gδ, since every countable family of supports lies in some S_α. The projection p_J is open as well. Indeed for finite F put H=p_F(ker p_J). For each basic open of G_F missing H its preimage in G is Lindelöf and covered by sets {g:p_{j}(g)≠e}, j∈J. Taking countably many coordinates for each of countably many such opens gives α with p_F(ker p_{S_α})⊂cl H. For a cylinder V=p_F^{-1}(O), its J-image is therefore the inverse image of p_{S_α}(V) in G_J: if g agrees with v∈V on S_α, approximate p_F(g^{-1}v) by p_F(h), h∈ker p_J, to get gh∈V. This proves openness.

The group G_{S_ω} is nondiscrete since finite supports lie at earlier stages. Choose a sequence of distinct nonidentity elements converging to the identity in it. Lift this to a sequence a_n→e in G_J. At successors use the open surjection between Polish groups and shrinking countable neighbourhood bases to lift the sequence convergently.

At each countable limit the coherent coordinates are realized, since the projected group there is a dense Polish subgroup of the countable inverse limit of the preceding Polish groups, hence Gδ in it, and a dense Gδ subgroup of a Polish group is the whole group by Baire category. At J all countable coordinate requirements are realized at earlier stages so Lindelöfness of G realizes each full tuple (otherwise the open coordinate mismatches give a countable subcover). Convergence follows coordinatewise.

Now A=p_J^{-1}({a_n:n∈N}) and B=ker p_{S_ω} minus ker p_J are separated: the only additional possible limit in G_J is e, and all terms project nontrivially on S_ω. Hereditary collectionwise normality implies complete normality, so take disjoint open expansions. A is Lindelöf as a countable union of closed fibers, so cover it inside its expansion by a countable union W of basic cylinders.

Take countable admissible S containing their supports and S_ω. Openness of p_J and convergence give e∈cl A. Since W is saturated under ker p_S, its closure contains that whole kernel. The closure misses B, so ker p_S⊂ker p_J. Thus p_J factors continuously through the open map p_S and G_J has a countable network as an image of a second countable space. A Hausdorff space with countable network has Gδ points (cover the complement of the point by countably many opens whose closures miss it), a contradiction.

### D007

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Pytkeev property](../../../content/properties/pytkeev.md)

The group G is T₁ and hence Tychonoff. It is Lindelöf: for an open cover with no finite subcover its finite unions form a k-cover. If G is a P-space (countable intersections of opens are open), a nondiscrete G contradicts strong Choquet. It is crowded and has a clopen base by complete regularity. Play a binary tree against a winning strategy, choosing at every fork two disjoint nonempty clopen first moves inside the preceding reply.

Intersecting the finite unions of each level gives a closed subspace partitioned into uncountably many nonempty relatively open branch intersections, impossible by Lindelöfness. Otherwise choose a closed Gδ set N containing the identity e but not a neighborhood of it, by translating and shrinking a witnessing intersection.

For each d outside N choose an open U_d disjoint from N containing d and of the form U_d contained in G minus a neighborhood of e. Write μ for the monotone normality assignment, shrunk to its second argument. Since G minus N is Fσ, countably many μ(d,U_d) cover it. Their centers D accumulate at e: μ(e,W) meets one of them for each W about e, forcing d in W.

Now N intersected with all d⁻¹μ(d,U_d), d in D, is just {e}. Indeed if x in this intersection differs from e, let W be a neighborhood of x disjoint from one of e. For d in D sufficiently near e we have dx in μ(x,W) and d outside W. Since dx also lies in μ(d,U_d), we get x in U_d, impossible. Thus G has countable pseudocharacter.

Here are details why a Lindelöf strongly Choquet group with this property is metrizable. Use the embedding of an ω-narrow group in a product of second countable metrizable groups (Guran's theorem, applicable because each identity neighborhood has countably many translates covering G). Choose countably many coordinates separating e from all other points by its countable pseudocharacter, hence separating all points.

Build a coarser second countable metric group topology as follows. Starting from these coordinates, record a countable tree of partial plays of the winning strategy, each node carrying a cozero cylinder inside the last reply containing the marked point, or G at the root. At each stage, for each previously recorded node and each basic open of the current countable projection, cover the intersection of that basic open and the node cylinder by child cylinders.

To do so mark each point in the intersection, play that intersection, and shrink the strategy reply at the point to a cozero cylinder. A countable subcover suffices since the intersection is cozero in G and hence Lindelöf. Add the children and the coordinates used, repeating over countably many stages, using finite-coordinate bases.

The resulting countable projection topology is strongly Choquet: every open move at a marked point can be refined by a basic open from a finite stage and then by a recorded child containing the point. Nested plays have a common point by the original strategy since the next first move is inside the child cylinder.

This topology is Polish by the strong Choquet characterization. Every original cozero set is analytic in it. Indeed starting inside the set, repeat the countable covering construction by strategy replies shrunk to cozero sets, now making the first moves have projected diameter below 2⁻ⁿ at level n. All branches have a unique common point, depend continuously on the branch in the projected topology, and cover the set, giving the claimed analytic image of a closed tree body.

Every original cozero identity neighborhood then has the Baire property and is nonmeagre in the Polish group, since countably many translates cover. By Pettis its product with its inverse contains a projected identity neighborhood. Shrinking the original neighborhood first shows that both topologies agree. A metrizable group is Pytkeev by taking infinite tails of a sequence of distinct points of the given set converging to the closure point. This also holds vacuously in the discrete case.

### D072

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Reznichenko implies T₁ since a singleton cannot supply pairwise disjoint finite sets meeting the whole space eventually, and gives countable tightness by taking the union of the finite sets. Thus the group is Hausdorff. k-Lindelöf gives Lindelöf by applying it to the finite unions of any open cover lacking a finite subcover and unpacking.

The following argument gives second countability, contradicting the π-weight condition. I use the following group argument. A Lindelöf Hausdorff topological group G with countable tightness and a winning strong Choquet strategy is second countable and metrizable. Embed it as a subgroup of a product of Polish groups.

Here one can use the standard uniform-space theorem that the left uniformity is generated by left-invariant continuous pseudometrics (the usual dyadic entourage construction with invariant entourages). Each metric quotient is separable by Lindelöfness. Translation gives a continuous action by isometries of its separable completion and evaluation at the identity class recovers the quotient map.

The isometry groups with pointwise convergence are Polish, as seen by recording both the isometry and its inverse on a countable dense set. The distance-preserving conditions are closed and the two extensions being mutual inverses is closed by the isometry inequality. Taking all these homomorphisms gives the embedding.

Call a countable coordinate set S good if the projected subgroup G_S is closed in its Polish ambient product. Every countable set extends to a good one. Indeed forget the markings by choosing a marked point for every first move, obtaining a winning ordinary Choquet strategy, and shrink its replies to nonempty basic cylinders in G.

Use a fixed countable base per factor. From the starting coordinates, at each of countably many stages adjoin all coordinates of replies to legal finite sequences of basic first moves supported in the current coordinates. There are only countably many. For the union S all such replies are supported in S.

Thus G_S is Choquet, by pulling back basic first moves, shrinking arbitrary moves to basic ones. A dense Choquet subgroup of a Polish group equals that group. It contains a dense Gδ: recursively inside each ambient open reply choose a maximal disjoint family of nonempty open sets representing smaller replies to moves inside that reply, with diameters tending to zero by restricting first moves.

Their union is dense there since every nonempty open subset allows such a move by density. The intersection of the dense open levels lies in the subgroup by the winning condition and shrinking diameters. Two translates of this dense Gδ intersect by Baire. Apply this to the closure of G_S.

For good S the projection from G onto G_S is open. For a basic open enlarge S by its coordinates and then to a good T. The map G_T → G_S is open by the open mapping theorem for Polish groups, which gives the claim. For countable limit stages we need unions to be good. In constructing the chain, close each good set under the chosen basic strategy replies as in the preceding construction. Unions at countable limits retain this closure since any finite history has finite support. Thus these unions are good by the same strategy argument.

If no countable good projection is injective, build such a continuous increasing chain (S_α) for α&lt;ω₁, taking a new coordinate at each successor distinguishing a nonidentity kernel element from the identity and then closing under the strategy. For S the full union, G_S is the full inverse limit of the G_{S_α}.

Indeed if a compatible tuple were missing, the complements in G of its coordinate equalities would form an open cover, with a countable subcover contradicting compatibility at a bounded stage. The projections of this limit onto stages are open since the stage bonding maps are open surjections. The limit is Baire: given dense open sets and an initial nonempty basic open, successively choose smaller nonempty basic opens with closures inside the preceding one and the next dense open set.

To ensure an intersection, at step n use a stage α_n larger than the preceding stages and also shrink the diameters on all finitely many stages chosen so far to below 1/(n+1), in fixed complete metrics. The coordinate limits are compatible. At the countable supremum stage the subgroup is closed, hence contains this limit, which lifts to the full limit and lies in the required closures.

The full projection q from G to this limit is open. For any identity neighbourhood W choose symmetric open V with cl(V²) ⊆ W. Countably many translates of V cover G by Lindelöfness, so cl q(V) has interior by Baire. For every z in cl q(V) and each stage, its projection belongs to the closure of the stage image of V, thus to the image of V² because that image of V is symmetric and open.

By Lindelöfness of cl(V²), the same coordinate-complement argument gives z in q(cl(V²)). Hence q(W) has interior for every W, and applying this to a smaller neighbourhood whose inverse times itself is in W shows q(W) contains an identity neighbourhood.

The limit contains a copy of 2^{ω₁}. Start with a constant at stage zero. At each successor lift the already constructed continuous map on 2^α through the open surjection of Polish stages. Such a lift exists by recursively partitioning the compact zero-dimensional domain into finitely many clopens mapped into images of open sets of diameter below 2^{-n} in a complete metric upstairs, nesting the new sets with closures inside their parents.

Openness, surjectivity and compactness allow these refinements, and the unique limits give a continuous lift. Multiply the lift by a fixed nonidentity kernel element on the new bit 1 and leave it unchanged on bit 0. At countable limits take compatible coordinates, valid by closedness and density in the inverse limit, and at ω₁ use the full limit.

This continuous map separates any two bit strings at the first differing successor and embeds the compact cube. But open surjections preserve countable tightness (apply it upstairs to the inverse image at any lift of an adhering point), and tightness is hereditary. The cube fails countable tightness at the all-ones point relative to finite-support points. This contradiction gives an injective good projection, open as proved, yielding the claimed conclusion.

Related arguments include [D102](groups.md#d102).

### D102

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Metrizable](../../../content/properties/metrizable.md)

The group is Hausdorff since fully normal includes T₁. Hereditary separability gives countable tightness by using a countable dense subset of any set. Given an open cover take its open point-star refinement and a countable dense set D. For each d in D choose an original member containing its refinement star.

These members cover because every nonempty refinement member meets D. Thus the group is Lindelöf, and metrizability follows as explained below. I use the following group argument. A Lindelöf Hausdorff topological group G with countable tightness and a winning strong Choquet strategy is second countable and metrizable.

Embed it as a subgroup of a product of Polish groups. Here one can use the standard uniform-space theorem that the left uniformity is generated by left-invariant continuous pseudometrics (the usual dyadic entourage construction with invariant entourages). Each metric quotient is separable by Lindelöfness.

Translation gives a continuous action by isometries of its separable completion and evaluation at the identity class recovers the quotient map. The isometry groups with pointwise convergence are Polish, as seen by recording both the isometry and its inverse on a countable dense set. The distance-preserving conditions are closed and the two extensions being mutual inverses is closed by the isometry inequality. Taking all these homomorphisms gives the embedding.

Call a countable coordinate set S good if the projected subgroup G_S is closed in its Polish ambient product. Every countable set extends to a good one. Indeed forget the markings by choosing a marked point for every first move, obtaining a winning ordinary Choquet strategy, and shrink its replies to nonempty basic cylinders in G.

Use a fixed countable base per factor. From the starting coordinates, at each of countably many stages adjoin all coordinates of replies to legal finite sequences of basic first moves supported in the current coordinates. There are only countably many. For the union S all such replies are supported in S.

Thus G_S is Choquet, by pulling back basic first moves, shrinking arbitrary moves to basic ones. A dense Choquet subgroup of a Polish group equals that group. It contains a dense Gδ: recursively inside each ambient open reply choose a maximal disjoint family of nonempty open sets representing smaller replies to moves inside that reply, with diameters tending to zero by restricting first moves.

Their union is dense there since every nonempty open subset allows such a move by density. The intersection of the dense open levels lies in the subgroup by the winning condition and shrinking diameters. Two translates of this dense Gδ intersect by Baire. Apply this to the closure of G_S.

For good S the projection from G onto G_S is open. For a basic open enlarge S by its coordinates and then to a good T. The map G_T → G_S is open by the open mapping theorem for Polish groups, which gives the claim. For countable limit stages we need unions to be good. In constructing the chain, close each good set under the chosen basic strategy replies as in the preceding construction. Unions at countable limits retain this closure since any finite history has finite support. Thus these unions are good by the same strategy argument.

If no countable good projection is injective, build such a continuous increasing chain (S_α) for α&lt;ω₁, taking a new coordinate at each successor distinguishing a nonidentity kernel element from the identity and then closing under the strategy. For S the full union, G_S is the full inverse limit of the G_{S_α}.

Indeed if a compatible tuple were missing, the complements in G of its coordinate equalities would form an open cover, with a countable subcover contradicting compatibility at a bounded stage. The projections of this limit onto stages are open since the stage bonding maps are open surjections. The limit is Baire: given dense open sets and an initial nonempty basic open, successively choose smaller nonempty basic opens with closures inside the preceding one and the next dense open set.

To ensure an intersection, at step n use a stage α_n larger than the preceding stages and also shrink the diameters on all finitely many stages chosen so far to below 1/(n+1), in fixed complete metrics. The coordinate limits are compatible. At the countable supremum stage the subgroup is closed, hence contains this limit, which lifts to the full limit and lies in the required closures.

The full projection q from G to this limit is open. For any identity neighbourhood W choose symmetric open V with cl(V²) ⊆ W. Countably many translates of V cover G by Lindelöfness, so cl q(V) has interior by Baire. For every z in cl q(V) and each stage, its projection belongs to the closure of the stage image of V, thus to the image of V² because that image of V is symmetric and open.

By Lindelöfness of cl(V²), the same coordinate-complement argument gives z in q(cl(V²)). Hence q(W) has interior for every W, and applying this to a smaller neighbourhood whose inverse times itself is in W shows q(W) contains an identity neighbourhood.

The limit contains a copy of 2^{ω₁}. Start with a constant at stage zero. At each successor lift the already constructed continuous map on 2^α through the open surjection of Polish stages. Such a lift exists by recursively partitioning the compact zero-dimensional domain into finitely many clopens mapped into images of open sets of diameter below 2^{-n} in a complete metric upstairs, nesting the new sets with closures inside their parents.

Openness, surjectivity and compactness allow these refinements, and the unique limits give a continuous lift. Multiply the lift by a fixed nonidentity kernel element on the new bit 1 and leave it unchanged on bit 0. At countable limits take compatible coordinates, valid by closedness and density in the inverse limit, and at ω₁ use the full limit.

This continuous map separates any two bit strings at the first differing successor and embeds the compact cube. But open surjections preserve countable tightness (apply it upstairs to the inverse image at any lift of an adhering point), and tightness is hereditary. The cube fails countable tightness at the all-ones point relative to finite-support points. This contradiction gives an injective good projection, open as proved, yielding the claimed conclusion.

Related arguments include [D072](groups.md#d072).

### E080

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md)

Write G for the proposed Hausdorff group. Embed G as a subgroup of a product of Polish groups using Guran's embedding theorem for omega-narrow groups (Lindelöfness covers G by countably many translates of each identity neighbourhood, and second countable groups embed in their Polish two-sided completions).

For countable coordinate sets S write P_S for the closure of the projection and pi_S for the projection. I first show that cofinally many countable S, closed under countable increasing unions, have pi_S onto P_S. Fix countable bases in each factor and a winning strong Choquet strategy. Use the following closure rules on coordinates.

For each finite history of nonempty basic product cylinders restricted to G, regarded as the first player's open moves, use a fixed point in each cylinder as its mark and use the strategy for replies. For each legal such history choose a nonempty basic cylinder in the last reply, with closure in the ambient product inside the last first-player cylinder.

Include all coordinates of this chosen cylinder whenever those of the history are included. These finitary rules have countable closures and are preserved under increasing unions. For closed S the image contains a dense G-delta of P_S. Indeed, starting with P_S, inside each current open set choose a maximal disjoint family of the indicated reply subcylinders restricted to P_S, using all possible next first-move cylinders on S contained relatively in the current open set of diameter below 1/(n+1) in a compatible metric on P_S.

Each first move lifts legally because the current set is the preceding reply subcylinder. Their reply subcylinders form a pi-base there by density of the projection, so the disjoint union is dense there. A point in every level follows a unique branch, and a point of G supplied by the strategy projects to it by the diameter bounds.

A subgroup containing a dense G-delta of a Polish group is the whole group, by intersecting with any translate. The bonding maps between such P_S are therefore open surjections by the Polish group open mapping theorem. Each pi_S itself is open, since any basic open set of G factors through a larger closed countable coordinate set.

At increasing countable limits P for the union is the inverse limit, by the finite-coordinate description of closure. Some such pi_S must have compact kernel. Otherwise for each S we can enlarge it to T with the bonding kernel noncompact. In fact if all projections of N = ker pi_S to such T were compact, its product closure would be compact by compactness of each coordinate closure.

Any point of that closure outside N has a countable-coordinate neighbourhood in the sense of a countable intersection of cylinders disjoint from N, by covering the Lindelöf closed subspace N by cylinders whose closures miss that point. This contradicts compactness of the projection to a T containing those coordinates.

Now form a continuous increasing chain of closed countable coordinate sets of length omega-one, with noncompact bonding kernels at successors. In the Polish groups at stages alpha construct compatible closed embedded copies of the products Nats^alpha with the bonding maps dropping coordinates. Start with one point.

At a successor, lift the preceding copy continuously through the open surjection by the zero-dimensional selection argument. Explicitly, partition the copy into countably many clopen pieces subordinate to images of open sets of diameter below 1 in a complete metric upstairs. Repeat inside each piece using images of open sets of diameter below 1/2 with closure inside its previously assigned open set, and so on.

These clopen partitions exist by disjointifying countable clopen base refinements. Nested closures give a continuous lift in the correct fibre since each open set meets that fibre. Multiply this section on the right by a countably infinite closed discrete subset of the noncompact Polish kernel. This gives a closed copy of the required product since over the closed base copy the section trivializes the preimage as a product with the kernel.

Take inverse limits at limit stages, which preserve this closed embedding. Pull back to G at each stage the closed subset of the copy consisting of injections of alpha into the naturals. These are decreasing nonempty closed sets with empty total intersection, but each countably many have nonempty intersection since their ordinals are bounded.

This contradicts Lindelöfness. Finally for compact kernel the open quotient pi_S is perfect. It is closed since saturating a closed set by a compact subgroup preserves closedness, and fibres are compact. If A passes the compact-Hausdorff-map test, its intersection with every compact subspace is closed there.

At x outside A choose a closed neighbourhood F missing A on the fibre of x, possible by regularity and compactness. The image of A intersect F is closed on every compact subset of P_S by compactness of perfect preimages, hence closed in the metric P_S by the sequence test. Its complement pulls back to a neighbourhood whose intersection with F avoids A. Thus A is closed. Hausdorffness also gives weak Hausdorffness, contradicting the required failure of CGWH.

### E095

**Proposed obstruction.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md)

Write τ for the group topology. Gδ points imply T1, so the group is Hausdorff. First, any countable list of identity neighbourhoods admits a coarser second countable Hausdorff group topology making each a neighbourhood. Include the Gδ list cutting out the identity. Close this countable list of τ-open identity neighbourhoods under finite intersections, adding symmetric square roots at every stage.

For each listed U also add countably many V such that for every g some V has gVg⁻¹ inside U. Indeed continuity gives such a V uniformly on an open neighbourhood of each g, then use Lindelöfness. Repeat countably often. The group neighbourhood base axioms now hold, giving a coarser Hausdorff metrizable group topology, second countable by Lindelöfness.

We can likewise make countably many specified τ-open sets which are Lindelöf subspaces open in a refinement of this coarser group topology still below τ, by taking countably many smaller translates covering each and including their identity neighbourhoods. More generally for a cover of a Lindelöf subspace by τ-open sets we can cover it by countably many translates, each inside one member and with interiors in the new topology covering the subspace.

To see this, use translates gV with V symmetric and gV² inside the chosen member, then require V to be an identity neighbourhood. Let σ be the given winning strategy. Starting with any of the second countable group topologies just obtained, construct increasing such topologies τ_n. Keep a countable tree of finite τ-game histories following σ, starting at the empty history.

For every history already listed and every basic τ_n-open U inside its last reply (initially X), the replies σ gives on marking each point of U cover U. Since U is Fσ in τ_n, it is Lindelöf for τ. Choose countably many of these replies and refine to τ_{n+1} so their interiors cover U as above. Add the corresponding histories.

Retain earlier countable bases and histories at each stage. The supremum is a second countable metrizable group topology with a winning strong Choquet strategy. For a marked move choose a basic U from some stage, inside the move and the simulated last reply and containing the point. At a stage with this history listed, select a recorded extension whose reply contains the marked point in its interior for the supremum topology.

Play that interior and continue with that extension, whose simulated mark can differ from the actual mark. A point in all simulated moves belongs to every actual move. By the strong Choquet characterization of complete metrizability this topology is Polish. Any given τ-identity neighbourhood can be accommodated by another such Polish topology refining this one, by including its countable base at the identity in the initial list.

The identity between the two Polish groups is open by the Polish group open mapping theorem, so these topologies agree. Thus τ itself is metrizable. A metrizable space is weak Hausdorff, and any failure of closedness is detected by a convergent sequence with its limit, a compact Hausdorff test, giving CGWH.

## Partial results and failed approaches

### A118

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Basically disconnected](../../../content/properties/basically-disconnected.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

For each ordinary cover without a finite subcover the finite unions form a k-cover. Thus k-Menger implies Menger and Lindelöf. It also implies Menger of every finite power by forming the opens U whose corresponding power is covered by finitely many original cover members. Every compact set lies in such a U by compactness of its power and the tube lemma.

Basic disconnectedness separates disjoint cozero sets by clopen closures, preventing nontrivial convergent sequences in the Hausdorff group quotient. If the group were a P-space, Lindelöfness would imply Rothberger by using the countable intersection of cover neighborhoods at each point, extracting countably many such intersections, and assigning each a different turn. I do not see how to obtain enough countable intersections for this argument from basic disconnectedness and the group operations alone.

### B029

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Baire](../../../content/properties/baire.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Submetrizable](../../../content/properties/submetrizable.md)

**Excluded**  [Reznichenko property](../../../content/properties/reznichenko.md)

Countable spread forces every coarser metric topology to be separable, by taking maximal separated sets at radii 1/n. In particular the group has countable pseudocharacter. The metric group itself would be Reznichenko by a sequence of distinct points in shrinking neighbourhoods. To prevent that argument one needs a genuinely finer group topology.

Dense countably compact subgroups of cubes cannot work because a continuous injection of a countably compact Hausdorff space into a metric space is a homeomorphism onto its image by applying countable compactness to closed sets. I could neither control the spread of a finer Baire group topology with the desired failure nor deduce the required finite blocks from countable pseudocharacter.

### B067

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Lindelöf](../../../content/properties/lindelof.md)

**Excluded**  [k-Lindelöf](../../../content/properties/k-lindelof.md)

The group is regular even without separation, and its Hausdorff reflection by the closure of the identity has the same opens and real functions via inverse image. Compactness of a subset is equivalent to compactness of its projected image by the open-cover test, so the cover issues reduce to the quotient.

In the Hausdorff group basic disconnectedness rules out nontrivial convergent sequences by taking disjoint cozero neighbourhoods along an injective convergent subsequence and uniting alternate ones. If the quotient were a P-space its compacta would be finite, and its finite powers would be Lindelöf by the countable-intersection tube argument for a Lindelöf P-factor and any Lindelöf space.

That gives k-Lindelöfness. I do not know how to handle general basically disconnected Lindelöf groups: a Gδ subgroup need not have been shown open, and the absence of sequences alone gives neither the finite-power nor the compact-cover conclusion.

### C039

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Submetrizable](../../../content/properties/submetrizable.md)

The countable-support subgroup of an uncountable binary cube has no countable family of neighbourhoods isolating the identity, hence no coarser metric. It is strongly Choquet by playing finite-coordinate basic replies and realizing the countably many compatible constraints with countable support. At the identity the fan condition follows by choosing each point zero on increasing finite portions of all previous supports, eventually covering every chosen support coordinate.

However it is countably compact by the countable-support bound on any sequence, and noncompact by density, ruling out paracompactness and thus full normality. Replacing the binary factors by noncompact ones still leaves a closed copy of this obstruction. I do not have a fully normal group retaining the two countable-play properties and the diagonal obstruction.

### C079

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [Perfectly normal](../../../content/properties/perfectly-normal.md)

I get a CH example, but cannot remove CH or prove consistency of the opposite. Choose a cofinal eventually increasing sequence S of ω1 increasing enumerations of infinite subsets of N under eventual domination by enumerating functions under CH and dominating all predecessors at each countable stage. In X=S∪Fin⊂2^N isolate the members of S, keeping usual neighbourhoods at finite sets.

Fin is closed but not Gδ since every open set containing Fin misses at most countably many scale members: its missing portion lies in an ordinary compact family of infinite sets, hence is bounded in increasing enumerations. Every finite power admits finite selections from arbitrary cover sequences covering each point eventually.

Induct on the power m. For cover n choose mn+1 consecutive disjoint finite integer blocks, each starting beyond the preceding one. For a block starting at k choose cover members around every m-tuple of subsets of [0,k), extending its right endpoint sufficiently far that tuples whose entries all miss this block are covered by these finitely many sets, using ordinary neighbourhoods at finite sets.

Scale functions sufficiently late eventually dominate the function sending n to the last endpoint, so tuples of such scale members together meet at most mn blocks for all large n (use zero-based enumerations). They are covered eventually. The rest lies in countably many coordinate slices with fixed finite or early scale entries.

Apply induction on each slice, adding its selections to those for every n past its slice number. Now generate a Boolean subgroup of 2^Clop(X) by the evaluation points of X. They embed X by its clopen base. Ordinary cylinder coordinates distinguish all finite symmetric differences by separating finite sets, yielding a countable continuous injection into a metric cube in the sense of countably many coordinates, hence a Gδ-diagonal.

Each finite power of the group is covered by countably many continuous images of finite powers of X, so the same eventual selection works by the same diagonal combination. On covers with no finite subcover the selected unions are necessarily infinitely many distinct sets. The group cannot be perfectly normal since the closed-Gδ condition is hereditary and fails in X.

### C081

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [k-Menger](../../../content/properties/k-menger.md) · [Locally separable](../../../content/properties/locally-separable.md) · [Realcompact](../../../content/properties/realcompact.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

The k-selection property implies Lindelöf by repeating the k-cover of finite unions of elements from a cover having no finite subcover. Local separability then gives separability by a countable subcover. The group is Hausdorff by realcompactness, and if first countable it would be metrizable and hence cosmic. Thus an example would need a separable nonmetrizable group. Nonmetrizable compact group examples give automatic k-selection but I cannot verify hereditary paracompactness for any noncosmic one or force a countable network in the noncompact case.

### D104

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [ω-Menger](../../../content/properties/omega-menger.md)

In the Hausdorff case the group is regular, hence almost Lindelöf gives Lindelöf by first shrinking the cover pointwise. A separable nodec Lindelöf group is concentrated on a countable dense set: a closed set missing that set is nowhere dense, hence closed discrete since all its subsets are closed, and is countable by Lindelöfness.

This gives Rothberger for individual covers by reserving turns for the remainder, but does not automatically give ω-Menger for finite subsets. In a nonseparable such group every countable subgroup whose closure is not open is closed discrete by nodec. I do not have a control on finite powers or an example with a failing ω-cover selection.

### O066

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [Connected](../../../content/properties/connected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [Cosmic](../../../content/properties/cosmic.md)

A topological group with the van Douwen condition must be Hausdorff, since otherwise every nonempty closed set contains a pair of indistinguishable points and there is no nonempty closed discrete kernel. Also k-Menger implies Lindelöf by taking finite unions of an open cover, so a metrizable group would be cosmic. I have no nonmetrizable connected hereditarily collectionwise normal group for which both the compact selection property and the neighbourhood-assignment property can be verified, or a proof of their incompatibility.

### O079

**Partial result or failed approach.**

**Required**  [Admits a topological group structure](../../../content/properties/admits-topological-group-structure.md) · [ω-Menger](../../../content/properties/omega-menger.md) · [Second category](../../../content/properties/second-category.md)

**Excluded**  [k-Lindelöf](../../../content/properties/k-lindelof.md)

The group must be Lindelöf since one can use finite unions of an open cover without finite subcover as a constant ω-cover. A metrizable Lindelöf group has a countable base, which yields k-Lindelöfness by using finite unions of basic opens between compact sets and their covering opens. A σ-compact Hausdorff group of second category has a compact piece with interior, hence is locally compact and has a countable cofinal compact exhaustion, also enough for k-Lindelöfness.

I could not construct a nonmetrizable group escaping these obstructions, or derive a sufficient compact covering principle from the given ω-selection principle and category condition.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
