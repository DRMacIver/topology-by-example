# Clopen hulls in a hypothetical infinite-dimensional example

[Research handoff](README.md) · Informal argument

Here T is an open subspace of the original Polish space. A C-set
is an intersection of relatively clopen sets. Almost zero-dimensional
means that every point has a neighbourhood base of C-sets.

Use H(T,A) for the intersection of the relatively clopen subsets of T containing A.
This is closed in T. If A ⊂ B and T ⊂ S with B ⊂ S, then
H(T,A) ⊂ H(S,B) by restricting the clopens of S.

Lemma. Let X be a homogeneous CDH Polish space. Suppose no nonempty open
subspace is almost zero-dimensional. For every nonempty open T there is
a nonempty open V with closure in T such that for every nonempty open W
in V the set H(T,W) minus the closure of V has nonempty interior.

Proof. First, if some T has the property that every nonempty open subset
of T has a smaller nonempty open subset whose hull in T is contained in
that open subset, then the points with a neighbourhood base of C-sets
in T form a comeagre subset of T. Indeed intersect over n the dense open
unions of interiors of C-sets of diameter < 1/n.

If every nonempty open set contains such a T, choose countably many such
T forming a pi-base. In each T choose a point failing to have a C-set
neighbourhood base in T. Put these points in a countable dense set, and
map it into a countable dense set avoiding the union of all the meagre
exceptional sets above by CDH. Choose a target pi-base member S, then
a source pi-base member T mapped into S. The chosen point of T has
image with a C-set neighbourhood base in S, hence also in the open
image of T. Contradiction.

Thus some nonempty open set O contains no such T. The same holds of
every translate of O. By homogeneity any prescribed nonempty open set
contains a nonempty open subset of a translate of O. In fact, in every
nonempty open set there is a member T of a fixed countable base and an
open A in T such that every nonempty open W in A satisfies H(T,W) ⊄ A.

For a countable pi-base of such T, choose a corresponding A_T. For each
basic nonempty W in A_T mark a point of H(T,W) outside A_T. Transport all
the marked points by one homeomorphism f to points avoiding the relative
boundaries of H(S,B) for every pair B ⊂ S of basic opens. This is possible
by CDH and Baire, since these relatively closed hulls have nowhere dense
relative boundaries and the domains are open.
For the prescribed domain choose a basic S inside it, and then T with
f(T) ⊂ S. Take V with closure in f(A_T). For each nonempty open W' in V,
take a basic B in W' and basic W in A_T with f(W) ⊂ B. The transported
mark belongs to H(S,B) and is outside the closure of V. Hence it lies in
the interior of H(S,B), giving the assertion by monotonicity.

In an infinite-dimensional homogeneous metrizable separable space the
hypothesis follows by the dimension bound for almost zero-dimensional
spaces and the countable closed sum theorem.

This lemma leaves an obstruction: the open patch outside V may depend on W.
A fixed common point outside the closure of V for shrinking W around x in a
totally separated T is impossible. No uniformity is part of the conclusion.

## Allowing countable boundaries

For open T and W open in T use J(T,W) = T minus the union of all relatively
open P in T with at most countable boundary in T and disjoint from W.
Again J is relatively closed, invariant, and monotone in T and W
(by restricting P to smaller open domains).

For any fixed T, choose simultaneously for all basic W inside T a countable
family of P witnessing the indicated union by Lindelöf. Delete their
boundaries from T, a countable set D in total. For Y=T minus D we have
H(Y,W intersect Y) = J(T,W) intersect Y.
One inclusion follows from the chosen clopens. For the other, any clopen
of Y disjoint from W is the trace of a relatively open P in T disjoint
from W, taking P = T minus the closure of the complementary clopen in Y
(closure taken in T). Its boundary is in D by density.

Suppose every point of T has arbitrarily small open neighbourhoods W whose
J(T,W) are arbitrarily small around the point. By monotonicity one may take
basic W. Then Y is almost zero-dimensional and dim T ≤ 2 by the sum inequality.
For an infinite-dimensional homogeneous separable metric X this is impossible
for any nonempty open T. Indeed a countable cover by translates, refined
to countably many closed subsets, would give dim X ≤ 2.

