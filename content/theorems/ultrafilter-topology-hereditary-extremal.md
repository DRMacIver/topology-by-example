---
name: Topologies prescribed by one ultrafilter at each point are hereditarily extremally disconnected
kind: general
concerns: {properties: [extremally-disconnected]}
status: lean
lean: TopologyByExample.SpreadClosure.Ultra.hereditary
---
## Statement

Assign an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$\mathcal U_x$ on $X$ to each $x\in X$.
Declare $V$ open if $V\in\mathcal U_x$ whenever $x\in V$.
Every subspace of the resulting space is
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

The rule defines a topology by the filter laws.

For any set $A$ and $x\in\overline A\setminus A$ one has
$\overline A\in\mathcal U_x$. Otherwise
$\{x\}\cup(X\setminus\overline A)$ would be an open neighbourhood
of $x$ missing $A$.

Suppose now $A\cap\overline B=B\cap\overline A=\varnothing$.
At every point of $\overline A\cap\overline B$ the ultrafilter
contains both closures, hence their intersection. This makes the
intersection open. It is contained in $\overline A$ and misses $A$,
so it is empty.

Finally let $A$ be open in an arbitrary subspace $S$ and put
$B=S\setminus\overline A$. Each of $A$ and $B$ misses the closure
of the other. By the preceding argument $\overline A\cap\overline B=\varnothing$, so the
closure of $A$ in $S$ is $S\setminus\overline B$, open in $S$. $\blacksquare$

The topology is the finest one in which each $\mathcal U_x$ converges to $x$.
