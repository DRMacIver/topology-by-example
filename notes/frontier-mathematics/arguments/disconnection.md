# Clopens and disjoint open sets

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Clopen splittings are central. The hypotheses on closures of open sets and of cozero sets are distinct.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O027

**Example.** [Lean term for this direction](../terms/o016.md#o027).

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [ω-bounded](../../../content/properties/omega-bounded.md)

Take Y to be two copies of [0,ω₁) in the order topology, coarsened by retaining only the empty set and those ordinary open sets containing a tail of the second copy. All nonempty opens meet each other. The first copy is closed and retains its noncompact ordinary topology, since one may always add the second copy to its open sets.

Every countable subset lies in two bounded closed initial segments whose union is closed and compact, by comparison with the ordinary topology. Now X=Y^ℕ has cardinal c since 2 ≤ |Y| ≤ c. Its nonempty open sets still pairwise meet, so their closures are the whole space. Each countable set lies in a closed compact product of the indicated bounds, hence has compact closure. No compact subset contains a basic open box, since that would project onto noncompact Y in an unrestricted coordinate.

**Informal check**

Every nonempty open of the coarsening contains a tail, yet its closed first copy still witnesses noncompactness. The two bounded initial segments are compact in the old topology and closed in the new one. Their coordinate products therefore contain countable sets with compact closure. The countable power has size continuum, remains hyperconnected, and an unrestricted coordinate rules out compact neighbourhoods. I count the specifically coarsened ordinal sum followed by the power construction as a specialized example.

### O093

**Example.** [Lean term for this direction](../terms/o092.md#o093).

**Required**  [Baire](../../../content/properties/baire.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Submetrizable](../../../content/properties/submetrizable.md) · [Torsion homeomorphism group](../../../content/properties/torsion-homeomorphism-group.md)

**Excluded**  [2-Markov Menger](../../../content/properties/2-markov-menger.md)

Let P be Baire space ℕ^ℕ and S the Stone space of the complete Boolean algebra RO(P) of regular opens. S is extremally disconnected by completeness. There is a canonical dense subspace S' mapping continuously onto P via π, obtained by keeping ultrafilters containing one basic cylinder at each length and reading off the branch.

Every branch lifts by extending its neighbourhood filter. Each fibre has at least two points, since unions of alternate successive clopen annuli around the branch can be chosen on either side. Any subset choosing exactly one lift per branch is dense in S, because every nonempty regular open contains a cylinder and the whole fibre over each point of that cylinder lies in its Stone clopen.

Such a section X is extremally disconnected (a dense subspace of an extremally disconnected space) and submetrizable. It is Baire: every dense open in X contains the preimage of a dense open in P, by collecting the basic cylinders whose full lift lies in that open, using the same cylinder argument inside every target cylinder. Thus any countable intersection meets every basic open in X. The continuous surjection onto P prevents Menger by the sequence of covers bounding successive coordinates of P, hence prevents 2-Markov Menger.

Choose the section rigidly. Homeomorphisms of X extend to S, since the clopens of X are exactly traces of clopens of S by taking closures, with unique extensions by density. Apply Stone duality. There are at most c automorphisms of RO(P), since the algebra has size at most c and every element is the supremum of a subfamily of the countable cylinder basis.

For a nonidentity homeomorphism h of S choose nonempty disjoint clopens A,B with h(A)=B. On a comeagre set of branches x, h maps the entire fibre of x into one fibre of some y. Indeed for each length, the inverse images of the clopens for all cylinders of that length have dense open union in S. The union of cylinders whose full Stone clopen is inside an individual such preimage is dense open in P.

Intersect over lengths. The same argument lets us ensure y belongs to the comeagre set of good branches for h inverse, by requiring in addition that h sends the original fibre inside the lifted dense open unions defining this latter set. Consequently the correspondence is injective on this comeagre set, since the inverse determines x.

Restrict x to a cylinder lifting into A and ensure y is in a cylinder lifting into B by the same dense-open argument inside B (the cylinders there form a dense union). Then x and y differ and c many such pairs are available. At stage less than c choose a pair with both branches fresh. Select a lift a of x and a lift of y different from h(a). Fill all remaining fibres arbitrarily after the recursion. No nonidentity h preserves X, so its homeomorphism group is trivial.

**Informal check**

Lifted cylinders are a π-base of the Stone compactum. A section is dense, inherits extremal disconnectedness, and maps continuously and bijectively onto Baire space. Dense section opens contain lifts of dense base opens, proving Baireness. The coordinate covers rule out even Menger. Every clopen of the section extends uniquely because disjoint open traces have disjoint closures, so Stone duality extends homeomorphisms.

The countable order-dense cylinders bound the automorphism count. Restricting to branches good for the map and whose images are good for the inverse gives injective branch pairs on a comeagre set. Restriction to disjoint source and target clopens still leaves continuum many, and each target fibre has another lift. The recursion therefore enforces rigidity. This is non-immediate.

## Proposed constructions

### A010

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Has a countable $k$-network](../../../content/properties/countable-k-network.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Punctiform](../../../content/properties/punctiform.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Start with Cantor space C. Choose distinct vertices d_s in the cylinders indexed by all finite binary words s, and join each d_s to its two children. This is a connected graph on a dense subset of C. Degrees are finite and only finitely many edges exceed any given positive length. For each edge e add a disjoint block S_e indexed by ℕ, converging to both endpoints of e.

Join consecutive terms of S_e by graph edges and repeat this operation for all new edges, through all finite stages. Precisely, a set is open if its trace on C is open and whenever it contains either endpoint of an edge it contains a tail of the associated block. This is T₁ and induces the usual topology on C (extend opens by all new points).

In particular points of C have no countable neighborhood. Real continuous functions agree at endpoints of every edge, so are constant on C by density, and on each successive block by the consecutive edges and convergence to the preceding level. Thus the space is basically disconnected.

A set with at most one point per added block and no point of C is closed discrete since all its subsets satisfy the closed-set test (closed trace on C and both endpoints present whenever infinitely many block terms are present). Thus a compact subset meets only finitely many blocks. If it meets any, a term from a deepest block is relatively isolated, since its singleton together with all later stages is open.

A compact connected set is therefore a singleton or empty, also using total disconnectedness of C. A countable base of C together with all singletons off C and all tails of all blocks gives a k-network. For a compact set inside an open U, cover the compact trace on the closed C by finitely many base elements in U.

In each of the finitely many blocks met infinitely often, at least one endpoint belongs to the compact set, since otherwise those terms are relatively closed discrete (their only possible additional closure points are the two endpoints). Thus a tail lies in U. Finitely many singletons suffice for the rest.

For hereditary paracompactness it suffices to handle each open subspace O, by extending a subspace cover to ambient opens and taking their union. O is Lindelöf since there are only countably many points off C. For any open cover and x ∈ O, let W be the union of finitely many members covering x and all its graph neighbors belonging to O.

We construct an open V containing x with closure in O contained in W. If x ∈ C start with a clopen neighborhood B in C contained in W, so small that every graph neighbor of a point of B lies in W or outside O. Indeed all sufficiently short edges from close enough points end in W, and the finitely many remaining edges not incident to x can be avoided.

If x is a block term start with {x} at its level, with nothing earlier. At each later stage include in V a tail of each block with an endpoint in V, and no other terms. Choose the tail so that it and its immediate consecutive neighbors are in W, possible by openness. Then V is open. Adjoin to V all its graph neighbors to obtain a closed superset in X.

In each block this only enlarges a tail by at most one term, or adds finitely many neighbors to the starting singleton, and both endpoints of every included tail have now been included. In C the starting clopen set together with its neighbors is closed since edge lengths tend to zero. This verifies the closed-set test, and the enlarged set meets O only in W.

Finally choose countably many such V_i covering O. For each i use the finitely many cover members making up W_i, removing from each the union of the earlier relative closures of V_j. These open sets cover by considering the first closure containing each point, and are locally finite since V_i misses all later sets. This proves the required hereditary paracompactness.

### A026

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [$G_\delta$ points](../../../content/properties/gdelta-points.md)

Let the root p have a child family indexed by ℕ. Join consecutive children by graph edges, give each edge its own fresh child family indexed by ℕ with both ends as parents, and repeat indefinitely, again joining consecutive siblings. The cone of a vertex consists of itself and all descendants by any finite number of parent steps.

Add an uncountable set D of isolated points. At each vertex x a basic neighborhood is x together with the full cones of a density-one set of children in each of its finitely many child families, plus a cocountable subset of D when x = p. Density is ordinary asymptotic density on ℕ. These form bases because density-one sets form a filter and cones contain neighborhoods of all their vertices. The cones give countable local π-bases at vertices. Countably many neighborhoods at p still contain points of D.

The space is T₁ and sequentially discrete. Indeed, at x omit the countably many D terms of any sequence. Terms strictly below x in its cones belong to branches determined by either a single first child or two consecutive first children, since distinct sibling cones can overlap only through the family of their common edge.

One term can therefore be excluded by omitting finitely many child indices. For infinitely many terms below x take one child family occurring infinitely often and omit a density-zero set of indices catching all possible first children for infinitely many such terms. This works by a repeated single index or pair, or by taking a sufficiently sparse subsequence of indices and their immediate neighbors. All other terms outside x and its descendants were already excluded. Hence convergence forces eventual equality.

Every real continuous function agrees at the ends of an edge because neighborhoods meet on their common children. It is therefore constant on each sibling family and agrees there with its parents by continuity. Thus it is constant on the whole tree. If zero there, its support on D is countable by continuity at p at thresholds 1/n. If nonzero there, the support contains the tree and all but countably many points of D. Either way the cozero set is clopen.

For paracompactness it suffices to treat open subspaces O, by extending any relative cover to ambient opens and taking their union. At a vertex x of O take a finite union W of cover members covering x and its graph neighbors in O. Choose a basic neighborhood V in W using in each family a density-one set of indices whose immediate neighbors also belong to the original density-one selection in W, possible by shift invariance of density one.

Its closure meets O only in W. In detail the only possible extra points are the opposite parent in each used family and the siblings adjacent to selected children. Other same-level vertices have disjoint descendant families, earlier ancestors can omit the finitely many first branches leading to x or its neighbors, and in a partially used child family a nonadjacent unselected sibling can avoid all selected cones.

Below this level each edge family and all its descendants are either entirely included or entirely missed. At p the omitted isolated D points do not enter the closure. Now choose such V_i for the countably many vertices of O. For each i take the finitely many cover members forming W_i and remove from each all earlier relative closures of V_j.

Add singleton sets of D points outside the union of those closures. This covers by taking the first closure containing a point. It is locally finite since V_i meets only finitely many of the resulting sets, and isolated points lie in only finitely many as well (after the first closure all later sets miss them).

### A034

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [$LC$](../../../content/properties/lc.md) · [ω-Menger](../../../content/properties/omega-menger.md)

Let K be the Stone space of the complete Boolean algebra of regular opens of Cantor space C. It is compact Hausdorff, zero-dimensional and extremally disconnected: the closure of a union of basic clopens is the clopen of their supremum, by distributivity of finite meets over arbitrary joins. Restriction to ordinary clopens gives a continuous surjection f:K→C by ultrafilter extension.

Let G be the dense Gδ of binary sequences with infinitely many ones, homeomorphic to N^N by the successive zero runs. Put X=f⁻¹(G). It is dense since every nonzero regular open contains a nonempty ordinary clopen. A dense subspace retains extremal disconnectedness by taking traces of closures of ambient opens.

As a Gδ in K it is strongly Choquet: write X as the intersection of open O_n and reply with traces of open neighborhoods whose compact closures lie in O_n, the preceding ambient reply and the open representing the opponent's current move. The nested closures give a common point in X and in all moves.

The space is crowded since the atomless K is crowded and X dense. With a clopen base it has only constant paths, excluding LC. The maps onto G and onto its powers are closed with compact fibres by restriction of compact maps, so all finite powers of X are Lindelöf by covering fibres finitely and projecting the uncovered closed remainder.

Pulling back covers {z:z(n)≤m} from N^N defeats ω-Menger by coordinatewise diagonalization. Here is the groupability argument. Each finite power is Lindelöf, so by applying this to the covers by U^r for each r≥1 reduce any ω-cover to a countable one, enumerated without repetition as U_n. For each finite tuple t let H_t be the indices containing the whole tuple.

These sets generate a proper free filter F on N: each is infinite by adding one point omitted by each of finitely many specified members. For each tuple length r the relation H_t⊂B is closed in X^r×2^N, since any violated index gives an open condition. Applying f^r times the identity gives a closed relation in G^r×2^N (restrict the compact product map over that subspace).

Its projection to 2^N is analytic. The union over r is F and is analytic. By the classical Baire-property theorem for analytic sets, F has the Baire property in 2^N. It is meagre: invariance under finite changes makes a nonmeagre such set comeagre, since it is comeagre on one cylinder and finitely many bit flips transfer this to all cylinders of that length.

The bitwise complement image would also be comeagre yet disjoint. Cover F by increasing closed nowhere dense C_k. Successively choose nonempty consecutive finite intervals J_k partitioning N and a pattern on each such that copying that pattern avoids C_k irrespective of the previous prefix. This is possible by extending the pattern successively for the finitely many prefixes, using nowhere denseness. Every filter member meets all but finitely many J_k: otherwise on missed intervals insert the prescribed patterns, obtaining a superset escaping all C_k. Apply this to each H_t to get the required blocks.

Related arguments include [A045](category.md#a045).

### A061

**Proposed construction.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [$T_D$](../../../content/properties/t-d.md)

**Excluded**  [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md)

Take uncountably many disjoint open copies of Z with all upward-closed sets open. Translations and permutations of the copies give homogeneity. Each singleton is the intersection of the corresponding upper and lower rays. Nonempty opens in one copy have full closure there, giving extremal disconnectedness.

In any subspace of a copy the opens are nested, so at most one member of a discrete family is nonempty there. Assign that entire piece to its member for collectionwise normality in every subspace. No nonempty closed set is discrete because it includes a point and all its predecessors with their upward neighborhoods. Thus the extent is countable. The ω-cover by finite unions of copies has no countable subcover at all.

### F022

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Punctiform](../../../content/properties/punctiform.md) · [Totally countably compact](../../../content/properties/totally-countably-compact.md)

**Excluded**  [Stone space](../../../content/properties/stone-space.md)

Take an ordinal θ and a decreasing modulo finite chain (T_α)_{α&lt;θ} of infinite subsets of ℕ with no infinite pseudointersection. To construct it, list all infinite subsets S of ℕ and at each step take an infinite pseudointersection of the previous terms if possible, thinning it so that the current S has infinitely many points outside the new term.

Stop when impossible or at the end. The resulting chain has no infinite pseudointersection and cf θ&gt;ω by diagonalization. Set L_α=ℕ minus T_α. Take an open Cantor space M=2^ω and write v_s=s followed by 1 and then zeros for finite binary strings s. These are distinct and dense. Add one edge point for each pair v_s,v_{si}, i=0,1, of level |s|, and rank points (x,α) for x∈M, α&lt;θ.

At an edge the neighbourhoods consist of itself and open M-neighbourhoods of both endpoints. At (x,α) take a clopen cylinder W about x, all of W in M, all ranks in W×[0,α], and all edges with both ends in W and level in L_α, allowing arbitrary finite point deletions except the centre. These are a base.

At a lower rank β≤α one may remove all edges on the finitely many levels L_β minus L_α, each level finite. The space is T₁. Every continuous real function agrees at the two endpoints of every edge with its value at the edge, hence is constant on the dense tree of vertices in M and then on all of X by density of M.

Thus cozero closures are open. Distinct endpoints and their edge are inseparable from the edge in the sense that each endpoint's neighbourhoods meet every edge neighbourhood, so X is not Hausdorff. For countable spread it suffices to consider a discrete set of rank points. Group them by the countably many possible isolating cylinders W.

In each group each point has only finitely many others of lower or equal rank by the finite deletion rule. Thus each group is countable. Every sequence has a convergent subsequence. Repetitions and terms in M are clear. For distinct rank points take a subsequence with convergent first coordinates and use any common upper bound on their ranks below θ.

For distinct edges thin to strictly increasing levels. Infinitely many of these lie in some L_α by the tower condition. Thin further so their endpoints converge to the same x, possible by compactness and shared prefixes of growing length. They converge to (x,α). A convergent subsequence together with its limit is compact, giving total countable compactness.

To see punctiformity let K be compact. Cover it by the rank neighbourhoods with W=M and no deletions, together with individual edge neighbourhoods and M. A finite subcover shows that the edge levels present lie in some L_α up to finitely many exceptions. Infinitely many levels N are therefore absent entirely.

At each absent N partition M into length N+1 cylinders. Each cylinder contains at most one vertex v_s of depth |s|≤N, by the last 1 in the prefix. Join cells by those edges of K of levels &lt;N. Assign the resulting finitely many component labels to points of K in M, to rank points by their first coordinate, and to edge points by either endpoint.

This is well defined since higher edges preserve the prefix and level N is missing. It is continuous into a discrete finite space, directly by the bases. If K is connected, all the M positions, first coordinates and edge endpoints involved have the same label at every absent N. If two of these positions differ, fix a prefix length d distinguishing them.

At each sufficiently large absent N their two cells must be joined by a path of the lower edges. Since each cell has at most one depth ≤N vertex, this is a genuine tree path using edges of K, and some edge on it has level &lt;d. Fix an absent level N₀&gt;d. For N&gt;N₀ every such path is confined to vertices of depth ≤N₀ because it crosses a low level and cannot cross level N₀.

The two positions therefore belong to the fixed finite set of vertices of depth ≤N₀, by taking arbitrarily long prefixes. In fact all positions belong to that finite set, since every occupied cell has the same component label as those two. Thus whether there are two different positions or just one, only finitely many positions occur.

Then K has only finitely many M points and edge points. Any M point in K is isolated there, and in their absence any edge point is isolated. If only rank points remain, choose a least rank and use a cylinder separating its first coordinate from the other finitely many positions. There is again an isolated point. In this T₁ space a nonempty connected K must consequently be a singleton.

## Proposed obstructions

### A042

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal](../../../content/properties/normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

Non-hereditary Lindelöfness ensures the space is nonempty. Choose x. Since x is nonisolated, applying strong fan tightness to the constant set X minus x gives a countable set A={a_j} accumulating there. Take decreasing open neighborhoods U_n of x with closures missing the first n points. Select one point from A∩U_n for each n by strong fan tightness, obtaining a set B accumulating at x.

Each a_j has a neighborhood avoiding the tail, so B is discrete by T1. Enumerate it without repetitions as b_i. Take pairwise disjoint cozero neighborhoods V_i of b_i, recursively choosing them with closures avoiding x, all other b_j and the earlier closures. This is possible by discreteness, regularity and Urysohn's lemma.

Each union of the punctured V_i for i≥n accumulates at x because the b_i are nonisolated and their tails accumulate at x. Strong fan tightness now yields a set F accumulating at x meeting each V_i in finitely many points and missing b_i. In V_i take disjoint cozero neighborhoods of b_i and of F∩V_i. The two respective countable unions are cozero (use summably weighted bounded defining functions), disjoint, and both accumulate at x. This is impossible since the closure of one is open and misses the other.

### B015

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Has a countable dispersion set](../../../content/properties/has-countable-dispersion-set.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Countable](../../../content/properties/countable.md)

K-analyticity implies Lindelöfness by taking finite subcovers of the compact values and using upper semicontinuity and Lindelöfness of Baire space. Pass to the quotient by indistinguishability. This preserves regularity, Lindelöfness, basic disconnectedness and the given K-analytic presentation by images, since all opens are saturated.

Countable tightness passes too, by lifting sets and closure points. The quotient is regular Hausdorff, hence normal by Lindelöfness. Each fibre is countable since at most one of its indistinguishable points can remain outside the dispersion set. In the quotient, clopens form a base by normality, taking a cozero neighbourhood whose closure lies inside a prescribed neighbourhood and using basic disconnectedness.

Suppose a compact K is infinite. Choose pairwise disjoint clopens U_n meeting K by repeatedly splitting a clopen meeting K infinitely into two pieces, continuing in an infinite piece. For I contained in the naturals let C(I) be the closure of the union of U_n over I. It is clopen since a countable union of clopens is cozero.

Disjoint index sets give disjoint C's since the first closure is open and misses the second union. Take infinite sets I_α for α&lt;ω₁ decreasing modulo finite with I_α minus I_{α+1} infinite. Split at successors and take an infinite diagonal pseudointersection at countable limits. In K choose q_α a cluster point of distinct representatives of K in the U_n indexed by this difference.

It belongs to C(I_β) for β≤α and lies outside it for β&gt;α by almost inclusion or almost disjointness and the clopen property. By compactness a point lies in the closures of all tails of these q's. It belongs to every C(I_β), whereas any countable subfamily of q's misses one such clopen, contradicting countable tightness.

Thus all compact subsets are finite. At every f of Baire space some neighbourhood has finite union of compact values, since otherwise one can choose f_n tending to f with distinct representatives, and their union with the value at f is compact by upper semicontinuity. A countable such neighbourhood cover proves the quotient countable, so X is countable too.

### D033

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Separable](../../../content/properties/separable.md)

