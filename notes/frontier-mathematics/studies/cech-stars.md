# Čech completeness and countable stars

[Longer arguments](README.md) · [Earlier notes on F120](../arguments/star.md#f120)

**Proposed independence, forcing argument unchecked.** Nested regions repair a failure of regularity. The two consistency directions still need independent checking.

**Required**  [Čech complete](../../../content/properties/cech-complete.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Strongly star-Lindelöf](../../../content/properties/strongly-star-lindelof.md)

## Review of the argument

The earlier proposal failed regularity because it used the same open region at every depth. Read this response with its explicit correction to nested regions throughout. The later region has closure in the earlier one. Eventual domination supplies a uniform closed buffer in each layer after increasing individual cutoffs. The separation of the labels keeps the opposite tails in disjoint copies. I also checked that the CH cardinal obstruction uses first countability only at the discrete set. I found no corresponding defect in this version. The forcing and preservation argument is substantial and I have not certified the independence claim.

## Working argument

### Independent of ZFC (assuming ZFC consistent)

CH rules out an example. For the positive direction I use a Suslin tree, a Q-set of size ℵ₁, and eventual domination of each family of ℵ₁ functions in ℕ^ℕ by a single function. I include the relative consistency argument below.

#### The obstruction

A Čech complete space is Baire. Indeed in its compactification, the open sets whose intersection gives the space are dense, as are open lifts of any relatively dense open sets, so the compact Hausdorff Baire theorem applies.

In a perfectly normal Baire weakly Lindelöf space, every disjoint family of nonempty open sets is countable. Write its union as a countable union of closed sets F_n. Each member has nonempty intersection with the interior of some F_n by Baire. For each n add the complement of F_n to the family and take a countable subfamily with dense union. This must select every member meeting the interior of F_n.

A cover witnessing failure of strong star-Lindelöfness gives a closed discrete D of size ℵ₁. Recursively through ω₁ choose a point outside the star of its predecessors. Each cover member contains at most one chosen point, which suffices since the space is T₁.

Each point d has a countable local base. In the compactification its singleton is a countable intersection of open sets by perfect normality and Čech completeness. Take nested neighborhoods with closures shrinking inside the successive finite intersections and use compactness. Write B(d,n) for the resulting relative basic neighborhoods.

Every subset H of D can be recovered as D intersected with the closure of a countable union of B(d,n) for d in D. Separate H from D minus H by disjoint open sets, take one basic neighborhood inside the first for every point of H, and thin to a countable subfamily dense in their union. Such thinning follows by taking a maximal disjoint family of nonempty open subsets subordinate to these neighborhoods and selecting a containing neighborhood for each. Thus
2^ℵ₁ ≤ (ℵ₁)^ℵ₀ = 2^ℵ₀,
impossible under CH.

#### Ingredients for the example

Let T be a normal Suslin tree of height ω₁ with one root, countable levels, immediate successors ordered like the rationals, and distinct predecessor sets at limit levels. Thus T has neither uncountable chains nor uncountable antichains. There is a compact perfectly normal ccc space K with nonempty open sets V_t for t in T such that incomparable nodes have disjoint sets.

Here are details. Order all maximal branches lexicographically by their first split, which exists by uniqueness at limits and maximality. Every node belongs to a maximal branch and branches through a node form a convex set without endpoints by the successor ordering. Between two branches there is an entire such set by choosing an intermediate successor. Take the Dedekind completion with endpoints of this dense order, a compact linearly ordered space. The interiors V_t of the closures of these convex sets are nonempty and disjoint for incomparable t, and every nonempty open set contains one, by order density. Hence K is ccc. Each open set has only countably many maximal convex components since these are open. Every such component has a countable cofinal and coinitial subset, since otherwise a strictly monotone ω₁-sequence would give uncountably many disjoint open intervals. Thus it is a countable union of closed intervals, giving perfect normality by compact Hausdorff normality.

Choose distinct labels q_t in (0,1) forming a Q-set Q, meaning every subset is relatively Gδ and hence relatively Fσ. Assume also that every ℵ₁-sized family of functions from the positive integers to the positive integers has an eventual upper bound.

#### The space

For each positive integer j take a finite open interval cover of [0,1] by intervals of diameter at most 1/j (intervals in the real line). Let Y_j be a disjoint sum of copies of K indexed by these intervals I. Let Y be the disjoint sum over j. Set V_{t,1} = V_t and choose nonempty open V_{t,n+1} with closure inside V_{t,n} recursively by regularity.

Add points d_t indexed by T to form X, making Y open with its given topology. A neighborhood base at d_t consists of

    W_n(t) = {d_t} ∪ ⋃ { V_{t,n} in copy (j,I) : j ≥ n and q_t ∈ I }.

These define a topology since they decrease in n and their traces on Y are open. The added points form a closed discrete set D and X is T₁ since each added point can avoid any given layer. The open dense subspace Y is ccc by countability of the sum, so X is ccc and hence weakly Lindelöf by the maximal disjoint family argument above. The open cover consisting of Y and all W_1(t) witnesses failure of strong star-Lindelöfness. Each point in Y belongs to only countably many W_1(t), since all their nodes are comparable. Each added point belongs to only its own. Thus countably many points miss some W_1(t), the only cover member containing d_t.

Every open subset of X is Fσ. Its part in D is closed, and its part in each compact clopen Y_j is Fσ by perfect normality there.

##### Normality

For disjoint closed sets F,G put A = {t : d_t ∈ F} and B = {t : d_t ∈ G}. Write the labels of A and B as increasing unions of relatively closed sets in Q, respectively C_m and E_m. For t in A first fix m_t with q_t in C_{m_t}. Then choose n_t large enough that W_{n_t}(t) misses G and 1/n_t is smaller than the distance from q_t to E_{m_t}, which is positive by relative closedness (infinite for the empty set). For t in B use the reversed rule, interchanging F,G and C,E. For s in A and t in B no copy can meet both chosen tails. Indeed if m_s ≥ m_t then q_t belongs to E_{m_s}, and the diameter bound at j ≥ n_s excludes the pair. The reverse order uses t's bound.

We must also keep the closures of the unions of tails away from the opposite closed sets. For each j exhaust Y_j minus G by increasing closed sets P_{j,k} whose interiors cover that open set. This follows by expressing it as a countable union of closed sets, enlarging each within the open set by normality and taking finite unions of the resulting closures. For t in A and j ≥ n_t the copies of the closure of V_{t,n_t+1} in all intervals containing q_t form a compact subset of Y_j minus G, since the closure lies inside V_{t,n_t}. Choose f_t(j) so P_{j,f_t(j)} contains that compact set, using 1 at smaller j. Choose an eventual bound h for these functions, then choose N_t > n_t so f_t(j) ≤ h(j) for every j ≥ N_t. Thus in each layer j the union of W_{N_t}(t) for t in A has relative closure contained in P_{j,h(j)}, missing G.

Do the same for B against F. The two closures in each layer are disjoint since they use disjoint clopen copies. Adjoin F intersected with the layer to the first closure and G intersected with the layer to the second. These disjoint closed sets have disjoint open neighborhoods in the layer. Union the respective neighborhoods across layers and add the corresponding points of D in F and G. These sets are open because they contain the final tails, and separate F and G. This proves normality, hence also Tychonoffness and perfect normality.

##### Čech completeness

At stage n use W_n(t) at d_t and at each point of Y_j use Y_j. An ultrafilter satisfying the cover criterion that contains a layer converges by compactness. Otherwise it contains W_n(t_n) for every n. All labels q_{t_n} coincide. Indeed for any two distinct labels in this list, the two corresponding neighborhoods can intersect only in layers with j bounded by the reciprocal of their distance. Intersecting also with a neighborhood of larger index gives the empty set. Thus the ultrafilter contains a neighborhood base at one added point and converges.

#### Joint consistency

Here are forcing details, using the usual forcing theorem and basic cardinal preservation for closed and ccc forcings. Start in GCH. One can first add the indicated Suslin tree by countably closed forcing of countable normal trees of successor height below ω₁, ordered by end extension. Use a fixed countably infinite level of nodes at each positive height, a single root, rationally ordered successors, unique branches for distinct nodes at a limit level, and extension of every node to every higher level present. At a new limit level choose countably many distinct cofinal branches covering all earlier nodes and put one node above each. This gives arbitrary height extensions and lower bounds of descending countable sequences by capping their union if needed. The forcing has size ℵ₁ by CH, so preserves cardinals and GCH (countable closure adds no reals, and names for subsets of each infinite κ ≥ ℵ₁ give at most 2^κ possibilities).

To seal a name for a maximal antichain, below any condition build a descending sequence of increasing heights, ensuring every node of the union has an extension above a decided antichain member. Dovetail the countably many nodes of each condition. For a scheduled node decide a comparable antichain member by maximality and extend the height to include it, taking the higher of the two nodes as witness. Cap the union by countably many cofinal branches through these witnesses covering every node. Every top node then lies above an antichain member, so no further member can occur above that level. This proves ccc of the generic tree. An uncountable branch would give an uncountable antichain of alternative successors.

Fix any ℵ₁ distinct real labels in (0,1) in this intermediate model. Perform a finite support iteration of length ω₂ of σ-centered forcings. Include cofinally many dominating-real stages, and arrange by bookkeeping that every name for a subset H of Q is treated by a stage making H relatively Gδ. For the latter forcing use finite positive requirements putting rational intervals into open sets U_n, and finite negative requirements excluding specific points of Q minus H from specific U_n, ordered by adding requirements consistently. Conditions with identical positive parts are centered. Dense requirements put every point of H in every U_n (avoid finitely many excluded points), and exclude each point outside H from some U_n (use a fresh index). The equality H = Q intersected with the intersection of the U_n persists in further extensions. At dominating stages use finite integer stems with a function giving lower bounds for future entries, extending stems subject to the old bounds and increasing bounds pointwise. Equal stems give centered families. Dense sets give domination of each earlier function.

For detail on preservation, these finite support iterations are Knaster. Induct on length. At a successor strengthen each of uncountably many conditions to decide a centered-piece index for its last coordinate, thin to one index and apply Knaster to the initial parts. At a limit take a Δ-system of finite supports and truncate just beyond its finite root (truncate at zero for empty root). Apply Knaster there and combine compatible initial parts with disjoint remaining supports. Thus ccc holds and the product with the original tree is ccc, since uncountably many pairs have an uncountable subfamily with pairwise compatible first coordinates and then a compatible pair of tree nodes. Consequently the tree remains ccc (a name for an uncountable antichain would yield an uncountable antichain in the product), and splitting still excludes uncountable branches. Construct K from this tree in the final model.

For bookkeeping each initial segment of length below ω₂ has a dense subset of size at most ℵ₁. Inductively CH holds there by counting nice names for reals over the dense subset, so both iterands have size at most ℵ₁ and can be indexed by ordinals below ω₁. Conditions deciding such indices on their finite support form a dense set, by induction on the last coordinate. Thus there are at most (ℵ₁)^ℵ₁ = ℵ₂ nice names for subsets of Q per initial segment in the starting model of the iteration. Schedule the pairs of stage and name index at distinct later stages, reserving cofinally many dominating stages, by recursion on an enumeration of length ω₂. Each final subset of Q and each ℵ₁-sequence of functions on the integers has a name supported in a bounded initial segment by ccc and regularity of ω₂. This gives the Q-set and eventual domination properties together, as required.

Hence the example exists consistently, and the CH obstruction gives the other direction.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
