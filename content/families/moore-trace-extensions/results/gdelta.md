---
name: 'The $G_\delta$ test'
order: 7
status: lean
lean: TopologyByExample.MooreTraces.Data.gdelta_iff
---
## Statement

For every $S\subseteq Y$, the set $S$ is a $G_\delta$ in $Y$
if and only if $S\cap X$ is a $G_\delta$ in $X$.

## Proof

*Sufficiency.* Write $S\cap X=\bigcap_n U_n$ with
each $U_n$ open in $X$. The sets $U_n\cup\mathbb N$
are open in $Y$ since their complements are
[closed in $Y$](embedding.md).
Intersect them and also the open complements
of the added singletons outside $S$. The result is $S$.

*Necessity.* Intersect each set of a countable open
representation with $X$. $\blacksquare$