**Excluded**  [σ-closed-discrete](../../../content/properties/sigma-closed-discrete.md)

Monotone normality gives regular Hausdorff separation (shrink the operator inside its argument and use μ(y,X minus {x}) at points y outside a given neighbourhood of x) and hence, by normality, complete regularity. Basic disconnectedness precludes an injective convergent sequence. Otherwise pass to a subsequence with pairwise disjoint cozero neighbourhoods, by shrinking successively at the limit and choosing the next point in the shrinking neighbourhood.

The even and odd unions are cozero by uniformly summable bounded functions, but their closures intersect at the limit, contrary to openness of the closure of the even union. Thus any convergent sequence is eventually its limit.

Fix countable dense D. For finite F⊂D put K_F equal to the intersection of all open V for which some y in V has F⊂μ(y,V). Given x in open U, some finite F inside D intersect μ(x,U) forces x in K_F. Otherwise exhaust that intersection by increasing finite F_n and choose witnesses y_n,V_n with F_n⊂μ(y_n,V_n) and x outside V_n.

For every neighbourhood W of x a point of D lies in μ(x,W) intersect μ(x,U), so eventually μ(y_n,V_n) meets μ(x,W). The defining implication forces y_n in W. Thus y_n→x though no y_n equals x, a contradiction. Now x in K_F⊂U gives a countable network. Making network elements open as a subbase gives a finer second countable T₁ topology, which must be discrete because it still has no injective convergent sequence. Hence X is countable and a countable union of closed discrete singletons.

