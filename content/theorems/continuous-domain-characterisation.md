---
name: 'Characterisation of continuous domains as sober $C$-spaces'
kind: general
status: lean
lean: TopologyByExample.cSpace_dSpace_iff_continuousDcpo_scott
concerns:
  properties: [c-space, d-space, sober, scott]
---
## Statement

A topological space $X$ is both a [$C$-space](../properties/c-space.md) and a [$d$-space](../properties/d-space.md) if and only if $(X, \le_\tau)$ is a continuous directed-complete partial order and $X$ [has the Scott topology](../properties/scott.md) of $\le_\tau$.

## Proof

*If $X$ is a $C$-space and a $d$-space.* Every [$C$-space that is a $d$-space has the Scott topology](c-space-d-space-implies-scott.md), and $(X, \le_\tau)$ is directed-complete by the $d$-space property. For any points $y, x \in X$, $y$ is way below $x$ in $(X, \le_\tau)$ if and only if $x \in \operatorname{int}(\uparrow y)$: if $x \in \operatorname{int}(\uparrow y)$ and $D$ is a directed set with least upper bound $s \ge_\tau x$, then $s \in \operatorname{int}(\uparrow y)$ meets $D$ at some $d \ge_\tau y$; conversely, if $y \ll x$, then $x = \bigvee \{z : x \in \operatorname{int}(\uparrow z)\}$ yields $z \ge_\tau y$ with $x \in \operatorname{int}(\uparrow z) \subseteq \operatorname{int}(\uparrow y)$. Thus the set of elements way below $x$ is nonempty and directed with least upper bound $x$.

*If $(X, \le_\tau)$ is a continuous directed-complete partial order with the Scott topology.* Directed completeness together with Scott-openness of all open sets gives the $d$-space property. Given an open set $U$ and $x \in U$, the set $\{y : y \ll x\}$ is directed with least upper bound $x \in U$, so some $y \in U$ satisfies $y \ll x$; interpolation of $\ll$ in a continuous poset makes $\{z : y \ll z\}$ a Scott-open subset of $\uparrow y$ containing $x$, giving $x \in \operatorname{int}(\uparrow y)$. $\blacksquare$
