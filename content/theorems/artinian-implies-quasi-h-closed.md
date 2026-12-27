---
name: Artinian spaces are quasi-H-closed
kind: implication
hypotheses: [artinian]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.QuasiHClosedSpace.of_artinian
---
## Statement

Every [Artinian](../properties/artinian.md) space is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Among the open sets $X\setminus\overline F$ for finite $F\subseteq X$ choose a minimal one.
If it contains $x$, replacing $F$ by $F\cup\{x\}$ strictly decreases the open set.
Thus $F$ is dense and [the finite dense subset criterion](finite-dense-implies-quasi-h-closed.md) applies. $\blacksquare$