### D099

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Second category](../../../content/properties/second-category.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

Strong KC gives T₁, and collectionwise normal gives normality, hence regular Hausdorff separation. Some open subspace with a countable network must be nonmeagre in itself. Indeed each local k-network gives a network by singleton compacta and restricts to an open neighbourhood. If all these opens were meagre, take a maximal pairwise disjoint family of such opens.

Its union is dense and meagre by combining the n-th nowhere dense pieces across the disjoint opens, with the boundary nowhere dense. This contradicts second category. In the nonmeagre open subspace a point avoids all boundaries of closures of network members. At that point the interiors of the closures give a countable local base, by regular shrinking and then network refinement.

This is a first countable point of X. With no isolated points it admits a sequence of pairwise disjoint open sets converging to it, obtained by successively shrinking along the base and excluding a closed neighbourhood of a different point. Take a nonempty cozero subset of each by complete regularity. Even and odd unions are disjoint cozero sets (use uniformly summable bounded functions) whose closures both contain the point. In a basically disconnected space the open closure of the even union misses the odd union and thus its closure, a contradiction.

### E004

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Ordinal space](../../../content/properties/ordinal-space.md)

Strong KC closes singletons, so collectionwise normality gives normal Hausdorff separation. If a compact subspace C were infinite, choose points d_n of C in pairwise disjoint cozero sets U_n in X. Indeed one can retain an accumulation point in C and recursively separate it from another point in the retained open neighbourhood, using complete regularity.

