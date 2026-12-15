---
name: Developable spaces are R₀
kind: implication
hypotheses: [developable]
conclusion: r0
status: lean
lean: TopologyByExample.Develop.r0
---
## Statement

Every [developable](../properties/developable.md) space is
[$R_0$](../properties/r0.md).

## Proof

Suppose every neighbourhood of $y$ contains $x$. At each level of
a development, any cover member containing $y$ also contains $x$.
Thus $y$ belongs to the star of $x$ at every level. Since these
stars form a neighbourhood base at $x$, every neighbourhood of $x$
contains $y$. $\blacksquare$
