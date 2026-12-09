---
name: Contractible spaces are simply connected
kind: implication
hypotheses:
- contractible
conclusion: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.contractible_simplyConnected
---
## Statement

Every [contractible](../properties/contractible.md) space is [simply connected](../properties/simply-connected.md).

## Proof

A contraction of $X$ onto a point $x_0$ makes $X$ path-connected and deforms every loop based at $x_0$ through loops to the constant loop at $x_0$. $\blacksquare$
