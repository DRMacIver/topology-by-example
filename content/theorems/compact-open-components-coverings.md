---
name: Paracompactness and local relative compactness from compact open components
kind: general
concerns:
  properties: [open-components, compact, paracompact, locally-relatively-compact]
status: lean
lean: TopologyByExample.BaireComponents.of_compact_components
---
## Statement

A space $X$ whose components are compact and [open](../properties/open-components.md)
is [paracompact](../properties/paracompact.md) and
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

For an open cover $(U_i)_{i\in I}$ choose for each component $C$ a finite
set $F_C\subseteq I$ such that the $U_i$ with $i\in F_C$ cover $C$. Put
$$
V_i=\bigcup_{C\,:\,i\in F_C} (C\cap U_i).
$$
These sets are open, cover $X$ and satisfy $V_i\subseteq U_i$.
Since distinct components are disjoint, each point has its component $C$
as an open neighbourhood meeting only sets $V_i$ with $i\in F_C$.
This proves local finiteness.

Each component is also closed, so this same neighbourhood has compact
closure. $\blacksquare$
