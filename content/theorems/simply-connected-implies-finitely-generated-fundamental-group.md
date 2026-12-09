---
name: Simply connected spaces have finitely generated fundamental group
kind: implication
hypotheses:
- simply-connected
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

At every basepoint $x$, the fundamental group $\pi_1(X, x)$ is trivial and hence finitely generated. $\blacksquare$
