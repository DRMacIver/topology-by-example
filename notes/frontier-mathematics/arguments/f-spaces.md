# Zero sets and cozero sets

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Check the version of the F-space property being used. Separation of disjoint cozero sets and how their zeros behave are central.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Proposed constructions

### A098

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Homeomorphism fixed-point property](../../../content/properties/homeomorphism-fixed-point-property.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

Work in K = βℕ minus ℕ, of size λ = 2^𝔠 with a clopen base of size 𝔠, no isolated points and a dense D of size at most 𝔠. Every infinite set S in K has λ cluster points. Indeed choose distinct points of S in pairwise disjoint nonempty basic clopens by successively splitting off one piece leaving infinitely many points.

Represent these clopens by almost disjoint infinite subsets of ℕ and remove earlier intersections to make the representatives disjoint. Every subset of the sequence is now separated from its complement by a clopen, using the corresponding union of representatives. The limits of the free ultrafilters on this sequence are therefore distinct, giving λ cluster points by the usual cardinality of βℕ. In particular every nonempty open has size λ.

Maintain disjoint included and excluded sets starting with D included. In λ stages enumerate all countably infinite S ⊆ K and all maps f:D→K (there are at most λ each). For S include one fresh cluster point and exclude another. For f take the closure of its graph in K² and the partial injective map g of those pairs in this closure unique both at their first and at their second coordinate.

Any homeomorphism h of a dense intermediate space X containing D with restriction f has graph contained in g. Indeed closure in X² gives precisely the graph of h by density and continuity. Moreover for x ∈ X continuity there separates h(x) from any different candidate limit even outside X, by Hausdorffness and regularity of K. Applying this to the inverse on the dense h(D) gives the other uniqueness.

Skip f if it fixes D. Otherwise if any point outside the excluded set is outside the domain of g, include one such point, preventing extension. If not, take d ∈ D moved by f. There are disjoint open sets U,V with d ∈ U and f(D ∩ U) ⊆ V, with disjoint closures, since a unique graph-closure value at d gives this by compactness of K and projection of the closed part outside a prescribed neighborhood.

Thus g maps its domain in U into the closure of V. Pick a fresh x there with g(x) also fresh, include x and exclude g(x). This is possible by injectivity and because fewer than λ points have been used at each stage.

Take X to be exactly the included set at the end. It is Tychonoff and crowded by density in K. Every countably infinite subset has a cluster point in X, proving countable compactness. An infinite compact subspace would be closed in K and contain the excluded cluster point of one of its countably infinite subsets, impossible. The diagonalization makes every homeomorphism fix D pointwise and therefore all of X. This yields the required fixed point property.

### B086

**Proposed construction.**

**Required**  [Cardinality equal to $2^{\mathfrak c}$](../../../content/properties/cardinality-2-to-c.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [F-space](../../../content/properties/f-space.md) · [Markov k-Menger](../../../content/properties/markov-k-menger.md) · [Hausdorff](../../../content/properties/t2.md)

Use Guzmán's ZFC theorem that a plus-Ramsey maximal almost disjoint family exists on the naturals. Let J be the ideal it generates, and call sets outside it positive. It is tall, since every infinite set meets a family member infinitely. Given positive sets A_n one can select a_n in A_n with positive range by applying the plus-Ramsey property to the tree of finite such choices, removing already used points at each step. Write F for the dual filter.

First construct a countable Hausdorff space Z. Start with the tree T of finite sequences of natural numbers. Let C_v consist of v and all its extensions. A basic neighbourhood of v adds to v all cones C_{vi} for i in a member of F, writing vi for appending i. Cones are open, and nodes separate by avoiding one child direction if comparable.

For each unordered pair of distinct nodes x,y and each i such that xi and yi are incomparable, add a point z_{xyi}. All but at most one i qualify. Give it two arms based at v=xi and w=yi. For every occurrence of any node v as an arm base allocate a disjoint infinite set S of child indices within a fixed infinite member of J (disjoint across occurrences at that base).

Enumerate S without repetition as s_j. A neighbourhood of the new point adds on each arm the cones C_{v s_j} for j in an arbitrary member of F, independently on the two arms. These are bases because the cone portions are open in T, which remains open. Each arm can avoid any specified descendant cone strictly below its base by discarding one index.

The base itself can avoid that arm by deleting S. Thus a node can be separated from each arm, also when it is a strict ancestor by omitting the child towards the base. Two arms at the same base are disjoint, while at strictly comparable bases the higher ancestor arm can omit the direction towards the other. Intersecting finitely many restrictions proves Hausdorffness.

Every neighbourhood of x and every neighbourhood of y contain respectively C_{xi} and C_{yi} for a common qualifying i by the filter. Both closures contain z_{xyi}. Thus real continuous functions agree at all nodes and are constant by density. At a node v, a set missing v accumulates there exactly when its occupied child indices are positive.

At an added point this means at least one arm has positive occupied enumeration indices. Consequently countable strong fan tightness follows by passing to infinitely many innings using one fixed arm, selecting positive indices as above and taking points in the corresponding cones. A set containing the target permits choosing it immediately.

There is no injective convergent sequence. It would eventually be in T apart from its possible limit, and on some arm or node fan infinitely many terms would have indices escaping every finite set. Thin to distinct indices in an infinite member of J by tallness, contradicting convergence by omitting those indices. A countable compact Hausdorff space is first countable by compactness and countably many closed neighbourhoods excluding the other points, so every compact subset of Z is finite.

Let K be the one-point compactification of a discrete set of size 2 to the continuum. Collapse K times a fixed singleton of Z in K times Z to a point. The result X is Hausdorff since the collapsed set is compact, has the prescribed cardinality, and has only constant real functions by the copies of Z through the common point, giving the F property.

Projection to Z sends compact sets to finite sets, so images of K times the first n enumerated points of Z are cofinal compact sets. Choosing a cover member containing the nth such set wins the Markov k-game. At the collapsed point the projection neighbourhoods form a base by the tube lemma, so fan selection lifts from Z.

Away from it use the product. The only case to check is the infinity point of K paired with t in Z. For each accumulating set A_n one may reduce its K-coordinates to countably many while retaining accumulation: at each of countably many Z-coordinates keep the infinity point if present and as many distinct discrete coordinates as possible up to countably infinitely many.

Enumerate the resulting countable union of discrete coordinates. Remove the first n discrete coordinates from the nth set, then select from the Z-projections with t in the closure on each of countably many disjoint infinite subsequences of innings by fan tightness in Z. Lift the choices. Every product neighbourhood meets these selections by using an entire subsequence beyond the finite forbidden coordinates. This proves the last condition.

### C077

**Proposed construction.**

**Required**  [Alster](../../../content/properties/alster.md) · [F-space](../../../content/properties/f-space.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [Almost P-space](../../../content/properties/almost-p-space.md) · [Locally countable](../../../content/properties/locally-countable.md)

Take the sum of N with a free ultrafilter point p adjoined, and an uncountable discrete set with a point q whose neighbourhoods have countable complement adjoined. At p use p together with any member of the ultrafilter, and leave N isolated. The singleton p is Gδ with empty interior. No neighbourhood of q is countable.

Each summand is T₁ and monotonically normal by assigning an isolated point its singleton and the remaining point its given neighbourhood within the summand. In the first summand disjoint open sets cannot both accumulate at p by the ultrafilter law, so disjoint cozeros have disjoint closures. In the second, countable intersections of opens are open, so every zero set is open and cozeros are closed.

This proves the F condition in the sum. Every Gδ cover already has a countable subcover, since a member containing q leaves only countably many points uncovered. In particular the required Alster condition holds.

### F075

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Totally countably compact](../../../content/properties/totally-countably-compact.md) · [Tychonoff](../../../content/properties/tychonoff-space.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Ultranormal](../../../content/properties/ultranormal.md)

Put K=2^ω₁, S the countably supported points and p the all-ones point. In K² take Y=S²∪(S×{p})∪({p}×S). This is dense and ω-bounded: countably many supports fit in one countable J and the union of the three corresponding compact pieces with supports in J or a fixed p is contained in Y. It is nonnormal.

The closed arms meet the subspace of pairs of initial-segment indicators in the two edges of the deleted square [0,ω₁]² minus the top corner. If Y were normal the two arms would have open neighborhoods with disjoint closures. From their traces on the deleted square alternately pick increasing countable ordinals a₀&lt;b₀&lt;a₁&lt;b₁&lt;… such that (aᵢ,bᵢ) lies in the first and (aᵢ₊₁,bᵢ) in the second.

Both closures in Y would contain the same pair of suprema, impossible. Take the Stone space E of the complete Boolean algebra of regular opens of K² with its standard irreducible continuous surjection q onto K². Indeed each ultrafilter determines the unique point in the intersection of the closures of its members by compactness and regularity, and the preimage of a regular open lies in its associated clopen, giving irreducibility.

E is extremally disconnected by completeness and ccc since disjoint regular opens are countable by the finite-coordinate Δ-system argument. X=q⁻¹(Y) is dense, hence is also ccc and extremally disconnected (disjoint relatively open sets extend to disjoint opens by density). Thus X is Tychonoff and disjoint cozero sets have disjoint clopen closures, which are zero sets.

Countable subsets lie inside inverse images of the compact pieces above, so X is totally countably compact. The restriction onto Y is closed, being the restriction of a compact map to the full preimage. A normal X would give a normal Y by separating preimages of disjoint closed sets and taking complements of images of the closed complements of the separating opens. Thus X cannot be ultranormal.

## Proposed obstructions

### D009

**Proposed obstruction.**

**Required**  [2-Markov Menger](../../../content/properties/2-markov-menger.md) · [F-space](../../../content/properties/f-space.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Contains a copy of $\beta\mathbb{N}$](../../../content/properties/contains-beta-nat.md) · [Rothberger](../../../content/properties/rothberger.md)

Every compact subset must be finite. In an infinite compact subset K choose points x_n with pairwise disjoint open neighbourhoods in X. To do so split an open set meeting K infinitely into two disjoint open sets meeting K, retaining one meeting K infinitely for the next split (take one around an accumulation point of K in the current open set, starting with a fixed accumulation point of K and keeping it).

Shrink each discarded open to a cozero neighbourhood of x_n by complete regularity. For any partition of the sequence the two corresponding unions are disjoint cozero sets, using summably weighted bounded continuous functions. Thus their closures are disjoint. The extension βN → K of n ↦ x_n is injective, since distinct ultrafilters contain opposite sides of some partition, so is an embedding, forbidden here.

Now let σ be the given winning strategy, allowing it full history. X is Lindelöf by playing any fixed cover repeatedly. At a finite history h write R(C) for the union of the finite response to a next cover C, and K_h for the intersection over covers C of cl R(C). This closed set is compact. Extend a relative open cover to ambient opens and add X minus K_h.

Refine by open sets with closures in members, using regularity, and feed this refinement to σ. The finitely many selected closures cover K_h, giving a finite subcover. Thus K_h is finite. For a proposed sequence of Rothberger covers reserve disjoint infinite sets of turns for the nodes of the tree of finite sequences of naturals.

At the root and then recursively at each reached node with history h use finitely many of its turns to cover K_h by one choice per turn. Let W be their open union. X minus W is closed Lindelöf and covered by the complements of cl R(C), so countably many such C suffice. Make children for these covers, extending the history by C. An uncovered point would miss W at each reached node, allowing a play down the tree whose every response misses it. This contradicts winning. Filling unused turns arbitrarily gives Rothberger.

### D032

**Proposed obstruction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Monotone normality gives normal Hausdorff separation (apply the assignment on the two complements of disjoint closed sets and take unions). By the Balogh–Rudin paracompactness theorem for monotonically normal spaces, failure of paracompactness gives a closed copy of a stationary subspace S of a regular uncountable cardinal κ.

This cannot have a Gδ-diagonal. For each open superset of its diagonal, choose for each limit α in S a lower bound β below α so that the square of S intersected with (β,α] lies in that superset. Pressing down gives a constant bound on an unbounded set, hence a whole tail square. Countably many bounds still leave a tail square, impossible.

Thus X is paracompact. Every closed discrete set E is countable: the assignment at e with open X minus the other points of E gives pairwise disjoint neighborhoods, and shrinking their union around E by normality gives a discrete open expansion. If E were uncountable assign to its points directions in the unit circle forming a non-σ-compact set (use cardinality ω₁ when less than continuum, otherwise a Bernstein subset of the circle).

Use continuous scalar bumps supported in the expanded neighborhoods equal to one at their centers, multiplied by the assigned unit vectors. Their sum is continuous by discreteness and its image meets the unit circle in exactly those directions, contradicting projective σ-compactness. A locally finite cover in a T₁ space of countable extent has only countably many nonempty members, by choosing one point per member.

Thus X is Lindelöf. For each of the countably many diagonal opens use a countable cozero cover by sets whose squares lie in that open. Their defining functions together give a continuous injection f into a separable metric space. The image is σ-compact. If uncountable, it contains a nonempty compact perfect metric subspace P.

No injective sequence can converge in X: along such a sequence use the metric image to choose a subsequence in pairwise disjoint annuli about its limit. The unions of the alternate annuli have disjoint cozero preimages whose closures both contain the limit. Thus the inverse map on P is discontinuous at every point.

For each member of a countable dense subset of P choose a continuous scalar function on X witnessing this discontinuity there, using complete regularity to shrink a witnessing neighborhood. Adjoin these countably many coordinates to f. The image is again σ-compact and its part over P closed in the image, hence a countable union of compacta.

Their projections cover P, so by Baire some projection has nonempty relative interior. On that interior the inverse of the projection into this graph is continuous, by compactness and injectivity, contradicting the chosen coordinate at a dense-set point there. Therefore X is countable.

## Partial results and failed approaches

### B033

**Partial result or failed approach.**

**Required**  [Biconnected](../../../content/properties/biconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [Cozero complemented](../../../content/properties/cozero-complemented.md)

In the T₁ case hereditary collectionwise normality would make the space Tychonoff, and the missing cozero-complement condition then forces failure of ccc. Indeed in the exterior of the closure of a cozero take a maximal disjoint family of nonempty cozeros contained there. If countable their union is cozero and dense in that exterior provided cozeros form a base there.

In the regular Hausdorff case with normality this works directly. More generally one must check availability of local cozeros in the absence of T₁. In the T₁ case k-Menger also forces compact neighbourhoods at first-countable points: otherwise at each level of a decreasing local base offer all singleton complements omitting a point of that neighbourhood.

They form k-covers, but finitely many omitted points per turn together with the base point give a compact set missed by every selection. Standard first-countable dispersion fans therefore do not solve this. I do not see how to combine a non-first-countable biconnected construction with both the covering property and the required function obstruction, or prove it impossible.

### C059

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [F-space](../../../content/properties/f-space.md) · [Tychonoff](../../../content/properties/tychonoff-space.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [ω-Rothberger](../../../content/properties/omega-rothberger.md)

I get an example if 2^ω1=c. On a countable set D take functions g_f:D→N indexed by all f:ω1→N such that each prescribed finite tuple of values is attained infinitely often. Label the f by distinct binary reals and take D the pairs of a length n and a table from length-n strings to N, using that table on the initial segment of the label.

For each α extend the requirements g_f=f(α) to a free ultrafilter p_α. Take X=D∪{p_α} inside βD. It is Tychonoff, separable, extremally disconnected since dense in βD, and hence weakly Lindelöf and F. The p_α form a closed discrete subspace, by indicator functions of singleton indices, giving failure of Lindelöfness and of omega-Rothberger (use finite unions of a cover with no countable subcover).

Tightness is countable since off D each point can exclude the other ultrafilters. For a countable cover U_n assign each α an f(α) with p_α in U_f(α). Split D by values n of g_f and include the assigned ultrafilters in the respective pieces, a clopen partition. In each piece use its intersection with U_n and singleton sets for leftover isolated points. This is locally finite as each assigned point has that intersection as a neighbourhood. The function family requires extra cardinal arithmetic, and I do not know how to avoid that requirement or give a consistency argument ruling out all examples.

### C114

**Partial result or failed approach.**

**Required**  [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Second category](../../../content/properties/second-category.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

I can construct a conditional example under CH but have neither removed CH nor proved a contrary consistency result. Let K be the Stone space of the probability algebra of independent fair bits on ω₁. It is compact Hausdorff, ccc by finite measure, and extremally disconnected by completeness of the algebra.

Under CH enumerate all positive algebra elements and all countable join identities (each element uses countably many coordinates modulo null sets). Choose p_α at each countable ordinal α. On the coordinates strictly below α take an ultrafilter respecting all join identities with earlier indices supported there, and meeting a prescribed positive element supported there.

Arrange by scheduling that each positive element is prescribed unboundedly often. This is possible by the Baire theorem on the smaller Stone space, since failure of each join identity is closed nowhere dense. On coordinates of rank at least α we may prescribe arbitrary individual bits independently of these requirements, by finite independence and ultrafilter extension.

Allocate different coordinates of rank ≥ δ for every pair β ≤ δ &lt; ω₁. On that coordinate prescribe p_γ to have bit 1 exactly for γ = β among γ ≤ δ. Thus each countable subset of X = {p_α} is closed discrete, since any one further point still lies with it in a bounded initial segment so the prescribed bits separate it.

X is dense and has no isolated points. It is extremally disconnected by density. Every family of clopens has a countable subfamily with the same algebraic join by ccc. The difference between the joining clopen and the union of that countable subfamily meets X countably by the eventual join requirement.

Thus every open subspace is Lindelöf by refining to basic clopens and covering countably many omitted points, so X is perfectly normal. Every closed nowhere dense set is countable by applying the same argument to its dense open complement. We can also ensure the projection to the first ω bits is injective.

At stages α ≥ ω avoid the countably many earlier projected values using dense open requirements, and at the first ω stages give distinct tails consistently with the finite earlier coordinates, reserving the marker coordinates above ω. The projected set meets every positive closed subset of Cantor space because the corresponding positive algebra element is prescribed.

It therefore has full outer measure and is not Rothberger by covers of arbitrarily small summable total chosen measure. Every nonempty open is uncountable, so X is of second category. The continuous injection gives a regular Gδ diagonal by pulling back increasingly thin open metric bands. Lindelöf regular implies paracompact Hausdorff, so every cover has an open star-refinement.

Applied to a cover by open sets whose squares lie in a given diagonal neighbourhood, the union of squares of the refining sets has its relational square inside that neighbourhood. Extremal disconnectedness yields disjoint clopen closures for disjoint cozeros.

Related arguments include [C001](category.md#c001), [C021](category.md#c021), [C040](selection.md#c040), [C090](remainders.md#c090), [C102](dense.md#c102).

### D093

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Hereditarily realcompact](../../../content/properties/hereditarily-realcompact.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

A Hausdorff space with Lindelöf deleted square is Lindelöf when it has at least two points, by projection. In a Tychonoff space one can also cover the deleted square by rectangles distinguished by continuous scalar functions. Countably many suffice, giving a separable metric compression. The F-condition then excludes convergent injective sequences via alternate metric annuli, hence all compact sets are finite.

A countable subspace consisting of the integers and a free ultrafilter in βℕ shows why the failure of closedness of countable sets is still possible. I cannot extend it to an uncountable F-space retaining the Lindelöf deleted square.

### D108

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

I have a construction under CH using the Stone space S of the atomless Cantor probability algebra of Borel sets modulo null sets. S is compact Hausdorff and extremally disconnected by completeness of the algebra. Over each Cantor point x choose an ultrafilter p_x containing every measurable set with density one there along the basic cylinders.

This is possible by finite intersections. The cylinder coordinates give a continuous map returning x. Use CH to select distinct x_α, α&lt;ω₁, meeting each positive Borel set in uncountably many density-one points, with every Borel null set in a finite power avoided by all tuples of distinct x_α from a sufficiently late tail.

Indeed enumerate the null constraints in ω₁ steps and the positive sets with cofinal repetitions. When activating a constraint also activate all permutations and recursively the null sets of prefixes with positive-measure sections, by Fubini. At each step avoid the countably many forbidden null sections for distinct previously selected entries since activation. Prefix avoidance ensures nullity, and the density theorem leaves a choice in the prescribed positive set.

The resulting X={p_{x_α}} is dense in S by the positive-set condition, hence extremally disconnected since disjoint open traces lift to disjoint opens in S. Every nowhere dense subset of X is countable: take a maximal disjoint family of clopens away from its closure in S. The family is countable by positive measures, and its join is 1 by density.

Almost every Cantor point has density one in some representative, so only countably many chosen points can be missed. Similarly any open cover can be thinned to a countable one by first taking clopens of dense union and covering the countable remainder. The same works on open subspaces, yielding hereditary Lindelöfness, perfect normality by regularity, and hereditary realcompactness.

The space is Baire and crowded because every nonempty open is uncountable. The disjoint clopen closures for disjoint cozero sets give the zero-set F condition. It is nonseparable, since any countable list of ultrafilters can be covered by clopens with total measure below 1/2 and the complement of their join still meets X.

Thus the condition about pairs of countable dense sets holds vacuously. The continuous injection into Cantor space makes compact subsets metrizable and hence finite since extremal disconnectedness precludes injective convergent sequences. Finite powers are Lindelöf by induction. Given a cover by basic rectangles, take a countable subfamily whose union B of corresponding measurable rectangles downstairs attains the supremum of finite union measures.

Every cover rectangle lies in B modulo null sets. For a chosen tuple upstairs in a rectangle the coordinates need not be density-one points of its factors, but the associated product ultrafilter information can fall on exceptional boundary points of that particular rectangle, which varies with the tuple. I cannot justify reducing all such exceptions to a single null set. Thus the one-dimensional argument leaves a gap for k-Lindelöfness, which here requires countable subcovers covering all finite subsets, in addition to requiring CH.

Related arguments include [D047](remainders.md#d047), [D057](selection.md#d057).

### D118

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [k-Menger](../../../content/properties/k-menger.md) · [Small diagonal](../../../content/properties/small-diagonal.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

A compact subspace inherits the small diagonal. An infinite compact subspace in this F-space would contain a copy of βℕ: choose disjoint cozero neighborhoods of a sequence of points and use the F-condition on arbitrary complementary unions to extend every binary assignment continuously to the compact closure.

A small diagonal is highly restrictive there. Even reducing to finite compact subsets would only give ω-Menger, which does not generally imply Rothberger. I have no argument deriving the stronger selections from the F-condition and diagonal, or an example meeting all three positive conditions and failing Rothberger.

### E047

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [F-space](../../../content/properties/f-space.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Second category](../../../content/properties/second-category.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

I have a conditional construction under CH. Choose a dense subgroup H of the Cantor Boolean group of size c meeting each Haar-null Borel set in at most countably many points. Enumerate null Borel sets in ω₁ steps and starting with a countable dense subgroup adjoin at each step a point outside the old group and the translates by old elements of all null sets listed so far.

Lift each h to an ultrafilter on the Haar measure algebra extending its filter of sets of density one at h, taking translates of a fixed such ultrafilter at zero. In the Stone space these lifts are dense since every positive measurable set has density-one points of positive measure and H meets every positive measurable set: its outer measure is positive and a measurable hull is invariant modulo null sets under the dense subgroup, hence conull by ergodicity.

The label map to the Cantor group is continuous and injective on the lifts. The lift space is zero-dimensional Hausdorff and extremally disconnected as a dense subspace of the Stone space of a complete Boolean algebra. Each clopen trace agrees modulo countably many H points with the corresponding measurable set by density differentiation.

In any union of basic clopens, the measure join is already the join of a countable subfamily. The leftover lies in the trace of that join minus the countable union, hence is countable. This proves hereditary Lindelöfness and thus hereditary normality. Countable subsets are closed: at an outside label h surround the other labels by clopen cylinders so small that their union has density zero at h (at distance scale 2^(-n) allocate total mass at most 2^(-2n)).

The complementary element belongs to the ultrafilter at h. Consequently even countably compact subsets are finite. It has no isolated points because the measure algebra is atomless, countable spread by hereditary Lindelöfness and full normality by paracompact Hausdorffness. Every nowhere dense set is countable since its complement contains a countable dense clopen union with join one, missing only countably many labels. Thus the space is of second category. I do not know how to remove the extra assumption or prove an opposite consistency result.

Related arguments include [E031](selection.md#e031), [E034](lindelof.md#e034), [E035](selection.md#e035), [E062](selection.md#e062).

### F082

**Partial result or failed approach.**

**Required**  [k-Menger](../../../content/properties/k-menger.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Functionally countable](../../../content/properties/functionally-countable.md)

Under CH I can construct an example. Choose a dense set L={xα:α&lt;ω₁} of reals such that for each closed nowhere dense F⊂R^m all tuples of distinct sufficiently late members avoid F. Enumerate all these F under CH. For each F include all coordinate permutations and the lower-dimensional closed nowhere dense exceptional sets where a one-coordinate section contains a prescribed rational interval, repeating recursively.

Each exceptional set is nowhere dense since an open part would give a box in F. At stage α activate all requirements from the first α entries and their lower-dimensional requirements. For tuples of earlier points chosen after activation, each section still to be avoided is nowhere dense by those lower-dimensional requirements.

There are countably many constraints at a stage, so Baire allows the choice; arrange density in the first countably many stages. Lift one point over each member of L in the Stone space of the regular open algebra of the extended real interval. The lifts form a dense extremally disconnected subspace X, so disjoint cozero sets have disjoint clopen closures.

The projection gives an uncountable real image. A clopen box in a finite power projects between the trace of an ordinary open box and the trace of its closure. Each finite power is Rothberger by induction: use half the turns to hit a countable dense set of X^m by basic boxes refining the covers. The union of their ordinary open boxes is dense since their closures together contain the dense projected set.

The remaining tuples are in the preimage of a closed nowhere dense set, hence have a repeated coordinate or one of countably many early coordinates. Use disjoint infinite groups of remaining turns on these countably many lower powers. Similarly every open family in X has a countable subfamily with equal union by taking countably many ordinary opens with the same ordinary union and adding the countable boundary exceptions.

Thus X is regular hereditarily Lindelöf and perfectly normal. Every compact subset embeds in R by projection and must be finite as extremal disconnectedness rules out convergent injective sequences (separate alternating subsequences by disjoint opens). Splitting a sequence of k-covers into infinite groups for the different finite powers and applying Rothberger to the corresponding powers of the cover members gives k-Menger. I have no argument for the opposite consistency direction or for removing CH.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
