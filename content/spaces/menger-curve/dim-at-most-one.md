---
value: true
status: lean
lean: TopologyByExample.MengerCurve.dimension
---
For $h=3^{-n}$ cover $M$ by the intersections with $M$ of the open
boxes of radius $2h/3$ about the points of $h\mathbb Z^3$ in the
[maximum metric](metrizable.md). Rounding each coordinate to the
nearest multiple of $h$ gives a centre within $h/2$ of any given point.

*At most two boxes contain a point.* For $x\in M$ choose a retained
cube of side $h$ containing $x$ in which $x$ also lies in a retained
child cube. By [self-similarity](results/self-similar.md) such a choice
is always possible. In at least two coordinates $x$ lies in a closed
outer third of the corresponding interval of length $h$. In each of
these coordinates only the nearer endpoint is strictly within $2h/3$.
In the remaining coordinate at most two multiples of $h$ are strictly
within $2h/3$. This gives the bound even on the grid lines.

*Shrinking a cover.* Given a finite open cover, take $n$ so large that
$4h/3$ is smaller than a Lebesgue number for the cover, which exists
by [compactness](compact.md). Assign each nonempty box intersection to
one member of the cover containing it. Replacing each member by the
union of the intersections assigned to it gives an open shrinking of
order at most two. $\blacksquare$
