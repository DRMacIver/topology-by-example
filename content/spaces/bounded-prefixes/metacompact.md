---
value: false
status: lean
lean: TopologyByExample.BoundedPrefixes.not_metacompact
---
Take all open sets in which any two branches agree at coordinate
$0$. They cover the space since they include all
[basic neighbourhoods](index.md) $B(x,1,\varnothing)$ and all
singletons in the second summand.

Given an open cover refining this one, choose a member $V_x$
containing each branch $x$ and a basic neighbourhood
$B(x,d(x),F_x)\subseteq V_x$, increasing $d(x)$ to at least $1$
if needed. For infinitely many branches with distinct first
coordinates these neighbourhoods
[have a common point](results/common-dot.md). Their $V_x$ are
distinct, so the refining cover is not point finite. $\blacksquare$
