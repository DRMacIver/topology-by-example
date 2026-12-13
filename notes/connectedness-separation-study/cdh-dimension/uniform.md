# Uniform separations from countable dense homogeneity

[Research handoff](README.md) · Informal argument

Assume X is a nontrivial biconnected CDH Polish space. It is infinite,
crowded and homogeneous, so it has no dispersion point. The
[finite removal theorem](../../../lean/TopologyByExample/Theorems/BiconnectedFiniteRemoval.lean)
gives connectedness after every finite deletion. Thus X is strongly
n-homogeneous for every positive n by
[van Mill (2011), Theorem 1.2](https://www.impan.pl/shop/publication/transaction/download/product/89242#page=3).
In particular any bijection between two finite subsets extends to a homeomorphism.
A cut (A,B) is two disjoint nonempty open sets with countable remainder,
called its support. A test (U,V) asks for a cut with U ⊂ A and V ⊂ B.

Claim. Every two different points have respective open neighbourhoods
U,V such that for every countable dense E there is a cut passing (U,V)
supported in E. The neighbourhoods are independent of E.

Proof. Fix a countable base. First make a countable dense set D as follows.
Starting with any countable dense set and iterating for omega stages,
for every pair of nonempty basic opens and every finite F in the current
set, if there is a countable dense E such that no cut passing the test
is supported in E union F, put one such E into the next set. Use the union
as D so every failure for a finite F in D has a witness inside D.

Second, thin any countable dense set to a dense subset L. Enumerate the
basic tests and a countable base of nonempty opens. Keep a finite selected
set and a dense reservoir. At step i, if some dense subset of the reservoir
together with the finite selection does not support a cut passing test i,
thin the reservoir to such a dense subset. Choose one fresh reservoir
point in open i and add it to the selection. The final selection L is
dense. Whenever L supports a successful test i, a finite F in L supplements
every dense subset of L so as to support success for test i (take the
selection before step i, as the later choices are all from the reservoir).

Transport L onto D by CDH. L supports a cut by transporting a countable
closed separator extended to a countable dense set onto L. Take a basic
test passed by that cut. Transport its finite supplement and shrink both
transported opens to nonempty members U,V of the original base. Thus
for some finite F in D every dense subset of D supplemented by F supports
a cut passing (U,V). By construction of D this holds for every countable
dense subset of X supplemented by F. We may discard F inside U or V,
as these points cannot occur in any support passing the test.

Take x in U and a set G in V equinumerous with F. Pick a homeomorphism h
fixing x and exchanging F and G. For any countable dense E take a cut
(A,B) passing (U,V) supported in E union F, and (C,H) passing (hU,hV)
supported in E union G (apply the property to the preimage of E).
Then (A intersect C, B union H) passes (U intersect hU, V), with
support in E: F lies in H, G lies in B. The new first test region contains
x. Strong 2-homogeneity transports the result to any prescribed pair.

## Stability for all finite tests, with no finite supplement

For any countable dense D there are countably many pairs of nonempty
open sets (W,U), W inside U, forming a neighbourhood base in the sense
that for every x in O open some x in W ⊂ U ⊂ O. Whenever a cut supported
in D puts finitely many U's on prescribed sides, every dense subset E of D
supports a cut putting the corresponding W's on those sides.
Also, when the given cut has common boundary S, any finite subset of S
may simultaneously be put on either prescribed side point by point.

Use H_D(W) for the complement of the union of the first sides of
D-supported cuts whose second side contains the nonempty open W. It is
closed. For finite unions W of nonempty basic opens from a fixed base
and every basic first side constraint use the thinning proof above
(also include tests with finite unions on both sides). Call the result L.

For every dense E in L, H_E(W)=H_L(W). To see the nontrivial inclusion,
let x be outside H_L(W). There is a basic neighbourhood U of x such that
the test (U,W) is supported by every dense subset of L supplemented by a
fixed finite F in L outside U and W. Use (A,B) passing this test supported
by E union F. Take G in W equinumerous with F, and a homeomorphism h
fixing x and swapping F with G. We may arrange that h(L) contains a
dense subset of E: after h compose with a map fixing the finite
configuration and taking the image of L minus the configuration into E.
Here we use [van Mill (2013), Proposition 4.1](https://staff.fnwi.uva.nl/j.vanmill/papers/papers2013/vanmillB1322vanmillB1322.pdf#page=4).
Remove the fixed finite configuration from the target E as well.
Both remaining sets are dense since X is crowded. Only inclusion is needed. Now use the supplemented property with the dense
subset L intersect inverse image of E. Transporting the result by h
produces (C,H) with x in C and F in H supported by E union G. Thus
(A intersect C, B union H) witnesses x outside H_E(W).

Transport the stable base by CDH from L to the prescribed D. Independently
there is a second countable base for which D avoids the boundaries of
H_D(M) for all nonempty finite unions M of base members. To prove this,
start with a fixed countable base. For every test of a basic open against
such a finite union which can be blocked by forbidding a meagre set as
support points (no cut passes with support disjoint from the set), choose
one such meagre obstruction. Let N be their union. Compute H using all
cuts avoiding N. Enlarge N by the boundaries of those countably many
closed hulls, still meagre. Every test successful before enlargement is
still successful, by construction. Select one support for each successful
test and extend their union to a countable dense set outside the enlarged
N. Its hulls are exactly those computed since point membership in the open
complement is witnessed by some basic open. Transport by CDH onto D.

Use all triples W ⊂ M ⊂ U in which the inner and outer opens are stable
basic and the middle open is from the second base. They have the stated
neighbourhood property. For a finite list write W_i, M_i, U_i for the
unions on side i (i=0,1). Assume both sides are represented. Start with
a cut on E plus a finite subset of D putting U_i on side i, by thinning.
Regularize it by taking complements of the closures of the opposite sides.
Its common boundary lies in D. For every boundary point p, H_D(M_i)
misses p: it misses the opposite open side and p cannot lie on the
boundary of that hull. Also H_D(M_0 union M_1) is the union of the two
hulls. Indeed outside D it holds by intersecting two first sides of cuts
and taking the union of their second sides. This yields equality on X
because every point of D in the larger hull is interior to it and the
union of the two closed hulls is closed. Therefore p is outside
H_D(W_0 union W_1) = H_E(W_0 union W_1). Cover the finitely many boundary
points outside E by first sides of E-supported cuts missing both W_i on
the opposite side. Put these first sides on side zero of the starting
cut by taking unions, intersecting the opposite sides. This removes
the finite exceptions and keeps W_i. The same hull argument applies to
any finite list of original boundary points. To prescribe their colours
independently, use additional E-supported cuts (avoiding these points
by first removing them from E) to distinguish all of them, possible
by the uniform pair result. Restrict the correcting first sides by
these cuts to exclude the other marked points before doing the surgeries.

For an empty list on one side include a further triple from that side
of the original cut. To obtain the base result below, only the equality
of hulls under thinning and the second base avoiding their boundaries
are needed.

## Regularity of the topology generated by regular opens with countable boundary

Write τ_r for the topology generated by the regular opens whose X-boundaries
are countable. Such sets form a base by finite intersections. The topology
is Hausdorff by the pair result, connected by coarsening and has countable
network. For every countable dense E, the τ_r-base can be taken to consist of
regular open sets with boundary contained in E, and one can shrink these
sets with their closures. Here density without qualification refers to X.

Proof. Let A be a proper regular open with countable boundary S and x in A.
Take D containing E and S, and the stable and generic bases for D above.
Cover A by a sequence of stable basic opens W_i with W_0 containing x,
each inside a generic basic M_i contained in A. For every n and s in S,
the hull H_D of the union M_0 through M_n misses s: the exterior of A
misses the hull, so s is not interior, and D misses the hull boundary.
Hence s is outside H_E of the union W_0 through W_n by stability and
monotonicity. S is infinite by finite removal. Enumerate it without repetition as s_n. For each n pick an
E-supported cut (A_n,B_n) placing W_0 through W_n in A_n and s_n in B_n.

Now B = A intersect all A_n is open by eventual local agreement inside A.
It contains W_0, its closure misses all of S by the B_n, and its boundary
is contained in E: a point in the closure outside B is inside A and fails
some A_n. Thus cl_X B ⊂ A. Regularize B by int cl B. Its closure has not
changed and its boundary still lies in E. Its X and τ_r closures coincide
because its exterior is regular open with countable boundary.

The restriction to regular opens matters. The topology generated by ALL
countable boundary opens contains the complements of every closed countable
subset of X, and the argument does not establish its regularity.

## The Baire case of the regular topology

If τ_r is not meagre in itself it equals the original topology. In fact,
every nonempty X-open W has τ_r closure with nonempty τ_r interior, since
countably many homeomorphic translates of W cover X. For disjoint X-open
W,V, their τ_r closures cannot have interiors meeting. Otherwise start in
a nonempty τ_r-open intersection and alternate shrinking W and V inside
the current τ_r-open set. Each shrinking has X-closure in the previous
same-side open and X-diameter below 1/n in a complete metric. After each
shrink intersect the current τ_r-open with the τ_r interior of the new
τ_r closure; it stays nonempty, as the chosen set is τ_r dense in its
own closure and lies inside the current τ_r open. The other side still
meets this new open by density. The two nested sequences give distinct
limits in X, but disjoint τ_r neighbourhoods of these limits would contain
the respective late X-open sets, impossible since the two open sets at
each stage have intersecting τ_r closure interiors.

Thus int_τ_r cl_τ_r W is contained in cl_X W: if it met the exterior of W,
the intersection with that X-open exterior would itself have τ_r closure
with nonempty interior, giving the prohibited overlap (intersect back with
the τ_r-open). It follows that every X-open contains a nonempty τ_r-open.
By Baire in X there is a point with arbitrarily small τ_r neighbourhoods:
intersect the dense open unions of τ_r opens of diameter below 1/n.
Homogeneity gives the conclusion everywhere. A countable base of open sets
with countable boundaries then gives covering dimension at most one.

Consequently an infinite-dimensional counterexample must give a meagre
regular connected Hausdorff topology τ_r with countable network. X has a
countable cover by X-open sets whose τ_r closures are τ_r nowhere dense,
by translating a single such open set.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
