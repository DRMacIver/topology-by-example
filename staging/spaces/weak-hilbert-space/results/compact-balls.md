---
name: Weak compactness of norm balls
order: 20
status: lean
lean: TopologyByExample.WeakHilbert.isCompact_ball
references:
  - {source: kehle-2025, locator: 'Theorem 4.12'}
---
## Statement

For every $r\ge0$ the closed norm ball of radius $r$ about zero is weakly
compact.

## Proof

The [Riesz homeomorphism](riesz-correspondence.md) also preserves the norm.
It carries this ball to the corresponding closed ball of the dual, which
is weak-star compact by the Banach–Alaoglu theorem (rescale the unit ball
for $r>0$ and use a singleton for $r=0$). $\blacksquare$
