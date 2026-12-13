# Borel complexity and the number of refinement steps

[Research handoff](README.md) · Informal argument

Use X, Y and Z from [sequences](sequences.md). Put T_0 = Y, T_1 = Z,
T_(n+1) = (T_n)+.

## A closed-set characterization

A Z-closed set A is Y-closed if and only if it is a countable union of
Y-closed sets. This extends the sigma-compact assertion. The idea is
related to Dijkstra and Lipham’s result on closed sigma-C-sets in
[On cohesive almost zero-dimensional spaces](https://arxiv.org/abs/2002.07010).

Indeed take p outside A, and write A as a union of Y-closed A_n.
Cover the complement of A by Y-closed B_n disjoint from A whose
Z-interiors cover the complement, using the closed neighbourhood base
and second countability. By normality of Y choose Y-closed N_n
containing A_n in its Y-interior, missing p and B_i for i at most n.
The union L of the N_n is Y-closed by the final topology property.
Use the increasing finite unions of N_i and B_i as the closed cover.
On N_i the trace of L is everything, on B_i it is relatively closed
since it is a finite union of closed traces. Thus p misses the Y-closure
of A, proving the characterization.

Consequently on a Y-closed F, relative Z-clopens are relatively
Y-clopen. In fact if a relatively Z-open subset of F has relative
Z-boundary S that is a countable union of Y-closed sets, its relative
Z-closure is Y-closed. This follows by writing the open set as the trace
of a Z-open set, hence a countable union of Y-closed sets in F. The
same is true for its exterior, so if the open set is Z-regular open
in F, it is Y-open there.

## Finite stages exactly capture finite Borel complexity modulo meagre sets

For n at least one, the following classes coincide modulo X-meagre sets:
the T_n-open sets and the additive Borel class Sigma^0_n of Z.
Here Sigma^0_1 consists of the open sets and each next additive class
consists of countable unions of complements of sets in the previous one.

In one direction every T_(n+1)-open set is a countable union of
T_n-closed sets by the closed neighbourhood base. In the other direction,
induct from n=1. A complement of a Sigma^0_n set differs by a meagre
set from a T_n-closed F, hence also from int_X F. That interior is
T_(n+1)-open by the definition of refinement. Take countable unions.

In particular if every open set in a base of X is Sigma^0_n in Z
modulo X-meagre sets for a fixed n, X equals T_n. Indeed for every
nonempty X-open U pick a nonempty basic open with X-closure in U.
The corresponding T_n-open set is nonempty and contained in that
closure by the Baire property of X. Hence every X-open set contains
a nonempty T_n-open set. For each positive integer k take the union
of the T_n-open sets of X-diameter less than 1/k. These are dense
X-open sets. A point of their intersection has identical neighbourhood
filters in the two topologies, and homogeneity gives equality everywhere.
By [sequences](sequences.md) this implies dim X at most 2^n.

Equivalently, it suffices that the inverse of the identity X -> Z
restricted to a dense G_delta subspace of X have a fixed finite
additive Borel bound on preimages of X-opens in the relative Z
topology. In one direction extend relative Borel codes to the ambient
space, and in the other take a countable base and discard the union
of all its meagre errors enlarged to a meagre F_sigma.

The same equivalence works starting at Y with Y-open sets as the
first additive class. Every Z-open set is a countable union of Y-closed
sets, and the same induction applies.

## Testing all finite bounds on a single Cantor set

Assume X is infinite-dimensional. For every nonempty X-open U and
every X-comeagre R there exists a Cantor set K in Z inside U intersect R
and a partition of K into two X-relatively clopen sets, neither of
which is of any finite Borel rank in K with its Z topology. One may
require K with the X topology to be zero-dimensional and Polish.
The Cantor topology is also the relative Y topology by compactness.
In particular these are high ranks even on compacta of the original
countable-boundary topology.

First shrink R to a dense G_delta, also removing the X-boundaries of
a countable X-base so the remaining X subspace is zero-dimensional.
For each nonempty X-open W and each finite n at least 3, there are
two disjoint relatively X-closed subsets of W intersect R which
cannot be separated there by a relative Sigma^0_n set of Z. Indeed
otherwise all relatively X-open sets there would be Sigma^0_n by
expressing them as countable unions of closed sets and separating each
from the complement. In this case every X-open subset of W agrees on
W intersect R with some Sigma^0_n subset of Z.

For each nonempty relatively X-open set in W, apply this fact to
a smaller nonempty X-open set with relative X-closure inside it.
The representative of this smaller open by a T_n-open set modulo
X-meagre error in W is nonempty in W and stays in the relative
closure there by Baire. Intersect the dense open unions of relative
T_n-open sets of X-diameter less than 1/k over positive k. Thus on
a comeagre set in W the relative T_n neighbourhoods in W give the
relative X topology at the point.

If every nonempty X-open V has a point of relative disagreement for
T_n restricted to V, mark one in each X-basic V. Map the marked
points by CDH into a dense set avoiding the meagre set of exceptions
in W. A basic V mapped inside W gives a contradiction by restriction
of neighbourhoods. Thus on some nonempty X-open V the relative
topologies coincide, and V has finite dimension as a subspace of T_n.
Countable translates and the closed sum theorem contradict infinite
dimension.

Now view the two disjoint relatively closed subsets as analytic sets
in a Polish completion of Z, since W intersect R is Polish for X
and the identity into Z is continuous. Apply the Louveau–Saint Raymond
separation theorem in the form of
[Theorem 1.8](https://webusers.imj-prg.fr/~dominique.lecomte/articles/BoundedCountable%20-%20Revised.pdf#page=8)
with any Pi^0_n subset of Cantor space outside Sigma^0_n. We obtain
an embedded Cantor set K_n inside W intersect R on which the two
sets induce complementary relatively X-clopen sets, the first not
Sigma^0_n in K_n. Their union is K_n and K_n is X-closed.

Finally pick x in U intersect R. As proved below, the neighbourhood
filters relative to U disagree there. Since Z is metrizable, there is
a sequence inside U converging to x in Z but staying outside a fixed
X-neighbourhood of x.
Take pairwise disjoint Z-open neighbourhoods of a subsequence, avoiding
x, of Z-diameters tending to zero, and intersect with U and the exterior
of a smaller X-neighbourhood of x. Apply the preceding construction in
these X-open sets W, one for each n. The union of the K_n and x is
compact in Z, perfect and zero-dimensional, hence Cantor. In X this
is a topological sum with x isolated. Put x with all the first parts,
leaving all second parts on the other side. No finite additive class
works on the first side by restriction to K_n, and a finite bound
on the second side would give a finite bound on the first. This
proves the assertion.

## Every point is a point of relative disagreement

In fact in the infinite-dimensional case for every finite n at least
one, at every x and in every X-open W containing x, agreement of the
neighbourhood filters of X and T_n relative to W fails at x. For fixed
W the set of agreement is a relative G_delta by the diameter test.
If it were nonmeagre, it would be comeagre in a smaller nonempty
X-open set, so the CDH argument above would again apply. Thus it is
meagre. Intersect the complements of all these meagre sets for W
from a countable base and n finite. At a resulting point the failure
holds in all neighbourhoods by monotonicity. Now translate by homogeneity.

Consequently x in the Cantor construction can be prescribed in advance
in U intersect R (keep x when choosing the dense zero-dimensional
G_delta, by using an X-base with boundaries missing x). Further one
can use T_m as the Cantor topology for any fixed finite m at least one:
run the separation argument at T_m instead of Z, increasing the
refinement indices by m-1. This still gives a Cantor set for Z and Y.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
