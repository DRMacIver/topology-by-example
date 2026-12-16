---
name: Biconnected spaces have trivial first homology
kind: implication
hypotheses: [biconnected]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.BiconnectedSpace.trivialFirstHomology
---
## Statement

Every [biconnected](../properties/biconnected.md) space has
[trivial first homology](../properties/trivial-first-homology.md).

## Proof

Apply [vanishing of positive singular homology](biconnected-positive-singular-homology.md)
in degree one with coefficients in $\mathbb Z$. $\blacksquare$
