# Nonseparable boundary and the Polish trace problem

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

## Verified boundary, 4 December 2026

The new module `Conj5CompleteNonseparablyConnected.lean` proves:

* Every sigma-compact subset of a metrizable biconnected space is totally disconnected.
* Every separable preconnected subset of the actual CH complete counterexample is a subsingleton.

For the generic result, a component of a sigma-compact subspace is closed in that subspace and hence sigma-compact. It inherits biconnectedness, so the existing normal Hausdorff sigma-compact obstruction makes it a singleton.

For the actual space, the open bulks are pairwise disjoint. A separable subspace meets only countably many of them. The coordinate image of the subspace lies in the carrier core together with the compact Cantor images of those countably many bulks. That hull is sigma-compact and lies in a metrizable biconnected carrier, so it is totally disconnected. Since the coordinate map has totally disconnected fibers, every preconnected subset with a separable underlying subspace is a singleton.

Endpoints:

* `TopologyByExample.isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace`
* `TopologyByExample.Conj5Complete.isNonseparablyConnected hCH`

Targeted `lake build --wfail TopologyByExample.Wip.Conj5CompleteNonseparablyConnected` and endpoint environment lint passed. The two endpoint axiom reports list exactly `propext`, `Classical.choice`, and `Quot.sound`. CH remains an explicit hypothesis of the actual-space theorem. No new axioms or placeholders.

Consequently no connected separable subspace of this construction can supply the Polish counterexample, even if closedness or completeness of the extracted subspace is discarded.

## Exact defect description for a closed discrete dispersion core

Let X be a space, D a closed discrete subset, and Y=X\D dense. For each nontrivial clopen H of Y define

    delta(H) = D intersect cl_X(H) intersect cl_X(Y\H).

For A subset D put X_A=Y union A. Then X_A is connected if and only if A meets delta(H) for every nontrivial clopen H of Y.

If A misses delta(H), each point of A lies in the closure of exactly one of H and Y\H. Assign it to that side. The closures of the two sides are complementary in X_A, and each side is closed there; this is a separation. Conversely a separation of X_A restricts to a nontrivial clopen partition of dense Y, and no point of A belongs to the resulting defect. In fact discreteness of D is unnecessary for this equivalence: density of Y suffices.

This gives a precise hypergraph of connectivity obstructions on D. It does not, on its own, turn the family of connected partial spaces into an ultrafilter, and two connected partial spaces share all of Y, so their existence does not contradict biconnectedness.

## Descriptive-set limitation

The collection of clopen subsets of a non-locally-compact Polish Y does not automatically have a standard-Borel parameterization with Borel evaluation. Coding complementary open sets produces a universal covering condition over all points of Y; that condition is generally coanalytic. Projecting the resulting code relation to the subsets delta(H) of the countable core has a Sigma^1_2 upper bound by this naive coding, not an analytic bound. No Baire-property conclusion for the defect family is justified from this calculation alone.

Likewise, the actual carrier is a transfinite union of compact Cantor pieces, but an analytic subset of such a union need not be bounded in the construction order merely because it is analytic. The proof above avoids that unproved assertion by using countably many open bulks upstairs.

A narrow search for an exact analytic-connected-partial-composant-transversal theorem did not identify a usable primary result; no such result is being assumed.

## A concrete tree coding warning

Let B=N^N and let E be its countable dense set of eventually-zero sequences. The set of binary colorings of E that extend continuously to B has an explicit well-founded-tree reduction. Given a tree T on N, encode an active successor n by the digit n+2. At the first digit 0 or 1, color an eventually-zero sequence by that digit if its preceding decoded active prefix belongs to T; color it 0 if it has already exited T. Every E point reaches a terminal digit after finitely many steps, so each output coordinate depends on finitely many membership questions about T.

If T is well-founded, every infinite sequence eventually either exits the active tree or reaches a terminal digit; the color is consequently locally constant there, and the coloring extends. If T has an infinite branch, its encoded active branch is approached by eventually-zero sequences ending with either terminal digit, so extension is impossible. Thus the tree-to-coloring map is continuous and extends exactly for well-founded trees.