For A contained in the naturals the union of U_n for n in A is cozero by a uniformly convergent weighted sum of bounded witnesses, so its closure H_A is clopen. It meets D = {d_n} exactly on the indices in A. Take an uncountable almost disjoint family of infinite A (the initial segments of distinct binary branches), and for each choose an accumulation point p_A of the corresponding d_n in C.

Then p_A belongs to H_A and no H_B for a different B, since H_B is clopen and only finitely many of those d_n are in H_B. In the subspace D together with all p_A the singletons of the p_A form a discrete closed family, as witnessed by the H_A and U_n. Disjoint open expansions contradict density of the countable D.

Thus all compact sets are finite. For each index f of the K-analytic presentation some neighbourhood of f has finite union of values. Otherwise one can choose g_n tending to f and distinct x_n in K_{g_n}. The sequence is eventually in every open set containing the finite K_f. If K_f is empty this is impossible.

Otherwise choose disjoint open neighbourhoods of its points, retain a subsequence in one, and shrink that one arbitrarily while keeping the others fixed. This gives a convergent injective subsequence, an infinite compact set with its limit. By second countability of Baire space a countable collection of these finite-union neighbourhoods suffices, so X is countable. A nonisolated point could be removed to give a proper countable dense set, impossible by comparison with X itself under dense homogeneity. Every countable discrete space is an ordinal space, using a finite ordinal or omega.

