---
name: 'For infinite $\kappa$, every $\kappa$-bounded space is countably compact'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.KappaBounded.countablyCompactSpace
concerns:
  properties: [omega-bounded, countably-compact]
---
## Statement

Let $\kappa$ be an infinite cardinal. Every *$\kappa$-bounded* space, one in which every set of cardinality at most $\kappa$ has compact closure, is [countably compact](../properties/countably-compact.md).

## Proof

In particular every countable set has compact closure. The space is therefore [ω-bounded](../properties/omega-bounded.md), which [implies countable compactness](omega-bounded-implies-countably-compact.md). $\blacksquare$
