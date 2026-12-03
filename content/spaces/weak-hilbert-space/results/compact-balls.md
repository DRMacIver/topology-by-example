---
name: Weak compactness of norm balls
order: 20
status: lean
lean: TopologyByExample.WeakHilbert.isCompact_ball
references:
  - {source: kehle-2025, locator: 'Theorem 4.12'}
---
## Statement

For every $r \in \mathbb{R}$, the closed norm ball
$\{x \in H : \lVert x \rVert \le r\}$ is weakly compact.

## Proof

The [Riesz homeomorphism](riesz-correspondence.md) preserves the norm and
carries this ball to the closed ball of radius $r$ around $0$ in the dual
space $H^*$. For $r < 0$ the ball is empty; for $r = 0$ it is the singleton
$\{0\}$; and for $r > 0$ it is weak-star compact by the Banach–Alaoglu
theorem (rescaling the closed unit ball). $\blacksquare$
