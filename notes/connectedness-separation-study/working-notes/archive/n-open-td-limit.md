# Increasing open totally disconnected exhaustions

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The question in this parcel is whether a nontrivial Polish biconnected space
covered by an increasing sequence of open totally disconnected subspaces must
have a dispersion point. No proof or counterexample has been obtained. The
observations below identify a substantial case already included in this
question and explain a limitation of the proposed closed-witness approach.
They do not assume continuity of components under an increasing union.

## 1. Existing height reduction and its scope

Suppose X is completely metrizable and U_n are increasing open totally
disconnected sets with union X. Put F_n=X minus U_n. After omitting any empty
F_n (which would already make X totally disconnected), choose a compatible
complete metric d and set

    a_n(x)=max(0,1-n d(x,F_n)),    h(x)=sum_n a_n(x),

with indices starting at 1. The sum is locally finite. Indeed, near a point
x outside F_N, all later F_n stay a positive distance away, and for sufficiently
large n their summands vanish on one fixed neighborhood of x. Thus h is
continuous. If x lies in F_m, its first m summands equal 1, so h(x) is at least
m. Consequently every bounded sublevel of h lies in some U_m and is totally
disconnected. Every nondegenerate connected subset has unbounded h-image.

This is the height reduction already recorded in P3's notebook; it is not a
new argument here. Conversely, a continuous nonnegative function unbounded
on every nondegenerate connected subset gives such an exhaustion by its strict
integer sublevels. One can also replace d by

    d_h(x,y)=d(x,y)+|h(x)-h(y)|.

This is compatible and complete, and every nondegenerate connected subset
has infinite d_h-diameter. This remetrization does not itself produce a
dispersion point.

Every compact subset of X is contained in one U_n and hence has a totally
disconnected open neighborhood. This does not add a compactness principle
to the local-TD biconnected setting: the compact-neighborhood argument in
P2's section 43 already gives that conclusion from local total
disconnectedness. It supplies neither compactness of the closed tails F_n
nor preservation of connectedness at a decreasing noncompact limit.

The prior height-tail dichotomy remains exact. If arbitrarily late F_n have
nondegenerate connected components, their unique such components form nested
closed connected Polish tails. None can have a dispersion point: that point
would belong to every later nondegenerate connected tail, contradicting the
empty intersection of the F_n. If this does not happen, some F_n is totally
disconnected, giving an open-TD/closed-TD cover of X. Neither alternative has
been excluded.

## 2. The exhaustion already includes the entire wide branch

Let X be a nontrivial Polish widely connected biconnected space. It is not
compact, since a Hausdorff biconnected space has no nondegenerate compact
connected subspace. A noncompact metrizable space admits an unbounded
continuous nonnegative real function f. In the present complete setting this
can be constructed directly from an infinite uniformly separated sequence
and locally finite disjoint bump functions with increasing peak values.

Every nondegenerate connected C contained in X is dense in X by wideness.
Continuity then implies that f(C) is dense in f(X), so f(C) is unbounded.
Therefore each

    U_n={x in X : f(x)<n}

is totally disconnected. The U_n form an increasing open exhaustion of X.

Thus the requested open-exhaustion theorem would already exclude every
Polish widely connected biconnected candidate without a dispersion point.
It is not merely an argument about the countable-core Cantor--Bendixson
limit. No countability of X minus U_n follows from this construction, so it
does not identify the wide branch with the narrower co-countable-exhaustion
case.

## 3. Closed hulls and countable Helly do not detect the missing point

In such a widely connected X, every nondegenerate connected subspace has
ambient closure X. In particular X is the only nondegenerate ambient-closed
connected subspace. Passing to closed hulls of connected witnesses discards
all of their point-avoidance information; the directed family of these hulls
is simply the singleton family consisting of X.

There is also a strong countable intersection property which still does not
give a dispersion point. Every nondegenerate connected Polish subspace C of
a Polish wide X is dense and G_delta. Hence any countable family of such C
has a comeager, in particular nonempty, intersection by the Baire theorem.
Its intersection is not thereby connected.

If the hypothetical space has no dispersion point, all single-point
punctures are connected nondegenerate Polish subspaces, while the
intersection of ALL these punctures is empty. Thus even a countable Helly
property for the actual connected Polish witnesses cannot supply the common
point without some additional compactness or countable-cofinality statement.
Neither statement follows from the open TD exhaustion in this parcel.

These wide-branch deductions were independently checked by P3. The status
remains that the dispersion-point conclusion is unproved; the exact gap is
how separability and biconnectedness turn connections surviving at every
finite stage into a common actual point, rather than merely a nonempty
countable intersection or a closed hull equal to all of X.

This notebook was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
