---
name: The topology and its ordinary line
order: 1
status: lean
lean: TopologyByExample.UltrafilterIntervals.neighbourhoods
---
## Statement

All sets $K(a,b)$, $O(x;a,b)$ and $W(x,s,A)$ in the
[definition](../index.md) are open in $Y$. The ordinary line is a
dense embedded copy of $\mathbb{R}$, and $\pi:Y\to\mathbb{R}$ is
continuous.

## Proof

Two prescribed neighbourhoods of an ordinary point have a common
refinement by narrowing the interval. At an ultrafilter point intersect
the two sets of indices. The resulting set still belongs to the ultrafilter.

*Openness.* An ordinary point of $K(a,b)$ has the required neighbourhood
$O(x;a,b)$ inside it. At any $(x,s,p)\in K(a,b)$ the entire fibre
$F^s(x)$ is included. So are all sufficiently late bands $B_n^s(x)$,
since even at an endpoint they approach it from inside the interval.
Every free ultrafilter contains each tail of $\mathbb{N}$, giving a
neighbourhood inside $K(a,b)$.

In $O(x;a,b)$ the only point over $x$ is the ordinary $x$. Every other
point has a smaller segment around it avoiding that coordinate, using
the same inward side at either endpoint. Each $W(x,s,A)$ is itself a
neighbourhood at each point it contains in $F^s(x)$, and the remaining
points belong to open bands.

*Projection and trace.* Inside any open interval containing $\pi(y)$,
choose $a<\pi(y)<b$ with $[a,b]$ still inside the interval. Then
$K(a,b)$ is a neighbourhood of $y$ projecting into it. This proves
continuity of $\pi$. The ordinary line has its usual topology since
$O(x;a,b)$ meets it in $(a,b)$. Each neighbourhood of an ultrafilter
point contains a band and hence an ordinary point. $\blacksquare$
