---
name: Scattered metric spaces have countable closed discrete covers
kind: general
concerns: {properties: [scattered, metrizable]}
status: lean
lean: TopologyByExample.exists_closed_discrete_cover_of_scatteredSpace
---
## Statement

Let $X$ be a metric space that is [scattered](../properties/scattered.md).
There are sets $D_n\subseteq X$, for $n\in\mathbb N$, whose union is $X$ and
such that every subset of each $D_n$ is closed in $X$.

## Proof

Choose ranks $\rho(x)$ and radii $\varepsilon_x>0$ as in the proof that
[scattered metric subspaces are $G_\delta$ sets](scattered-metric-subspaces-g-delta.md):
if $y\ne x$ and $d(y,x)<\varepsilon_x$, then $\rho(y)<\rho(x)$.
Set $D_n=\{x:1/(n+1)\le\varepsilon_x\}$. These sets cover $X$.
Two distinct points of $D_n$ have distance at least $1/(n+1)$, since otherwise
each would have smaller rank than the other.

Put $\delta=1/(n+1)$ and let $S\subseteq D_n$. If $z$ were an accumulation
point of $S$, choose $y\in S\setminus\{z\}$ with $d(y,z)<\delta/3$, then
$w\in S\setminus\{z\}$ with
$d(w,z)<\min\{\delta/3,d(y,z)\}$. These points are distinct and
$d(w,y)<2\delta/3$, contradicting their separation. Thus $S$ has no
accumulation points and is closed. $\blacksquare$