### E042

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

Normal Hausdorff implies functional Hausdorff, and basic disconnection separates the closures of disjoint cozero sets since the closure of one is open and misses the other. I use only functional Hausdorff separation, countable extent, countable strong fan tightness and the disjoint-closures condition on disjoint cozero sets.

Strong fan tightness gives countable tightness by the constant sequence. On any countable set there is a continuous real function on X injective on that set. Indeed take countably many bounded functions separating pairs and sum them with geometric weights times coefficients from the unit interval. In the compact metric coefficient cube the equal-value constraint for any pair is closed nowhere dense, by varying a separating coefficient.

Use Baire. If x adheres to A not containing x, first take a countable witness C, then such a function f on C together with x. Apply strong fan tightness to C intersected with the inverse images of the radius 1/(n+1) intervals about f(x). The chosen set still adheres to x and its distinct values are discrete away from f(x), with no other possible accumulation value.

This works with any prechosen such separating f. Now if x adheres to the other nonisolated points, apply the construction to obtain distinct nonisolated d_n with x in their closure and with pairwise disjoint cozero neighbourhoods U_n obtained from disjoint intervals about their values. For every m, the union of U_n minus their respective centres over n at least m adheres to x.

Indeed the corresponding tail of centres does by T1, and each centre is nonisolated. Strong fan tightness selects a set B adhering to x from these unions, meeting each U_n only finitely and missing the centres. Within each U_n put d_n and the finite set B intersect U_n into disjoint cozero sets by functional separation of finitely many points and intersection with U_n.

Taking the two respective countable unions gives disjoint cozero sets with x in both closures, impossible. Countable unions are cozero by uniformly convergent weighted sums of bounded nonnegative witnesses. The nonisolated points thus form a closed discrete, hence countable, set. For each such point x choose one countable set C_x of other points adhering to x.

It must be the case that C_x together with x is a neighbourhood of x. Otherwise choose a disjoint countable witness D_x outside it. Apply the selection above to both witnesses using the same function injective on their union with x. The two selected sets of values are separated in the punctured real line since their union is discrete there, so disjoint open sets in that line and hence in the real line pull back to disjoint cozero sets whose closures both contain x.

This is again impossible. The complement of the union of these countably many countable neighbourhoods is closed discrete, hence countable. Thus X is countable. Every countable X has Lindelöf countable power, as the countable product of the discrete topology on its set is second countable and maps continuously onto the given power.

Related arguments include [E053](game.md#e053).

### F079

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Locally separable](../../../content/properties/locally-separable.md)

Strong KC closes singletons, so complete normality gives hereditary normal Hausdorffness and complete regularity. All compact subsets are finite. Indeed, from an infinite compact K take a cluster point and recursively choose disjoint cozero neighbourhoods U_n of points d_n∈K, keeping a disjoint open neighbourhood of the cluster point at each stage for the recursion.

A union of any of the U_n is cozero by a summable series of bounded nonnegative defining functions, so its closure is clopen. Closures for disjoint index sets are disjoint, since each union misses even the other's closure. Take continuum many infinite almost disjoint sets of indices, for example the prefix sets of binary branches, and for each pick a cluster point in K of the corresponding d_n.

It lies in the clopen closure for its index set and in none of the others by finite deletion. These points form a closed discrete set in their union with the countable dense set of all d_n, whose members are isolated there by U_n. Hereditary normality would separate every partition of that closed discrete set by a real function, giving more functions than can be determined on a countable dense set.

Thus compact sets are finite. For each K in a Lindelöf Σ cover, enumerate the countably many network members containing K. If all their finite intersections were infinite, extract distinct x_n from the intersections through n. The sequence is eventually in every open neighbourhood of K. Use disjoint open neighbourhoods of the finitely many members of K to pass to a subsequence in just one, which must converge to its member by shrinking that one neighbourhood in the union.

This gives an infinite compact subset. Consequently each K lies in some finite set obtained by a finite intersection from the countable family. Their union is countable, so the space itself is separable, contradicting the local requirement.

## Partial results and failed approaches

