---
name: 'Every developable space is $R_0$'
kind: implication
hypotheses: [developable]
conclusion: r0
status: lean
lean: TopologyByExample.Develop.r0
cross_ids:
  pi-base: [T000711]
---
## Statement

Every developable space is $R_0$.

## Proof

Suppose every open neighbourhood of $y$ contains $x$. At each level of a
development, any cover member containing $y$ contains $x$. Thus $y$ belongs
to the star of $x$ at every level. These stars form a neighbourhood basis
at $x$, so every open neighbourhood of $x$ contains $y$. $\blacksquare$
