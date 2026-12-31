# Covers of compact subsets

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

A cover of each point need not contain a member covering each compact set. The arguments often describe the compact sets before analysing covers.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O068

**Example.** [Lean term for this direction](../terms/o068.md#o068).

**Required**  [$LC^1$](../../../content/properties/lc-one.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

On the real plane take the proper closed sets to be countable sets contained in a finite union of lines. This defines a topology. Invertible affine maps act 2-transitively. Every two nonempty open sets intersect, so real-valued continuous functions are constant and the zero-set condition holds. One nonempty member of an open cover misses only countably many points, giving Lindelöfness.

Every nonempty open set U is path connected and simply connected. For a path with prescribed endpoints, or a square filling the prescribed boundary of a path homotopy with fixed ends, assign the interior injectively into the parabola y=x² restricted to U. This is possible by cardinality. The preimage of every proper closed set is closed because it consists of a closed subset of the boundary (the prescribed map there is continuous) and finitely many interior points.

This gives LC¹. On turn n≥1 let A_n consist of the integer points on x=n with y≥n². This set is closed discrete, so the complements of its individual points form a k-cover. Any choice omits one point per turn. These omitted points together meet each line only finitely, by the quadratic bound, hence carry the cofinite topology and form a compact set missed as a whole by every chosen member. Thus k-Rothberger fails.

**Informal check**

The closed sets are stable under the required operations and the affine group acts transitively on ordered distinct pairs. Intersecting nonempty opens force constant real maps, and countable complements yield Lindelöfness. On a path or a homotopy square the pasted boundary is continuous and the parabola interior contributes only finitely many preimages to each proper closed set.

This gives the required local path and relative homotopy condition. Each vertical test set is infinite closed discrete, while a transversal meets every line finitely and hence is compact in the cofinite trace, defeating the selections. This tailored construction requires a new argument.

### O106

**Impossibility.** [Lean term for this direction](../terms/o092.md#o106).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Normal](../../../content/properties/normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md)

Normal Hausdorffness and basic disconnectedness give a clopen base by taking closures of cozero neighbourhoods inside given opens, using Urysohn's lemma. Strong fan tightness implies countable tightness by a constant sequence. Thus the space is extremally disconnected. Indeed for x in the closure of an open O take a countable subset of O witnessing this, cover it inside O by countably many clopens, and use the closure of their union as an open neighbourhood of x inside the closure of O. The union is cozero by a summable weighted sum of indicators.

Fix a point x, possible since the empty space is k-Lindelöf. It is nonisolated. Choose countably many other points A accumulating at x and decreasing clopen neighbourhoods V_n of x starting with X which successively exclude all points of A. Apply strong fan tightness to A∩V_n. The selected set D accumulates at x, is contained in the disjoint shells V_n minus V_{n+1}, and is finite in each shell.

For every n the union of all shells from n onwards minus D has x in its closure. Indeed it is dense in those shells since there are no isolated points, and the tail contains D∩V_n before deletion. Applying strong fan tightness again gives a disjoint set E accumulating at x and finite in each shell. In each clopen shell separate the two finite portions by disjoint opens. The unions over shells give disjoint open sets both having x in their closure, contradicting extremal disconnectedness.

**Informal check**

The empty case is excluded by the covering condition. Normal Hausdorff separation gives cozero neighbourhoods with closure inside a prescribed open. Basic disconnectedness and countable tightness then give extremal disconnectedness via the countable weighted sum. In the clopen shells the first single choices are finite per shell because late choices lie farther in.

Their removal leaves a dense subset of each shell by T₁ and absence of isolated points. The second choices are disjoint from the first and also finite per shell. Separating the finite portions shellwise contradicts extremal disconnectedness at the common accumulation point. The repeated selection and shell argument is non-immediate.

## Proposed constructions

### A018

**Proposed construction.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [F-space](../../../content/properties/f-space.md) · [strategically k-Menger](../../../content/properties/strategically-k-menger.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Let P be the unordered two-element subsets of the rational line and X = P × S for an uncountable set S. At (p,s) a basic neighbourhood contains (i) a cocountable part of its own fibre containing it and (ii) all fibres over pairs lying wholly in either of two small open rational intervals around the respective endpoints of p, apart from an arbitrary countable set of exceptions whose set of rational endpoints is nowhere dense.

Take the intervals disjoint. These sets form a base since nearby pairs have both endpoints interior to the same interval and exceptions on any own fibre are countable. All-pairs cylinders over a single open rational interval are open, and those from a countable interval base form a global π-base by avoiding the nowhere dense exceptions.

Two points over pairs sharing an endpoint have intersecting neighbourhoods by that same avoidance, so real continuous functions are constant along the connected graph of overlapping pairs. This implies the F condition. A homeomorphism of the rational line can exchange any two pairs by realizing the corresponding finite permutation via clopen pieces, and arbitrary fibre bijections can exchange the required points.

Every infinite set contains a countably infinite subset whose set of endpoints is nowhere dense, by taking a subsequence of ordered endpoint pairs converging in the square of the compact extended real line. That subset and all its subsets are closed by the exception rule. Thus compact sets are finite and any relatively compact set in the cover sense is finite too, by the cover consisting of the complement of the closed discrete subset together with isolating neighbourhoods of its points.

For the game, first list one representative per fibre. As play goes on add to the list all points missed within any fibre met by a chosen open set, countably many per turn. Schedule all finite subsets of all lists for later turns by a fixed pairing of stage and enumeration index, choosing each turn a cover member containing the scheduled finite set.

For any finite target replace its never-listed points by their initial representatives and leave the listed points unchanged. Eventually a turn handles this finite request. The chosen set cannot miss any replaced point without listing it. This wins even with one choice per turn.

### B001

**Proposed construction.**

**Required**  [Hyperconnected](../../../content/properties/hyperconnected.md) · [ω-Rothberger](../../../content/properties/omega-rothberger.md) · [Reznichenko property](../../../content/properties/reznichenko.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

On [0,1] let the proper closed sets be the sets with only finitely many ordinary accumulation points. This is a hereditary finite-union ideal of countable sets, so the space is hyperconnected. From the nth omega-cover choose a member containing a prescribed finite subset of the union of the earlier omissions.

Schedule all such requests by enumerating each omission when it appears and at turn n taking the first n points of each earlier enumeration, or all if shorter. Every finite set is eventually covered together, since any of its points ever omitted will eventually be included permanently. If x is outside A and in its closure then A has infinitely many ordinary accumulation points.

Choose distinct such points p_i. For each n choose a fresh finite block from A containing points within 1/n of each of the first n points p_i, disjoint from previous blocks. Every infinite union of blocks has all p_i as accumulation points and so cannot be omitted by a neighbourhood. Every infinite subset contains an infinite ordinary convergent subsequence whose range is closed discrete in this topology.

Hence compact sets are finite. In any proposed K-analytic representation each f must have a neighbourhood on which the union of values is finite. Otherwise choose g_n tending to f and distinct points in K_{g_n} outside K_f, then pass to an ordinarily convergent subsequence. The complement of its range is open containing K_f and violates upper semicontinuity. A countable subcover of the parameter space would now make X countable.

### B051

**Proposed construction.**

**Required**  [CGWH](../../../content/properties/cgwh.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Let K be the Cantor set and B its dense subspace homeomorphic to Baire space, for instance the binary sequences with infinitely many ones. Take the Stone space S of the complete regular open algebra of K with canonical map p to K given by restricting ultrafilters to the clopens of K. The map is continuous onto by the ultrafilter extension lemma.

S is compact Hausdorff and extremally disconnected because the closure of a union of clopens corresponds to the join. X=p inverse of B is dense since every nonzero algebra element contains a nonempty clopen from K. Thus X inherits extremal disconnectedness, since disjoint open traces have disjoint lifts by density.

X is Hausdorff, hence weak Hausdorff. To test closedness let A intersect each compact subset in a closed set. If x outside A is in its closure, separate x from the compact intersection of A with its fibre by a closed neighbourhood H of x in X. Choose a_n in H intersect A whose images approach p(x), using metrizability.

The inverse image of their image sequence together with its limit is compact as a closed subset of S, so the a_n have a cluster point in H intersect A over p(x), a contradiction. This proves compact generation. Each finite power maps perfectly to the corresponding power of B by restricting the compact product map to the full preimage.

Perfect preimages of Lindelöf spaces are Lindelöf by covering each compact fibre finitely and shrinking around its image. Applying this to powers of omega-cover members gives a countable omega-subcover. Relative compactness passes to the continuous image. In Baire space every relatively compact set has finite projections in each coordinate by the coordinate covers. A diagonal choice escapes every countable family of such sets, disproving sigma-relative compactness.

### B098

**Proposed construction.**

**Required**  [k-Lindelöf](../../../content/properties/k-lindelof.md) · [$k_3$-space](../../../content/properties/k3-space.md) · [Regular](../../../content/properties/regular.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Take a continuous surjection q from βℕ onto a compact metrizable space containing Baire space B, for example the countable power of the convergent sequence ω+1, by extending a dense sequence. Let X be the preimage of B. It is regular and the restriction to X is perfect, with preimages of compacta compact.

For any k-cover and compact C in B, take a member containing the preimage of C. Closedness of the map gives an open set about C whose preimage lies in this member. The open set can be reduced to a finite union of elements of a fixed countable base by compactness. Retain one member per such union. This is a countable k-cover by projecting compacta.

For the k₃ test suppose A meets each compact in a relatively closed set. For x outside A choose a closed neighbourhood F of x in βℕ missing A in the fibre of q(x), possible since that intersection is compact. If q(A∩F) accumulates at q(x), a sequence of such images tending to q(x) together with its limit has compact preimage in X, where A∩F is closed.

Its projected intersection would contain q(x), impossible. This gives an open neighbourhood of x missing A. X is Lindelöf by perfectness. For disjoint cozeros U,V in X, each is Fσ and hence Lindelöf. Choose countably many ambient clopens covering U and missing V on X, and likewise for V. Their unions are ambient cozeros defined by nonnegative functions f,g respectively (sum weighted indicators).

The disjoint ambient opens f&gt;g and g&gt;f have disjoint clopen closures by extremal disconnectedness of βℕ. Restrict those closures for the two zero sets. Finally a relatively compact set in the cover sense projects to one in B. Each coordinate of the projection is finite by the cover by coordinate slices, so countably many such sets cannot cover B by diagonalization.

### C097

**Proposed construction.**

**Required**  [Anti-Urysohn](../../../content/properties/anti-urysohn.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Locally σ-compact](../../../content/properties/locally-sigma-compact.md) · [Unique sequential limits](../../../content/properties/unique-sequential-limits.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

Take Y in R consisting of Q and ω₁ distinct irrationals enumerated as x_α. Refine its ordinary topology by declaring Q and each Q ∪ {x_β : β ≤ α} open. Add a point t with neighbourhood base {t} ∪ V for dense open V of ordinary Q. Finite intersections preserve this condition. All points have countable neighbourhoods and hence σ-compact ones.

Countably many open initial segments together with {t} ∪ Q cannot cover, so the cover by all of them has no countable subcover. This rules out K-analyticity, since for each compact K_f one could take a finite cover from the original cover and use the upper semicontinuity condition and Lindelöfness of Baire space to pool countably many such finite covers.

The point t lies in the closure of every nonempty open set, since all such sets have nonempty open trace on Q. Thus anti-Urysohn holds. Limits within Y are unique by the ordinary metric. A sequence converging to both t and a point of Y would eventually lie in Q and converge ordinarily to a real. The closure of those rational terms in Q is nowhere dense as it is contained in the terms plus at most one limit.

Its complementary dense open gives a neighbourhood of t missing that tail, impossible. Finally, in any discrete subspace each irrational member admits an ordinary basic interval excluding all earlier irrational members, by its isolating neighbourhood. No two members can use the same interval, so only countably many occur. The remaining points are countable as well.

### D043

**Proposed construction.**

**Required**  [Completely Baire](../../../content/properties/completely-baire.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Let X be Baire space Y = N^N together with a disjoint uncountable set D. Besides the empty set take as opens all U ∪ (D minus C), with U open in Y and C countable in D. This defines a topology, with Y closed and D open. All nonempty opens are dense, so X is superconnected, and any countable intersection of dense opens is dense by cocountability on D.

A proper closed subset is the topological sum of a closed subspace of Y and a countable discrete part in D, since every countable subset of D is closed. Such a sum is Baire by complete metrizability. Any countably compact subspace meets D only finitely, since otherwise it contains an infinite countable closed discrete subspace.

Its intersection with Y is countably compact metrizable, hence closed there, so the subspace is closed in X. To thin an ω-cover start with E₀ empty in D. For each finite F in E_n choose countably many cover members containing F such that each finite subset of Y lies in one of these members together with F.

This follows by covering each finite power of Y by powers of their traces and using second countability. Adjoin to E_n all their omissions in D, forming countable E_{n+1}. The selected family is an ω-cover because every finite subset of the union of the E_n lies in a stage and points outside the union in D are never missed.

Finally k-Menger would give ordinary Menger by replacing each open cover without finite subcover by its finite unions, a k-cover, and unpacking finite selections (a finite subcover on one turn suffices otherwise). Menger passes to closed Y by adjoining X minus Y to ambient representatives. But on Y the covers by {f : f(n) ≤ m} over m at turn n defeat all finite selections by coordinatewise diagonalization.

### D068

**Proposed construction.**

**Required**  [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [F-space](../../../content/properties/f-space.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

On an uncountable set take the ideal I generated by finite sets and a maximal almost disjoint family M of countably infinite sets. Nonempty opens are complements of ideal sets. They are co-countable and pairwise intersect, so all continuous real maps are constant and all nowhere dense sets are ideal sets, hence closed.

For a sequence of covers without finite subcovers select first a nonempty member in each cover. The union of their complements is countable. Also cover its first n points in round n, using a fixed enumeration. Every point is eventually covered and the unions must have infinitely many distinct values since each is proper.

Tightness in the requested finite-choice sense holds even with single choices. If the common closure point belongs to a set choose it there. Otherwise all sets are I-positive. Split the indices into infinitely many infinite blocks. On each block choose distinct points from the prescribed sets avoiding the finitely many previously recorded members of M, then record a new member meeting the block infinitely by maximality.

The selection is positive, hence dense. Every infinite subset contains an infinite subset B of some member of M. The open cover by complements of B minus one point at a time has no finite subfamily covering B. Thus all relatively compact sets are finite and their countable unions cannot exhaust the space.

### D081

**Proposed construction.**

**Required**  [Completely Baire](../../../content/properties/completely-baire.md) · [Hyperconnected](../../../content/properties/hyperconnected.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

On ordinary Baire space Y = ℕ^ℕ take as proper closed sets the ordinarily closed nowhere dense sets. These form the required lattice since finite unions remain nowhere dense. The resulting X is hyperconnected and Baire, because every countable intersection of nonempty opens is ordinarily dense. Each proper closed subspace has exactly its ordinary closed-subspace topology, hence is completely metrizable, Baire and Lindelöf.

One nonempty cover member leaves such a subspace, so X is Lindelöf and para-Lindelöf. A countably compact subset of X must be ordinarily compact. Otherwise, in the ordinary metric it contains an injective sequence without any cluster point in the subset. If there is an ordinary accumulation point outside the subset, pass to a subsequence converging to it, so the subsequence and that point form a closed nowhere dense set.

If there is no accumulation point in Y the sequence itself is closed nowhere dense. In either case the terms are closed discrete in the subset for the new topology, a contradiction. Ordinary compact subsets have empty interior by unboundedness of the unused coordinates in every cylinder, so are closed in X.

Finally the closed subspace with all even coordinates zero is a copy of Baire space. The nth k-cover of that copy by bounds on its nth free coordinate defeats any one-per-cover choices by diagonalization. These covers lift to X by adjoining the complement of the closed copy, since a compact set intersects it in a compact set. Thus X is not k-Rothberger.

### F007

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [R₁](../../../content/properties/r1.md)

Use a countable connected Hausdorff space B with at least two points. Explicitly take the points (a,b) with a,b rational and b≥0. A basic neighbourhood is the point together with the rational points of the horizontal axis within ε of either a+b√2 or a−b√2. These feet are disjoint for distinct points, giving Hausdorffness.

Every nonempty open set contains a rational interval on the axis. Given two such intervals there is a point with one foot in each, since the ordered pairs of feet are dense among ordered real pairs by the invertible linear formula. It is in both closures, preventing a separation. Fix a base point in B and let Y be the finite-support part of B^ω₁.

It is connected as the union of finite products through the constant point. Every nonempty open subset is uncountable by varying a fresh coordinate. For each bound m on support size and each finite alphabet containing the base point, the corresponding subspace is compact, being closed in a power of a finite discrete set.

It is Rothberger for ordinary covers by induction on m. The first choice covers the constant point and hence all points vanishing on some finite coordinate set. The remainder is covered by finitely many copies of the preceding bound with one coordinate fixed nonzero. Split the remaining innings between them.

This also proves that countable unions of such spaces are Rothberger by splitting the innings, so Y is Rothberger. Refine Y by using open sets minus countable sets as a base. Hausdorffness persists and countable sets become closed. Connectedness persists because disjoint unions of basic neighbourhoods on opposite sides of a separation give disjoint original open sets on restoring the deleted points, as nonempty original open intersections are uncountable.

Ordinary Rothberger persists by using even innings on the restored basic refinements and odd innings on the at most countably many missed points. Wedge two copies at the constant point with the quotient topology. The wedge is Hausdorff by separating from the glued point within each copy, connected, and deleting that point separates the copies.

Countable sets are closed by their preimages, and ordinary Rothberger holds by the union argument. Every finite power is Rothberger as well. Before refinement each finite power is again a finite-support product over an uncountable coordinate set. To justify persistence for powers, induct on the exponent.

Restore deleted points in basic rectangles on even innings. The uncovered set lies in countably many slices fixing a coordinate, each Rothberger by induction, dealt with on odd innings. The wedge powers are finite unions of continuous images of these powers. Countable sets closed forces compact subsets finite by taking a countably infinite closed discrete subset otherwise.

Split the innings of any sequence of k-covers between positive integers n, using ordinary Rothberger on the covers by nth powers of the members to capture every n-tuple. This gives the required k-Rothberger selection, and Hausdorffness gives R₁.

## Proposed obstructions

### A101

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Second category](../../../content/properties/second-category.md)

Monotone normality gives T1 and complete normality by taking the unions of the assigned neighbourhoods of points of separated sets with the complements of the opposite closures. Hence the space is normal Hausdorff and a compact subspace is closed. In any closed subspace two disjoint cozeros have disjoint closures.

Represent them by bounded nonnegative continuous functions and extend their difference by Tietze. The ambient positive and negative loci are cozero with disjoint closures by basic disconnectedness. An infinite compact subspace would contain a countable family of disjoint relative cozero neighbourhoods (split off nonempty open pieces retaining an infinite open part).

Choose one point per neighbourhood. All disjoint subsets of the chosen points have disjoint closures by the cozero separation for their respective countable unions. Their compact closure is therefore βN by the Stone–Čech characterization for a discrete set. This space is not completely normal: arrange N in rows, take one free row ultrafilter per row as B, and let A consist of all free ultrafilters concentrating on some one-per-row transversal.

The row clopens miss A and each transversal clopen misses B, so these sets are separated. The closure of every open neighbourhood of B meets A by choosing a point in that neighbourhood in every row. This is impossible. Thus all compact subsets are finite. For any parameter f in the K-analytic presentation, some neighbourhood of f has K_g contained in K_f for every g there.

Otherwise take g_n tending to f violating the inclusion. The union of K_f and all K_g_n is compact by upper semicontinuity, hence finite, and deleting the finite set of offending points from X gives an open neighbourhood of K_f contradicting upper semicontinuity. Lindelöfness of Baire space now yields countably many finite sets covering X. With no isolated points this T1 space is meagre, contrary to second category.

### B041

**Proposed obstruction.**

**Required**  [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Finite-dimensional](../../../content/properties/finite-dimensional.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Subparacompact](../../../content/properties/subparacompact.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

First k-Lindelöf implies Lindelöf by applying it to finite unions from an open cover without a finite subcover. Let q:X to B identify points with identical clopen memberships, topologizing B by those clopens. This is a zero-dimensional Hausdorff Lindelöf space. For any open O in B, the closure of its inverse image is clopen by extremal disconnectedness and so saturated.

Its image equals the closure of O by continuity and the clopen base. In particular B is extremally disconnected, and it inherits countable strong fan selection for sequences of OPEN sets by lifting to any representative of the target point and projecting the selections.

The isolated points D of B are dense. Otherwise take a nonempty clopen G with none and b in G. Apply the open-set selection to G minus b to obtain a countable set accumulating at b. Take decreasing clopen neighbourhoods V_n of b starting at G, successively excluding all of this countable set. Thus every union of a tail of the shells V_n minus V_{n+1} accumulates at b.

Select from these successive open tail unions a set E accumulating at b, finite in each shell. Delete E separately in each shell. The remaining open parts are dense in their shells because there are no isolated points there. Apply the same selection to their tail unions to get E' disjoint from E, again accumulating at b and finite in each shell. Separate the two finite traces by disjoint opens in each shell and unite over the shells. This contradicts extremal disconnectedness.

In the remainder P=B minus D, countable intersections of neighbourhoods are neighbourhoods. Indeed given decreasing clopen neighbourhoods W_n of b in B, b in P, select d_n in W_n intersect D with b in the closure of their range. This closure is a clopen neighbourhood, and on P it lies in every W_n since only finitely many selected points are outside each W_n.

Consequently countable sets are closed in P. The closed subspace q inverse of P is Lindelöf and countably tight, the latter by constant-sequence fan selection in X and heredity of tightness. The restriction of q to this subspace is locally constant. Otherwise some point is in the closure of countably many points outside its fibre, impossible upon projection. Thus P is countable. Each b in P has a clopen neighbourhood meeting D countably by the same selection with W_n=B. Lindelöfness with the isolated singletons now makes B countable.

Finally every fibre is compact. For each x, every open cover of X has a member containing the entire closure of x: take a refining cover witnessing unique membership of x from subparacompactness, since every neighbourhood of any point of that closure contains x. Thus the closure is compact, and every finite family of its nonempty relatively closed subsets intersects, since otherwise their complements would contradict the same cover property.

Compactness gives a point m in their intersection. Its closure is a minimal nonempty closed set, lies in the fibre of x, and any open containing m contains x. Distinct minimal closed sets are disjoint. In one fibre there can be at most n+1 of them for a dimension bound n. Otherwise take n+2 and the open cover indexed by them in which each member excludes all the other chosen closed sets.

An open shrinking must still meet each respective minimal set. Its members' clopen closures therefore all contain the entire fibre, so the members themselves have nonempty common intersection (each is dense open within the intersection of those clopen closures). This contradicts the multiplicity bound. Each minimal closed set is indiscrete by minimality. Choosing one covering open at a representative of each of the finitely many minimal sets therefore covers the whole fibre, using the property of m. This makes X sigma-compact, contradicting the negative condition.

### C011

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

**Excluded**  [Hemicompact](../../../content/properties/hemicompact.md)

Pass to the quotient by indistinguishability. A uniformizable space has completely regular Hausdorff quotient. The open sets are exactly pullbacks, so basic disconnectedness passes down, as does countable fan tightness by applying it to inverse images. The quotient is Lindelöf by the power hypothesis and projection (the empty case is hemicompact).

It is an F-space since the open closure of one cozero set misses any disjoint open and hence its closure. At a point x, disjoint sets A,B missing x cannot both accumulate at x. Otherwise use fan tightness on constant sequences to make them countable. Choose decreasing open neighbourhoods V_n of x with closures eventually missing each element of A∪B, by regularity.

Use fan tightness on A∩V_n and B∩V_n separately, producing unions D,E of finite choices both accumulating at x. Each is locally finite as a set of points at every point of A∪B, so D and E are separated. They can be enclosed in disjoint cozero sets: enumerate the points on both sides together and at each point take a cozero neighbourhood whose closure avoids the entire opposite set and all earlier opposite closures, by complete regularity.

The two countable unions are cozero, contradicting the F-space condition. In particular every nonisolated x has a countable neighbourhood, since it accumulates on a countable set D missing x and cannot accumulate on its complement minus x. The nonisolated points form a discrete subspace: if x accumulated on other nonisolated points, use the same countable reduction and shrinking V_n construction to obtain a discrete D of those points accumulating at x.

Every d in D then accumulates on the complement of D∪{x}, forcing x to do so too, a contradiction. The closed nonisolated part is therefore countable by Lindelöfness. Local countability and Lindelöfness make the entire quotient countable. Its compact subsets are finite: an infinite countable compact Hausdorff space is first countable by compactness and point separation, yielding an injective convergent sequence, whose two halves contradict the accumulation result.

Finally the inverse images of the successive finite initial parts of an enumeration of the quotient are compact since opens are saturated, and cofinal since compacta project to finite sets. This is hemicompactness.

## Partial results and failed approaches

### A004

**Partial result or failed approach.**

**Required**  [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Locally Hausdorff](../../../content/properties/locally-hausdorff.md) · [strategically Rothberger](../../../content/properties/strategically-rothberger.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

A locally Hausdorff space is T1 and the fixed-point property forces connectedness. Any continuous real image would be connected and Rothberger, so must be a singleton (a nondegenerate interval defeats Rothberger by short interval covers). This rules out regular Hausdorff examples, while the failure of σ-relative compactness also rules out countable ones.

I tried a countable graph of pairs of nonseparable points with punctured rational intervals as their common neighbourhoods, enlarged by one-point Lindelöfizations to obtain the game strategy. Inseparability can force real functions to be constant, but it does not force all self-maps to have a fixed point. I could not prove that last condition or derive a contradiction from it.

### A032

**Partial result or failed approach.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Normal](../../../content/properties/normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

A conditional construction under CH uses the Stone space K of the regular-open algebra of Cantor space with natural projection π to Cantor space, and a dense Gδ therein identified with the Polish group Z^N. Avoid in succession the closed nowhere dense sets of K, using a cofinal family of size continuum obtained by countable unions from a countable π-base.

At each countable stage the images of the earlier forbidden sets are nowhere dense since the projection is irreducible (each nonempty open includes the full inverse image of a nonempty cylinder). For each prescribed group element z choose a pair a,b with a+b=z avoiding all earlier forbidden images by Baire category and lift them.

Also visit all basic cylinders densely. The resulting dense X in K over the group meets each nowhere dense closed set countably, is extremally disconnected and hereditarily Lindelöf by covering open unions densely with countably many members and then covering the remaining countable boundary. Thus it is normal, of countable extent and strongly KC.

Compact subsets are finite since a compact hereditarily Lindelöf Hausdorff space is first countable (points are Gδ), whereas Hausdorff extremal disconnectedness precludes an injective convergent sequence by separating alternating terms into disjoint opens. The k-covers by bounds on absolute values of coordinate n of the projected points defeat finite choices: the sum of two projected points jointly covered by one selected member would have to obey twice the chosen bound in at least one coordinate, yet the sum image is the entire group. I have no argument without CH or for nonexistence in another model.

### B076

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Fixed-point property](../../../content/properties/fixed-point-property.md) · [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Fixed points force a nonempty connected space, and a star-finite refinement on a connected space is countable by paths in its locally finite intersection graph. Thus the space must be Lindelöf. Anticompactness makes k-Menger equivalent to the ω-cover selection here and rules out all infinite compact subspaces.

It also forces every path to have finite image, and the subspace of any Hausdorff candidate cannot have a nonconstant path. Countable spaces automatically satisfy the selection by enumerating finite sets. I cannot produce an uncountable connected strongly paracompact example where all self-maps have fixed points while the finite-set cover selection fails. Constructions that retract to compact connected pieces violate anticompactness.

### C031

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Lindelöf square](../../../content/properties/lindelof-square.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

I can build an example assuming CH, with no argument yet for ZFC or consistency of nonexistence. Work in C = 2^N as a Boolean group and take its absolute K, the Stone space of the complete regular-open algebra. This is extremally disconnected by the join formula for clopen closures. The map π onto C is restriction to the ordinary clopens.

Every regular-open basic clopen [U] contains π⁻¹(U) and is contained in π⁻¹(cl U). Translations lift to K. Pick an ultrafilter u over zero. For a dense subgroup G of C take S = {x+u : x in G}. It is homogeneous by translations, indeed bihomogeneous since these have order two. S is dense in K, hence extremally disconnected and has disjoint clopen closures for disjoint cozeros.

The projection is a continuous injection and preimages of ordinary basic opens form a countable π-base. Under CH build G as an uncountable Luzin subgroup (countable intersection with each meagre set), starting with the finite-support group. At each countable stage adjoin generators avoiding the first countably many meagre requirements under all nonzero finite linear combinations and all translations by the old group.

These are countably many dense Gδ requirements after enlarging the meagre sets to meagre Fσ sets. For S, every open subspace is Lindelöf. Refine an open cover there to traces of [U]. Countably many ordinary U have the same union as all of them. Points missed project into the nowhere dense boundary of that union, leaving countably many by the Luzin property.

Thus S is perfectly normal and paracompact Hausdorff, with no isolated points and Gδ points. For nodec choose u so that for every closed nowhere dense F some U in u has closure meeting F only possibly at 0. Under CH list these F and choose successively regular opens accumulating at 0 and decreasing as germs at 0.

At each countable stage choose disjoint tiny clopens converging to 0 outside F inside the first n previous requirements for the nth clopen, and regularize their union. The resulting germs have the finite intersection property together with neighbourhoods of 0. A nowhere dense subset of S has nowhere dense projection by the π-base observation, so translates of this property show every such subset is closed.

To arrange the remaining signs, at each stage adjoin three generators a,b,c. Require their triple of bits to avoid 000 except at a prescribed sparse infinite list of indices. Choose that list growing faster than the current function in an enumeration of N^N while meeting the common zero set of every old finite tuple infinitely, starting with the finite-support group.

Generic choices in this compact product ensure infinitely many simultaneous zeros with each old tuple, maintaining this condition. Every independent one or two linear combinations of the new triple project openly onto the full one- or two-fold cube, since forbidding one of eight values leaves every rank-two image full.

Thus require also pairwise Luzin avoidance of every earlier meagre subset of C² under these combinations and old translations. For a meagre closed subset of C², all resulting pairs in G² lie in countably many coordinate fibers or graphs of translations, except possibly pairs whose two highest stages are distinct.

For these also activate the meagre exceptional sections given by Kuratowski–Ulam as one-variable requirements, and at each new stage avoid the meagre sections at every previously chosen point for the already active relations. Then the exceptional pairs still lie in countably many such fibers or graphs.

The square is Lindelöf by refining covers to clopen rectangles, covering the union of their ordinary rectangles countably, and handling the remaining boundary on these Lindelöf graphs and fibers. All compacta in S are finite by the coarser metric and absence of convergent injective sequences in a regular extremally disconnected space.

Yet S³ maps continuously to N^N by listing the common zero indices, with dominating image by the sparse prescriptions. Such an image is not Menger, for the coordinate-bound covers can be selected on infinitely many disjoint subsequences if Menger, contradicting an eventual strict dominator of the selected bounds.

If S were k-Menger, covering S³ by boxes and taking unions of basic opens around finite subsets whose cubes are finitely covered would give Menger for S³. Indeed either a finite subcover already suffices or these unions form an ω-cover and finite selections transfer. This gives the claimed conditional obstruction.

Related arguments include [C052](dense.md#c052), [C053](countability.md#c053).

### C055

**Partial result or failed approach.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Countable closedness gives T1 and anticompactness since any countably infinite subset is closed discrete. The two covering assumptions give paracompactness by first extracting a countable subcover, hence regularity. This leaves the need for a regular hereditarily Lindelöf weak P-space failing the finite selections for omega-covers. The ordinary cocountable topology fails countable paracompactness, as a countable open cover without a finite subcover cannot have a locally finite refinement there. I lack a regular alternative or a proof that the needed failure is impossible.

### C073

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [ω-Menger](../../../content/properties/omega-menger.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [K-analytic](../../../content/properties/k-analytic.md)

I have a CH construction only, without a ZFC argument or a converse consistency proof. Use the Stone space K of the product probability measure algebra on ω₁ fair bits, compact, ccc and extremally disconnected. Under CH there are ω₁ countably specified Baire sets in all finite powers (use the σ-algebra generated by clopen rectangles).

Choose a sequence X of ω₁ points of K such that every null Baire set in a finite power misses all distinct tuples from a tail of X, and every positive Baire set has a tuple of X in the support of its restricted product measure. Here is the recursion. Enumerate null requirements, closing each under permutations and Fubini reductions to the null sets of prefixes with positive-measure section.

Activate each countable package at a countable stage after all its coordinates are available. At each step choose a finite block of new points, prescribing successively all the positive requirements, each after its support is available. On the Stone algebra of the already available countably many bit coordinates, the tuple can be chosen from the specified positive-measure support inside the positive set, avoiding all previously activated null conditions on distinct tuples of old points since activation and new points.

There are only countably many conditions, and each forbids a null set by the prefix requirements. The support has full measure relative to the positive set by regularity of product measure. Lift the points to K arbitrarily subject to fresh bits. Support continues to hold, since any clopen in a lifted point projects in measure to the set where its conditional probability on the old coordinates is positive.

This last clopen belongs to the old point, and multiplying the positive conditional probabilities across factors shows that a rectangle through the lift still meets the prescribed set in positive measure. Use increasing countable initial coordinate segments exhausting ω₁. Allocate a separate future bit per stage and member of the initial sequence so far, setting it to 1 there and 0 on all other points up to that stage.

This is possible by finite independence from the old algebra at the time each point is lifted. Every countable subset of X is then closed discrete. Also keep the first ω bits distinct by avoiding null equalities. X is dense, hence extremally disconnected, has Gδ points and has full outer measure projection on the first ω bits by the positive-set requirement applied to positive closed sets.

Every countably compact subset is finite. For any cover of X^n refine to traces of clopen rectangles. Countably many attain the supremum measure of all countable subunions. Their complement must be null, since otherwise a tuple from X in its measure support would have a covering rectangle increasing that supremum.

For a sequence of covers choose finite subfamilies leaving summably small measures. Points not eventually covered lie in a null Baire set by the summable estimate, hence in countably many copies of lower powers (repeated coordinates or bounded indices). Induction from the singleton zeroth power handles those copies by adding finite selections for the first m copies at stage m.

This proves the eventual finite-cover property, and for covers with no finite subcover the unions must give an infinite family, since a repeating proper union would miss a point infinitely often. For n = 1 the same supremum argument on arbitrary families of clopens shows hereditary Lindelöfness. Indeed, their countable join is clopen, every member is below it and the difference of the join from the countable subunion is null, hence countable on X.

Thus X is perfectly normal. This gives the F condition. To select for ω-Menger, distribute the covers over infinite subsequences indexed by n and on each cover X^n by nth powers of members, applying finite selections there. K-analyticity is impossible already for the projection. A compact-valued upper semicontinuous family in Cantor space has closed graph over Baire space, so its union is analytic.

To exclude the full-outer-measure projection being analytic, note that its intersection with each null closed set is countable by the null requirement. An uncountable analytic set would contain a Cantor set and thus an uncountable null compact subset by thinning a binary tree.

Related arguments include [C028](small-sets.md#c028), [C118](game.md#c118), [C120](omega-selection.md#c120).

### C101

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

**Excluded**  [k-Lindelöf](../../../content/properties/k-lindelof.md)

Monotone normality implies regular Hausdorffness so almost Lindelöfness gives Lindelöfness by shrinking a cover. Basic disconnectedness implies the F condition. An infinite compactum would yield countably many points in disjoint cozero neighbourhoods and then continuum many relatively discrete cluster points along almost disjoint subsequences, by disjointness of cozero closures.

Adjoining the original countable set contradicts hereditary normality by the number of assignments to the resulting closed discrete set. Thus all compacta are finite. The outstanding step is whether Lindelöfness must give ω-Lindelöfness in this monotonically normal basically disconnected setting.

### C111

**Partial result or failed approach.**

**Required**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [F-space](../../../content/properties/f-space.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Homogeneous](../../../content/properties/homogeneous.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

**Excluded**  [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

Full normality gives Hausdorffness and regularity and ω-Lindelöfness implies Lindelöfness by using finite unions of cover members. In a regular space a set relatively compact in the cover sense has compact closure by shrinking open covers. A countable tree with each node using a free ultrafilter on its immediate children and recursively open neighbourhoods gives a useful F-like local structure but is σ-compact by countability. I cannot build the required homogeneous uncountable example with countable local π-bases while keeping the finite-power covering property, or prove it must be σ-compact.

### D006

**Partial result or failed approach.**

**Required**  [Bihomogeneous](../../../content/properties/bihomogeneous.md) · [F-space](../../../content/properties/f-space.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

I can get close using a Luzin subgroup of the Cantor Boolean group under CH. At each countable stage adjoin a generator avoiding all previous translates of closed nowhere dense sets listed so far, beginning with a countable dense subgroup. The resulting uncountable subgroup is Luzin by exponent two. For a dense Luzin subset of the Cantor group use the refinement with basic neighbourhoods of x consisting of x and the trace of an open neighbourhood of a remote point over x in the Stone–Čech compactification of the punctured group, supplied by the van Douwen remote point theorem.

The topology is regular by shrinking in the compactification and includes the ordinary topology. Every nonempty open contains an ordinary open trace, so refined nowhere dense sets are ordinarily nowhere dense and hence countable. They are closed by remoteness. This also gives hereditary Lindelöfness, since in an open subspace a countable subfamily of a cover can be chosen with dense union by the ordinary π-base and the remainder is countable.

The refinement is extremally disconnected. Two disjoint refined opens have disjoint ordinary open interiors in the following sense: take the unions of ambient opens whose traces lie in each of the refined opens. They are disjoint by density, and their traces are dense in the respective refined opens.

In the punctured space their ordinary closures meet only in a nowhere dense set. Its Stone–Čech closure misses the remote point. Shrink a compactification neighbourhood of that point off this intersection and the two resulting disjoint closed traces in the punctured space have disjoint Stone–Čech closures by normality.

Thus the remote point cannot adhere to both sides, and neither can x in the refinement. Choose the remote points equivariantly by translating the point over zero. Translations swap any two prescribed points, and hereditary regular Lindelöfness gives hereditary collectionwise normality by paracompactness of the subspaces.

Compact subsets are finite by the continuous metric injection and extremal disconnectedness. Hence k-covers reduce to ω-covers. I would need failure of Menger selection for finite subsets, for example via a non-Menger continuous image of a finite power. The Luzin property controls the one-dimensional cover but does not determine products, and I have neither a ZFC construction realizing that failure with bihomogeneity nor a nonexistence argument.

Related arguments include [D015](compact-covers.md#d015), [D016](category.md#d016), [D103](omega-selection.md#d103), [D106](normality.md#d106).

### D015

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Assuming CH take two dense Luzin subsets of the Cantor group with sum the entire group. Enumerate the group and closed nowhere dense sets in ω₁ steps. For each required sum z choose a pair x,z−x outside all meagre obstructions listed to date and previously chosen points by Baire, adding countable dense sets at the end.

For a dense Luzin subset of the Cantor group use the refinement with basic neighbourhoods of x consisting of x and the trace of an open neighbourhood of a remote point over x in the Stone–Čech compactification of the punctured group, supplied by the van Douwen remote point theorem. The topology is regular by shrinking in the compactification and includes the ordinary topology.

Every nonempty open contains an ordinary open trace, so refined nowhere dense sets are ordinarily nowhere dense and hence countable. They are closed by remoteness. This also gives hereditary Lindelöfness, since in an open subspace a countable subfamily of a cover can be chosen with dense union by the ordinary π-base and the remainder is countable.

The refinement is extremally disconnected. Two disjoint refined opens have disjoint ordinary open interiors in the following sense: take the unions of ambient opens whose traces lie in each of the refined opens. They are disjoint by density, and their traces are dense in the respective refined opens.

In the punctured space their ordinary closures meet only in a nowhere dense set. Its Stone–Čech closure misses the remote point. Shrink a compactification neighbourhood of that point off this intersection and the two resulting disjoint closed traces in the punctured space have disjoint Stone–Čech closures by normality.

Thus the remote point cannot adhere to both sides, and neither can x in the refinement. Take the disjoint sum X of the two refinements. It is regular hereditarily Lindelöf, hence completely normal, and has countable π-weight. It continuously injects into the metric disjoint sum so has a Gδ diagonal and all countably compact subsets are closed.

Compact subsets are finite since they are metrizable under the injection and an injective convergent sequence would contradict extremal disconnectedness by separating alternate terms in disjoint open unions. The map f on X² adding the underlying Cantor coordinates is onto. For turn n take all opens U with f[U²] contained in a clopen of Haar measure less than 2^(−n−2).

They cover every finite set by continuity on its finitely many pairs and atomlessness, and none equals X. Thus these are both ω- and k-covers. One choice per turn cannot cover all pairs by the measure bound. Lindelöfness supplies the positive cover conditions (for the strong star condition take points from a countable subcover). The obstacle is constructing the requisite spaces without the Luzin assumption or establishing failure in a different model.

Related arguments include [D006](compact-covers.md#d006), [D016](category.md#d016), [D103](omega-selection.md#d103), [D106](normality.md#d106).

### F005

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hurewicz](../../../content/properties/hurewicz.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Complete normality and extremal disconnectedness imply that any separated subsets have disjoint closures, by first separating them by opens. In particular this passes to all subspaces. An infinite compact subspace would give a copy of βN by taking a countable discrete set and using the disjoint closures for every partition into two parts.

That is incompatible with hereditary normality. Thus the issue reduces to failure of selecting one member per ω-cover despite Hurewicz. Uncountable one-point Lindelöfifications do not work, since two disjoint uncountable sets of isolated points accumulate at their common added point. I have no example or proof that the remaining selection follows.

### F072

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Lindelöf square](../../../content/properties/lindelof-square.md)

**Excluded**  [k-Menger](../../../content/properties/k-menger.md)

Complete normality and basic disconnectedness furnish clopen local neighbourhoods and disjoint closures for disjoint cozero sets. An infinite compact subset is problematic: pairwise disjoint cozero pieces meeting it give the Stone–Čech closure of a countably infinite discrete set by partitioning the pieces, inconsistent with hereditary normality.

For finite compacta the issue is failure of finite selections from ω-covers, potentially through a non-Lindelöf higher power despite the Lindelöf square. Lindelöf P-space constructions satisfy stronger positive selections and do not give the failure. I cannot bridge that gap or construct a suitable higher-power obstruction.

### F108

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Hurewicz in all finite powers](../../../content/properties/omega-hurewicz.md)

**Excluded**  [k-Rothberger](../../../content/properties/k-rothberger.md)

Disjoint cozero sets have disjoint closures by basic disconnectedness. In fact compact subsets must be finite. In an infinite compact Hausdorff subset choose a countably infinite discrete sequence with disjoint ambient cozero neighborhoods by repeated splitting near an accumulation point. Arbitrary disjoint unions of subfamilies of these countably many cozero sets are cozero by uniformly summing bounded defining functions.

Hence the closure of the selected points in the compact subset is βN, by the clopen separation of all complementary subsets of the sequence. This is incompatible with hereditary normality: βN contains N together with one free ultrafilter on each member of a continuum-sized almost disjoint family of infinite sets, giving a separable subspace with a closed discrete set of size continuum, nonnormal by the number of binary assignments compared with continuous functions.

Thus k-covers are ω-covers. I cannot obtain the required failure of the one-selection principle along with Hurewicz in all finite powers or prove the stronger selection under these hypotheses.

### O023

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [σ-relatively compact](../../../content/properties/sigma-relatively-compact.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Hemicompact](../../../content/properties/hemicompact.md)

In the Hausdorff case hereditary collectionwise normality gives regularity, so relative compactness of a piece implies compactness of its closure by shrinking the cover. If all compacta were finite this would give a countable, hence hemicompact, space. I cannot rule out the needed infinite compacta in a hereditarily normal space without injective convergent sequences. Without T1 every point can have only finitely many specialization successors, but I cannot obtain a cofinal compact family from that.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