This does not yet give a closed-discrete-port example: E is dense in B, not closed discrete. A possible realization is to remove countably many generic vertical fibers from the Polish upper-strip seed, keeping every midpoint coordinate, and identify the surviving clopen quotient with a Baire horizontal base. Survival of the crossing proof under removal of whole fibers has not been checked, so this realization remains only a candidate. The explicit coding itself is independent of that candidate.

The reduction extends to **any** countable dense E in Baire space, without invoking countable dense homogeneity. Enumerate E as (e_n). In coordinate n, permute the alphabet so that e_n(n) is sent to 0. The resulting coordinatewise homeomorphism ensures every E point has some terminal digit 0 (possibly after an earlier terminal digit 1). The same finite-bit coloring construction then applies. Density supplies both terminal-color witnesses in every active cylinder.

The trace family also has the direct coanalytic upper bound:

    chi extends iff for every x there is a basic neighborhood U of x
    on which chi restricted to E intersect U is constant.

Failure is witnessed by one x such that every basic neighborhood contains two E points of opposite colors, an analytic condition. Thus this family has the usual coanalytic-complete complexity, with the explicit reduction above carrying the lower bound.

P3 has now written the exact geometric realization in [p3](p3.md), and N independently checked it. Whole-fiber removal preserves the crossing proof using the relative Polish G-delta base and restricted closed rows. The retained upper fibers at boundary-port coordinates force the missing right continuity, so the clopen quotient is exactly P and the port trace algebra is exactly C(P,2)|E. Thus the closed-discrete-port realization and the tree reduction are independently checked prose mathematics; neither is Lean-formalized here.

## Exact countable closed-partition boundary

A connected Polish space **can** have a nontrivial countable partition into closed sets. The primary publisher abstract of Stefan Mazurkiewicz, *Sur les continus plans non bornés*, Fundamenta Mathematicae 5 (1924), 188–205, DOI 10.4064/fm-5-1-188-205, explicitly states existence of a closed connected unbounded planar set with a countably infinite partition into nonempty closed sets. Such a planar closed set is Polish.

Primary link checked: https://impan.pl/en/publishing-house/journals-and-series/fundamenta-mathematicae/all/5/0/92520/sur-les-continus-plans-non-bornes

Cater and Daily, *Covering Metric Spaces with Closed Sets*, Rocky Mountain J. Math. 22 (1992), 109–115, p.109, also explicitly state that their complete connected locally connected extension of Sierpinski fails if local connectedness is removed. They cite Sierpinski, *Sur quelques propriétés topologiques du plan*, Fund. Math. 4 (1923), 1–6. The Mazurkiewicz primary abstract already settles the exact separable-complete boundary.

Important qualification: a partition into closed fibers produces a countable T1 quotient, but does not automatically produce a Hausdorff quotient. Therefore this observation alone does not settle the stronger proposed route through a continuous map to a countable Hausdorff carrier. No claim of equivalence between those two questions is justified.

Root reviewed and accepted the mathematical proof of the new nonseparably-connected module; root owns any final corollary, tracked-note update, and checkpoint. Literature lane stopped as requested.

## Closed equivalence relations with countably many classes: a direct counterexample

The stronger proposed obstruction is also false if the fibers are not required to be totally disconnected. Here is the elementary first-cobweb construction, without an iteration.

Take any countable first-countable connected Hausdorff space Y; the repository already contains Golomb and Gustin spaces with these properties. For each y choose a nested countable neighborhood base, and encode it by a positive premetric d(y,z) in (0,1/2] for z different from y, with d(y,y)=0. Its small balls are a neighborhood base at y. No triangle inequality is required.

Let G be the metric realization of the countable directed complete graph: each ordered pair (x,y), x different from y, supplies a separate unit interval from vertex x to vertex y, and G has its shortest-path metric. It is separable and complete. For completeness, a Cauchy sequence either eventually stays on one edge away from its endpoints, or has distance tending to zero from the vertex set; the vertices are 1-separated, so the latter sequence converges to one fixed vertex.

On the edge from x to y retain the initial closed segment of length 1-d(y,x), and let S_x be the union of all such segments based at x, together with x. The S_x are disjoint connected stars. Set X=union_x S_x. The complement G\X is the union of the open terminal gaps in the directed edges, so X is closed in G and is Polish.

