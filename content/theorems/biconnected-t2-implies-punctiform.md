---
name: Hausdorff biconnected spaces are punctiform
kind: implication
hypotheses:
- t2
- biconnected
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.biconnected_t2_punctiform
---
## Statement

Every [Hausdorff](../properties/t2.md) [biconnected](../properties/biconnected.md) space is [punctiform](../properties/punctiform.md).

## Proof

Any compact connected subset $K$ of a Hausdorff biconnected space is itself a compact Hausdorff biconnected subspace, hence has at most one point. $\blacksquare$
