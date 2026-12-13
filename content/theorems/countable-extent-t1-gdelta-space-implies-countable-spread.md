---
name: T₁ $G_\delta$ spaces of countable extent have countable spread
kind: implication
hypotheses:
- countable-extent
- t1
- gdelta-space
conclusion: countable-spread
status: lean
lean: TopologyByExample.GDeltaSpace.countableSpread
cross_ids:
  pi-base:
  - T000792
---
## Statement

T₁ $G_\delta$ spaces of countable extent have countable spread.

## Proof

Let $D$ be discrete. For each $x\in D$, choose an open neighbourhood $U_x$ meeting $D$ only at $x$. Since singletons are closed, $U_x\setminus\{x\}$ is open and disjoint from $D$, so it misses $\overline D$. Thus $D=\overline D\cap\bigcup_{x\in D}U_x$. The open union is a countable union of closed sets. Intersecting them with $\overline D$ expresses $D$ as a countable union of closed discrete sets, each countable by countable extent. $\blacksquare$