Define pi:X->Y by pi(S_x)={x}. Away from graph vertices it is locally constant. For epsilon<1/4, the image of the metric epsilon-ball about a vertex y is exactly the premetric epsilon-ball at y: each other label x occurs precisely when the retained endpoint on edge x->y has distance d(y,x)<epsilon from y. Thus pi is continuous and quotient. If X had a clopen separation, each connected star would belong wholly to one side; the quotient property would then give a clopen separation of Y. Hence X is connected.

Since Y is Hausdorff, E={(u,v):pi(u)=pi(v)} is closed in X times X. There are countably infinitely many classes. Each is a nondegenerate connected star. Therefore connected Polish plus a closed equivalence relation with countably many classes does not force a trivial relation. The total-disconnectedness/light-fiber condition is essential to any remaining obstruction; this example does not satisfy it.

## A valid locally compact boundary

For comparison, if X is connected, locally compact, sigma-compact and Hausdorff, no nonconstant continuous map X->Y to a countable Hausdorff space exists. Choose a compact exhaustion K_n whose interiors cover X. Each compact image f(K_n) is countable compact Hausdorff, hence zero-dimensional. A clopen separation of two image points in f(K_0) extends successively across the closed compact inclusions f(K_n) subset f(K_{n+1}). The compatible union C has f^{-1}(C) clopen on every K_n, hence clopen in X by the interior cover. This contradicts connectedness.

The same proof applies directly to a closed equivalence relation with countably many classes on such an X: use the compact Hausdorff quotients K_n/E instead of f(K_n). Their inclusion maps are continuous injections between compact Hausdorff spaces, so they are closed embeddings.

## Quotient-topology complexity on a countable carrier

For a fixed countable closed partition (F_n) of Polish X, the final quotient topology on N has a coanalytic code. Fix a countable basis (B_i), and let L_i={n:B_i intersects F_n}. For A subset N, put O_A=union{B_i:L_i subset A}. Then A is quotient-open exactly when F_n subset O_A for all n in A. Failure is witnessed by a point x in some F_n, n in A, such that every basis neighborhood of x has a label outside A. This gives an analytic witness relation for failure, hence the coanalytic upper bound. It does not give an analytic topology or a Baire-property conclusion for families obtained by another projection or universal quantification over quotient-open sets.

## Remaining light-resolution boundary

The first-cobweb counterexample does not decide whether a connected Polish space can carry a closed equivalence relation with countably many totally disconnected classes. Any such space must be punctiform: if K is a compact continuum, its intersections with the countably many closed classes form a countable closed partition of K; Sierpinski forces K into one class, and total disconnectedness makes K a singleton. Connected Polish punctiform spaces exist, so this consequence alone is insufficient.

The two-closed-TD-piece examples also do not answer this boundary because the pieces overlap on the countable bridge set. Resolving the overlap by assigning each bridge point to one side destroys closedness of the other side. An actual light cobweb would need an infinite port-trace mechanism replacing the connected-star argument. No such mechanism has yet been proved here.

## Finite-fiber quotients: a Hausdorff nonregular fan

The new parcel asks whether a zero-dimensional Polish V can have a nontrivial connected Hausdorff quotient with finite fibers, only countably many nonsingleton fibers, and closed discrete off-diagonal relation E. No complete answer is obtained here yet. The following explicit example rules out replacing Hausdorffness by regularity without proof.

Let A consist of p and points a_(n,m), for positive integers n,m. Give A the complete ultrametric with d(p,a_(n,m))=2^(-n) and distance between distinct nonroot points equal to the maximum of their distances to p. Thus each fixed-n row is uniformly discrete, while all rows with large n lie uniformly near p. Let B be the topological sum, over n, of convergent sequences {b_n} union {b_(n,m):m>=1}, with b_(n,m) converging to b_n. Put V=A disjoint sum B. This is countable zero-dimensional Polish.

Identify a_(n,m) with b_(n,m), writing z_(n,m) for the quotient point; retain p and every b_n as singleton fibers. Every nonsingleton fiber has size two. The ordered off-diagonal relation is closed discrete: a convergent sequence of pairs with its second coordinate in B must eventually use one fixed B_n, but the corresponding A row has no accumulation point. Pairs with second coordinate in A are handled by symmetry. All individual pairs are isolated.

