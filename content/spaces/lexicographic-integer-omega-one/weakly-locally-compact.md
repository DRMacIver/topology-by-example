---
value: false
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
---
## Proof

Suppose a point $x \in \mathbb{Z}^{\omega_1}$ had a compact neighbourhood $K$. Since [every compact subset is finite](anticompact.md), $K$ would be finite. Because singletons are closed in an order topology, removing the finitely many points of $K \setminus \{x\}$ from the interior of $K$ would leave $\{x\}$ open, contradicting that [no point is isolated](scattered.md). $\blacksquare$
