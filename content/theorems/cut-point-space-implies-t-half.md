---
name: 'Cut-point spaces are $T_{1/2}$'
kind: implication
hypotheses: [cut-point-space]
conclusion: t-half
status: lean
lean: TopologyByExample.THalfSpace.of_cutPointSpace
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) satisfies
[$T_{1/2}$](../properties/t-half.md).

## Proof

Fix $x$ and choose open sets $U,V$ separating $X\setminus\{x\}$.
If $x\notin U\cup V$, then $\{x\}$ is closed. Otherwise $U,V$ form
an open cover of $X$ by two nonempty sets, so they meet by connectedness.
As their only possible common point is $x$, their intersection is the
open singleton $\{x\}$. $\blacksquare$
