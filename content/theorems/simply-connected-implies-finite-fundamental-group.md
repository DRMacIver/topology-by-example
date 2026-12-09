---
name: Simply connected spaces have finite fundamental group
kind: implication
hypotheses:
- simply-connected
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

At every basepoint $x$, the fundamental group $\pi_1(X, x)$ has only one element and is therefore finite. $\blacksquare$