### A025

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

A CH approach works conditionally. Take K the Stone space of the complete regular-open algebra of 2^{ω₁}. It is extremally disconnected and ccc, with a π-base of cylinders, and the algebra has size continuum under CH since regular opens are determined by countable dense unions of cylinders. Enumerate the dense open countable cylinder unions in ω₁ stages; each dense open contains such a union.

Choose points meeting all earlier tasks and visiting each cylinder uncountably often, always with distinct projections to the first ω coordinates. This is possible by compact Baire category since each such projection fibre is nowhere dense. The resulting dense X remains extremally disconnected and every closed nowhere dense subset meets X countably.

Choosing countably many opens dense in any open union leaves only countably many boundary points, giving hereditary Lindelöfness, hence hereditary collectionwise normality by regularity and paracompactness of regular Lindelöf spaces. The injection to the countable cube gives a Gδ diagonal. A countable π-base would yield one of cylinders by refinement, impossible by using a fresh coordinate. I cannot remove CH or exclude unrelated examples consistently.

### A099

**Partial result or failed approach.**

**Required**  [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Regular](../../../content/properties/regular.md)

Under CH the following construction works. Use the Stone space of the atomless Lebesgue measure algebra, compact zero dimensional and extremally disconnected by completeness of the algebra. Enumerate all countable sequences of clopens with join one in the algebra, in ω1 steps. At stage α pick a point meeting the union for each earlier sequence, and lying in the αth nonempty clopen in a separate enumeration.

These are conull open requirements besides the positive clopen. Also choose distinct dyadic codes for all selected points by avoiding earlier fibres of the map to Cantor space defined by the binary partitions, each fibre being null. The selected set X is dense, thus extremally disconnected by intersecting closures of open sets with X, and totally separated.

Any open family in the ambient Stone space has a countable subfamily with the same clopen join by ccc. The difference between this join and the countable union meets X countably, by including the complement of the join in the enumerated sequence. Consequently any union of relative opens reduces to a countable subunion, so X is hereditarily Lindelöf and has countable spread. The dyadic code map is injective and continuous into Cantor space, giving Gδ points. The set is regular and has cardinality c. I have no unconditional construction and no consistency proof of nonexistence.

Related arguments include [A030](game.md#a030), [A031](selection.md#a031), [A051](diagonal.md#a051), [A067](symmetry.md#a067), [A079](selection.md#a079).

### C018

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Limit point compact](../../../content/properties/limit-point-compact.md) · [Normal](../../../content/properties/normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [ω-bounded](../../../content/properties/omega-bounded.md)

Starting with N inside βN and iterating through ω₁ stages the addition of one cluster point per sequence gives a countably compact Hausdorff extremally disconnected dense subspace of size at most c, hence with noncompact closure of N. The unresolved requirement is normality. For disjoint closed subsets of this subspace, normality would require their closures in βN to be disjoint, since a separating function restricts to N and extends over βN. The cluster-point recursion gives no control over these intersections outside the subspace.

### C041

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Cardinality equal to $\mathfrak{c}$](../../../content/properties/cardinality-c.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md)

The F-space consequence of basic disconnectedness rules out nontrivial convergent sequences by separating alternating terms in disjoint cozero sets (shrink successive neighbourhoods of the limit and take alternating annuli). Each countable local network therefore forces a countable neighbourhood: the intersection of some finite family of network members containing each point must be finite or one can choose an injective convergent sequence.

Thus the candidate must be locally countable. Countable extent need not make a locally countable space Lindelöf, and I have not excluded an uncountable transfinite construction with ultrafilter accumulation instead of ordinal convergence.

### C106

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

The separable extremally disconnected spaces obtained by taking dense subsets of a Stone space are weakly Lindelöf, but hereditary collectionwise normality obstructs the standard method of putting many relatively discrete ultrafilter points above a countable dense discrete set. Their union would have a closed discrete uncountable family with no disjoint open expansion. I have not shown that every way of violating the countable-power condition produces such a family.

### D052

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Second category](../../../content/properties/second-category.md)

I can get a conditional example under CH. In Cantor space construct a dense Luzin set L of size ω₁, also requiring for every closed nowhere dense F in any finite power that all tuples of distinct sufficiently late points avoid F. To do so list the countably coded meagre requirements in length ω₁. When introducing a requirement also introduce, for every coordinate choice, the meagre exceptional sets where fixing one variable would leave a nonmeagre section, and continue recursively in lower dimensions by Kuratowski–Ulam.

At each step choose a point in a scheduled cylinder avoiding the countably many previously protected meagre one-variable sets and protecting the remaining sections at it. Cycle the cylinders cofinally. This realizes the tuple condition in order of selection.

Lift each point of L to a regular-open ultrafilter extending its ordinary neighbourhood filter. Give L the clopen tests of membership in each regular open's Boolean-algebra element. This topology contains the old topology, and every nonempty basic open contains the ordinary trace of a nonempty open set, since a finite intersection of tests is a nonzero regular-open element and its ordinary points necessarily pass the test.

The closure of any open is the clopen test of the supremum of its basic tests, by density of ordinary traces and the Boolean operations. Thus it is extremally disconnected Hausdorff. In any family of refined open sets the union of their ordinary interiors is ordinary dense in their union and thus misses in that union at most an ordinary nowhere dense trace, which is countable.

Second countability of the old topology then gives a countable subfamily with the same union. Hence the space is hereditarily Lindelöf and regular, so hereditarily paracompact and hereditarily normal. It has Gδ diagonal by the injection into Cantor space. Compact subsets are finite since they embed as ordinary compacta and extremal disconnectedness precludes injective convergent sequences here (separate alternate terms of a subsequence by disjoint open unions).

Every refined nowhere dense subset is ordinarily nowhere dense, since each nonempty ordinary open contains a refined open avoiding it and hence an ordinary patch avoiding it. Thus such sets are countable, giving second category. Every open contains uncountably many points by the construction, so compact subsets have empty interior. I cannot remove CH from this construction or show relative consistency of the opposite answer.