Therefore the preceding CDH argument works unchanged with J, replacing
C-set neighbourhood bases by arbitrarily small J-hulls. In particular for
each open T and each x in T there exists a neighbourhood V of x with closure
in T such that for every open neighbourhood W of x contained in V there is
a nonempty open P contained in J(T,W) outside the closure of V:
first in each basic S the union of all witness V's is dense open in S
(apply the result in every smaller domain and use monotonicity).
Intersect these conditions by Baire over all basic S, taking the union
with the exterior of S in each case. At the resulting point the condition
holds for every open T by enlargement from a basic S. Use homogeneity.

Consequently, choosing nested W_n shrinking to x, we obtain nonempty
open patches P_n outside V such that every relatively open neighbourhood
of x with countable relative boundary in T contains all late P_n, except
possibly points of its boundary. For the precise statement,
for large n, the neighbourhood contains W_n; the complement of its
relative closure misses W_n, so P_n lies in the relative closure.
For a regular open neighbourhood this gives actual containment since
P_n is open. For arbitrary open neighbourhoods only containment in
the closure has been justified.

## Strengthening to finite-dimensional boundaries

For each fixed k replace countable by covering dimension ≤ k throughout
the definition of J, writing J_k. The monotonicity argument still holds,
and the union D of the chosen relative boundaries now has dimension ≤ k
by the countable closed sum theorem in the subspace D. It is meagre
since finite-dimensional sets cannot contain nonempty open subsets.
For the obstruction proof we only require
H(Y,W intersect Y) ⊂ J_k(T,W) intersect Y,
which is immediate from the cuts selected. Thus good bases would give
dim T ≤ k+2. The CDH argument still gives every point a neighbourhood V
with the following uniform property:

For every nonempty open W contained in V there is a nonempty open P
outside the closure of V in T such that J_k(T,W) contains P. One
obtains this for all W, not just those containing x, since in each
domain the union of neighbourhoods with this property is dense open.
At a point belonging to such a neighbourhood it is unnecessary to
shrink the neighbourhood to centre it at the point. Again transfer by
homogeneity, then shrink as desired (the property is hereditary to
smaller open V).

In particular one can choose k_n increasing, W_n shrinking to x and
P_n outside V_k_n, but one cannot assume a common excluded V over n.
For a fixed k the P_n chosen in a totally separated domain T are locally
finite in T: any y outside V has a clopen neighbourhood disjoint from
some W_n and hence from all subsequent P_n, and V misses them all.
Working in a smaller domain with closure in T and verifying local
finiteness at the frontier needs separate care.

If X is not countable-dimensional, we may allow all finite-dimensional
boundaries with no common bound. The removed D is countable-dimensional,
so Y almost zero-dimensional would imply X countable-dimensional by
countable covering by translates and the definition by countable union of
zero-dimensional subspaces. The same works with arbitrary countable-
dimensional boundaries. No meagreness of all countable-dimensional sets
is needed, only of relatively closed ones, by homogeneity.

## Applying the uniform statement to a cut
Fix a regular open A with countable boundary and p on its boundary.
Choose T a totally separated open neighbourhood, and take V as above.
Choose basic open W_n tending to p, alternately in A and outside cl A.
The corresponding escaping open patches P_n may be shrunk to have
closures in T, alternately in A and outside cl A. Indeed, the opposite
side is a test open in T. Every other regular open set with boundary of
dimension at most k and p off its boundary is eventually constant on
these patches with value given by p. In particular, among points from
any preassigned dense set one can find a sequence locally finite in T
on which the cut oscillates, yet every such cut continuous at p stabilizes.
To obtain local finiteness in X, choose first T' totally separated,
then T with closure inside T'. At any z in the closure of T other than p,
use a relatively clopen of T' around z avoiding p; its trace on T is
clopen and disjoint from late W_n and hence late P_n.
This last observation applies to all the local finiteness claims above.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
