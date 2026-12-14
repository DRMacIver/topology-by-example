---
value: true
status: lean
lean: TopologyByExample.CpOrdinal.metacompactSpace_pointwiseFunctionSpace
---
Every subspace of the space is $\sigma$-metacompact (by [the result on subspaces](results/hereditarily-sigma-metacompact.md)).
Given an open cover, take a $\sigma$-point-finite open refinement and form the increasing
sequence of open sets $U_n$ covered by its first $n$ layers. Each function $g$ has a basic open
neighbourhood, determined by its values at $0$ and at finitely many pairs $\alpha, \alpha + 1$,
whose members $f$ control the oscillation of $g$ on every interval up to an error $\varepsilon_g$;
shrinking each $U_n$ to the union of the neighbourhoods of the functions first covered at stage
$n$ (with $\varepsilon_g = 1/(n+1)$) gives a point-finite open refinement. A function lying in
infinitely many of the shrunk sets would yield functions converging pointwise, along an
ultrafilter, to a continuous limit, which lies in some $U_n$: a contradiction. $\blacksquare$