Related arguments include [D025](game.md#d025), [D062](disconnection.md#d062), [D071](sequences.md#d071).

### D062

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

**Excluded**  [Lindelöf Σ-space](../../../content/properties/lindelof-sigma.md)

I can get a conditional example under CH. In Cantor space construct a dense Luzin set L of size ω₁, also requiring for every closed nowhere dense F in any finite power that all tuples of distinct sufficiently late points avoid F. To do so list the countably coded meagre requirements in length ω₁. When introducing a requirement also introduce, for every coordinate choice, the meagre exceptional sets where fixing one variable would leave a nonmeagre section, and continue recursively in lower dimensions by Kuratowski–Ulam.

At each step choose a point in a scheduled cylinder avoiding the countably many previously protected meagre one-variable sets and protecting the remaining sections at it. Cycle the cylinders cofinally. This realizes the tuple condition in order of selection.

Lift each point of L to a regular-open ultrafilter extending its ordinary neighbourhood filter. Give L the clopen tests of membership in each regular open's Boolean-algebra element. This topology contains the old topology, and every nonempty basic open contains the ordinary trace of a nonempty open set, since a finite intersection of tests is a nonzero regular-open element and its ordinary points necessarily pass the test.

The closure of any open is the clopen test of the supremum of its basic tests, by density of ordinary traces and the Boolean operations. Thus it is extremally disconnected Hausdorff. In any family of refined open sets the union of their ordinary interiors is ordinary dense in their union and thus misses in that union at most an ordinary nowhere dense trace, which is countable.

Second countability of the old topology then gives a countable subfamily with the same union. Hence the space is hereditarily Lindelöf and regular, so hereditarily paracompact and hereditarily normal. It has Gδ diagonal by the injection into Cantor space. Compact subsets are finite since they embed as ordinary compacta and extremal disconnectedness precludes injective convergent sequences here (separate alternate terms of a subsequence by disjoint open unions).

Countable closed pseudocharacter follows from the continuous injection, and countable extent from Lindelöfness. A Lindelöf Σ representation would force countability. Code each nonempty finite compact set in its cover by the subfamily of its countable network containing that set. The code determines the set by T₁.

An uncountable family of codes has a nonisolated member in the subspace of the binary countable cube. For distinct codes converging to it, the compact sets eventually lie inside every neighbourhood of the limit compact set by the network condition. Their union with it is then infinite compact, impossible. I do not know a construction avoiding the extra hypothesis or an obstruction in a different model.

Related arguments include [D025](game.md#d025), [D052](disconnection.md#d052), [D071](sequences.md#d071).

### E007

**Partial result or failed approach.** See the [longer treatment](../studies/lindelof-square.md).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Lindelöf square](../../../content/properties/lindelof-square.md)

**Excluded**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

**Earlier argument**

Gδ singletons imply T₁, so complete normality gives a Tychonoff space. Basic disconnectedness rules out injective convergent sequences: one can choose a subsequence in disjoint cozero neighbourhoods by successive separation at the limit, and the alternating countable cozero unions must have disjoint closures. This still allows a countable set accumulating without sequences, as in ℕ with a single free ultrafilter point. That example is countably infinite, and I did not find a way to enlarge it preserving both the Gδ points and Lindelöf square.

### E009

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Stonean](../../../content/properties/stonean.md)

An infinite compact subset would be first countable by compact Hausdorffness and Gδ points. But basic disconnectedness prevents convergent injective sequences by separating alternate terms of a subsequence in disjoint countable unions of cozero neighbourhoods. Thus compact sets are finite, and the selection principle is exactly ω-Menger. Non-Stoneanness and the size restriction now require an uncountable space. I cannot build a hereditarily normal uncountable example with this covering property, or force countability.

