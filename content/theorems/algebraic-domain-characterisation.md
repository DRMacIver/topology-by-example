---
name: 'Characterisation of algebraic domains as sober $B$-spaces'
kind: general
status: lean
lean: TopologyByExample.bSpace_dSpace_iff_algebraicDcpo_scott
concerns:
  properties: [b-space, d-space, sober, scott]
---
## Statement

A topological space $X$ is both a [$B$-space](../properties/b-space.md) and a [$d$-space](../properties/d-space.md) if and only if $(X, \le_\tau)$ is an algebraic directed-complete partial order and $X$ [has the Scott topology](../properties/scott.md) of $\le_\tau$.

## Proof

*If $X$ is a $B$-space and a $d$-space.* Since [$B$-spaces are $C$-spaces](b-space-implies-c-space.md), $X$ is a continuous directed-complete partial order with its Scott topology. An element $y$ is compact ($y \ll y$) if and only if $y \in \operatorname{int}(\uparrow y)$, if and only if $\uparrow y$ is open; the $B$-space condition therefore ensures that the compact elements below $x$ form a nonempty directed set with least upper bound $x$.

*If $(X, \le_\tau)$ is an algebraic directed-complete partial order with the Scott topology.* Every algebraic directed-complete partial order is continuous, so $X$ is a $d$-space. For any open set $U$ and $x \in U$, the directed set of compact elements below $x$ has least upper bound $x \in U$ and therefore meets $U$ at some compact element $y \in U$ with $y \le_\tau x$; because $y \ll y$, the principal upper set $\uparrow y$ is Scott-open and contains $x$. $\blacksquare$
