---
name: Spaces of twisted cylinder functions are metacompact
kind: general
concerns:
  properties: [metacompact]
status: lean
lean: TopologyByExample.TwistedFunctions.metacompactSpace
---
## Statement

Let $K$ be a [scalar ring](../glossary/twisted-cylinder-functions.md). Then the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) $T(K)$ is [metacompact](../properties/metacompact.md).

## Proof

For $f\in T(K)$ let $O_f=\{g:c_f\in E(g)\}$. This set is open, and it contains $f$, because $c_f\in E(f)$. A function $g$ lies in $O_f$ only if $c_f$ belongs to the finite set $E(g)$. As different functions $f$ have different numbers $c_f$, this holds for only finitely many $f$. A space whose points have open neighbourhoods $O_f$ such that every point lies in only finitely many of them is [metacompact](point-finite-neighbourhoods-metacompact.md). $\blacksquare$