### E024

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Separable](../../../content/properties/separable.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

I obtain an example assuming CH. In ordinary Cantor space C choose a dense Luzin set L of size continuum, meeting each nowhere dense set countably, by enumerating closed nowhere dense sets in length omega-one and at each stage avoiding the countably many earlier sets and points, adding a countable dense set as well.

Use the Stone space K of the complete Boolean algebra of regular open sets of C. Its clopen cylinders record membership of a regular open in the ultrafilter. It is extremally disconnected since the closure of a union of cylinders is the cylinder of the Boolean join. Restriction to ordinary clopens maps K onto C, and a cylinder for U contains all fibres over U and projects into the ordinary closure of U.

Choose one ultrafilter over each x in L, or two as specified below, obtaining a dense subspace X of K. Consequently X is extremally disconnected (disjoint relatively open sets lift to disjoint opens by density) and has a countable pi-base from the ordinary cylinders. Every open set of X contains all the chosen points over some ordinary open O, with all other points of the open set projecting into the boundary of O.

Indeed take O to be the union of the regular opens for its constituent cylinders. For an arbitrary family of opens take the corresponding union of ordinary opens. Countably many cover that ordinary union by second countability, and only countably many points over its boundary remain. Thus X is hereditarily Lindelöf, hence hereditarily paracompact, hereditarily collectionwise normal and perfectly normal by regularity.

Singletons are G-deltas and admit countable closed pseudocharacter. A countably compact subspace is Lindelöf and thus compact, and is metrizable by the compact-to-Hausdorff projection when there is just one lift, or first countable by compactness and G-delta points in general. It is finite since no Hausdorff extremally disconnected regular space has an injective convergent sequence (extract terms in disjoint open annuli about the limit and separate the even and odd unions).

With one lift X is separable by its countable pi-base and strongly KC by the compactness argument. It cannot be locally countable since it is uncountable Lindelöf. I cannot remove the Luzin assumption or refute the existence of other examples consistently.

Related arguments include [E010](compacta.md#e010), [E017](diagonal.md#e017), [E018](diagonal.md#e018), [E058](game.md#e058).

### E087

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [ω-Menger](../../../content/properties/omega-menger.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

A compact subspace with infinitely many points would have an infinite discrete sequence in disjoint opens. In the extremally disconnected ambient space the closure of that sequence in the compact subspace would be a copy of βN, since every partition of the sequence is separated by disjoint clopen closures of corresponding open unions.

This is incompatible with hereditary normality. Thus k-covers reduce to ω-covers. I have conditional extremally disconnected examples with the ordinary Menger property from lifting special sets of reals to a measure algebra, but could not verify Menger in all finite powers or decide whether the single-selection property follows.

### F017

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Fully normal](../../../content/properties/fully-normal.md) · [k-Menger](../../../content/properties/k-menger.md) · [Small diagonal](../../../content/properties/small-diagonal.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

The constant sequence of k-covers forces Lindelöfness by applying it to finite unions of an open cover with no finite subcover. An infinite compact subset in this Hausdorff extremally disconnected setting would contain βN, by taking pairwise disjoint open sets meeting the compact subset and using disjoint closures for every partition of those open sets.

Such a compact closure offers no easy countable diagonal base. I could not convert the small diagonal assumption into a useful restriction on noncompact subspaces or derive δ from the k-selection principle. The one-point Lindelöfification has the wrong extremal disconnectedness and it satisfies γ.

### F052

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [KC](../../../content/properties/kc-space.md)

**Excluded**  [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

I obtain the positive side under CH. In R recursively construct a Luzin set L such that L+L is exactly the irrationals. Enumerate the irrationals and all closed nowhere dense sets in ω₁ steps. For each target r add x and r−x avoiding all nowhere dense sets listed so far, and forbidding rational sums with earlier points and with themselves.

This is possible by Baire, since only countably many extra forbidden points and translated meager sets occur. Add a countable dense seed first with the same irrational-sum restriction. In the Stone space of the regular open algebra of a metrizable compactification of R by endpoints, choose one lift of each point of L under the canonical irreducible map.

These lifts form a dense subspace X, hence are extremally disconnected as the Stone space of a complete Boolean algebra is extremally disconnected. X is Hausdorff and KC. Each basic clopen corresponds to an ordinary regular open U and projects between U∩L and its closure intersected with L. In any family of basic clopens choose countably many ordinary opens giving the same ordinary union.

The remaining covered points project into its boundary, which meets L countably. This proves hereditary Lindelöfness, hence hereditary collectionwise normality by regularity and the countability of discrete closed families in a Lindelöf space. Almost Lindelöf follows. Addition of the projected coordinates maps X² onto the irrationals, which are not Hurewicz (in ω^ω use the successive coordinate bound covers and diagonalize), so the power condition fails. I lack either an unconditional construction or consistency of nonexistence.

### F065

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Limit point compact](../../../content/properties/limit-point-compact.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Contains a copy of $\beta\mathbb{N}$](../../../content/properties/contains-beta-nat.md) · [Lindelöf $G_\delta$ modification](../../../content/properties/lindelof-gdelta-modification.md)

Functional Hausdorffness gives Hausdorffness, hence limit point compactness gives countable compactness. The diagonal relation condition gives normality by excluding the products of disjoint closed sets and taking a symmetric square root to separate them. In an infinite compact subspace one can choose a countably infinite discrete sequence of points in disjoint open sets, whose every partition has the sides in disjoint clopen closures by extremal disconnectedness.

Its compact closure would be βℕ, as the closures realize all ultrafilter choices. Thus a witness has only finite compact subsets. I do not know how to promote countable compactness to compactness of such closures, or how to ensure normality and the required failure of Lindelöfness in the modified topology in an incomplete subspace of βℕ.

### F067

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

Gδ points give T₁, and taking a square root of the complement of the two products of disjoint closed sets gives disjoint open expansions, hence normal Hausdorffness. Basic disconnectedness then excludes an injective convergent sequence by splitting a subsequence into alternating disjoint cozero unions.

Compact subspaces with Gδ points would be first countable and consequently are finite. Thus the k-Menger requirement is a finite selection property for ω-covers. A countable crowded ultrafilter tree might supply the lack of dense isolated points but is explicitly excluded by cardinality. I cannot obtain an uncountable basically disconnected space with Gδ points and the finite-power covering property, or exclude it.

### F106

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

Hereditary normality excludes βℕ: the countable dense naturals together with a discrete continuum-sized family of nonprincipal ultrafilters obtained on pairwise almost disjoint infinite sets would violate the count of continuous functions by normal separation. Hence every compact subset is finite, since disjoint open neighbourhoods of a countable discrete sequence inside a compactum would have disjoint clopen closures for arbitrary complementary subunions, realizing βℕ in its closure.

The Hurewicz finite powers imply Lindelöfness of all those powers, so any ω-cover reduces to a countable ω-cover by taking countable subcovers of the covers by nth powers. An infinite groupable family giving eventual capture by finite blocks would still not by itself give the lower-limit closure required for δ. I cannot pass from finite selections to that closure or construct an extremally disconnected hereditarily normal witness where the closure fails.

### F118

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

For a nontrivial fully normal space the deleted square assumption gives Lindelöfness of each puncture by the closed vertical sections, hence of the whole space, and the union with the diagonal then gives a Lindelöf square. Normal Hausdorff separation and a countable subcover of the deleted square by functionally separated rectangles also yield a countable family of functions separating points.

In particular a compact subset is metrizable. Basic disconnectedness precludes nontrivial convergent sequences by disjoint cozero sets on alternating terms, so these compacta are finite. I do not have a way to promote this to Lindelöfness of the infinite power, or an uncountable basically disconnected example with the required compression and bad power.

### O043

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Subparacompact](../../../content/properties/subparacompact.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

An extremally disconnected Hausdorff space has no injective convergent sequence, and in that case the strong KC requirement forces compacta finite by deleting points. A large cocountable topology works for many of these conditions even without Hausdorffness, but subparacompactness fails. In a hyperconnected Baire space for any sequence of refining covers with at least two nonempty members per cover the points lying in at least two members in every cover have dense intersection.

I cannot produce sufficiently separate refinements while retaining extremal disconnectedness and the game and compactness conditions.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
