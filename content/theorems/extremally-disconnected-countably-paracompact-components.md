---
name: Countably compact components of extremally disconnected countably paracompact spaces
kind: general
concerns:
  properties: [extremally-disconnected, countably-paracompact, countably-compact]
status: lean
lean: TopologyByExample.BaireComponents.countablyCompact_component
---
## Statement

Every component of an [extremally disconnected](../properties/extremally-disconnected.md)
[countably paracompact](../properties/countably-paracompact.md) space $X$
is [countably compact](../properties/countably-compact.md).

## Proof

Let $C$ be a component. Given a countable open cover of $C$, choose open
representatives in $X$ and adjoin the open set $X \setminus C$.
Take a locally finite open refinement covering $X$.

Fix $x\in C$ and a neighbourhood $W$ of $x$ meeting only finitely many members
of the refinement. For each member $V$ meeting $C$, the closure $\overline V$
is both open and closed, so it [contains $C$](preconnected-subset-clopen.md).
In particular $x\in\overline V$, and hence $V$ meets $W$.

Thus only finitely many members of the refinement meet $C$. They cover $C$,
and each lies in an open representative since it meets $C$. The corresponding
members of the original cover give a finite subcover. $\blacksquare$