The quotient is Hausdorff and totally separated. Every z_(n,m) is isolated and closed, and each branch

    T_n = {b_n} union {z_(n,m):m>=1}

is clopen: its preimage is the open-and-closed B_n component together with the isolated A row n, and that row is also closed in A. These sets separate every two distinct quotient points.

Nevertheless the quotient is not regular. The set D={b_n:n>=1} is closed because its preimage is closed in V. If U is any neighborhood of p, its preimage contains every a_(n,m) for all sufficiently large n, uniformly in m. Hence U contains all corresponding z_(n,m), and its closure contains b_n for all those n. Thus no neighborhood of p has closure disjoint from D, despite p not belonging to D.

Consequently the general obstruction, if true, must at most assert total separation rather than a clopen basis or regularity. The example is not connected; its branch clopens explain the failure.

## Compact-source boundary for the same quotient question

For any quotient in the parcel, the image of each compact subset K of V is zero-dimensional. Indeed E intersect (K times K) is a closed discrete subset of a compact metrizable space, hence finite. The continuous map K to q(K), with q(K) Hausdorff, is closed. It identifies only finitely many nonsingleton finite classes. A clopen neighborhood of any whole fiber can be chosen to avoid every other nonsingleton class, or include those finitely many classes entirely as required. Thus its image has a clopen neighborhood basis.

In particular, if V is locally compact (and hence admits a compact exhaustion whose interiors cover V), the full quotient is zero-dimensional. For a more general usable form, assume V admits a countable compact cover (K_n), increasing, such that its topology is final with respect to the inclusions K_n→V. Then q(K_n) are increasing compact Hausdorff zero-dimensional subspaces, and Y has their final topology. A clopen separation of two points in one q(K_n) extends successively to all later q(K_m), since clopen subsets of a closed subspace of a compact zero-dimensional space extend to ambient clopens. The compatible union is clopen in Y. This proves total separation (and rules out connectedness) under that compact-final-cover hypothesis. Mere sigma-compactness without the final-topology condition is not being used.

## Positive resolution of the finite-fiber quotient parcel

The complete construction is recorded in [n-quotient](n-quotient.md). P2 independently audited the ultrametric completion, closed-discrete matching, source-component retractions, extension of disjoint saturated open neighborhoods, finite-stage and final Hausdorffness, fair scheduling, and connectedness; all passed on 2026-12-04.

There is a nontrivial connected Hausdorff quotient Y of a zero-dimensional Polish V, with fibers of size at most two, only countably many nonsingleton fibers, and closed discrete ordered off-diagonal relation E in V squared. The construction iterates double-fan gadgets. Each gadget forces equal values of every continuous binary (indeed real-valued) function at its two apices, while allowing disjoint open neighborhoods of them. A fair star schedule forces equality on a countable dense set of source nodes. Fresh separated B components make the matching closed discrete even after completion. Source-only retractions extend two disjoint OPEN saturated labels while leaving each fresh B root unlabelled, proving Hausdorffness without asserting quotient retractions or regularity.

The resulting matching cut subgroup is Fin-free. However parity of the sequence index splits the matching into two individually sufficient subfamilies, so this construction does not supply the required nonsplitting subgroup or a biconnected Polish counterexample. The construction and audit are prose mathematics only.

## Obstruction to the completed-fan strategy

[n-fan-splitting](n-fan-splitting.md) proves that the splitting is inherent to any countable list of subsequence-stable fan certificates which already forces constancy on a dense set. Arbitrarily overlapping infinite sequence legs can all be retained infinitely in both colors by diagonalization. Finite-path substitutes also split when each requested approximation can avoid a prescribed finite edge set.

The stronger new lemma is that any countable family of infinite-dimensional subspaces of the countable Boolean vector space admits a partition whose BOTH colors contain an infinite-dimensional subspace of EVERY listed space. The proof dovetails finite monochromatic spans, adjoining a fresh vector supported above all coordinates used so far. P2 independently checked this fusion argument and found no gap. Thus countably many fixed Hindman or finite-unions contexts cannot repair the completed-fan construction either. Essential uncountable completion-branch conditions remain a possible route, but no realization of them has been produced.

This archived notebook was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
