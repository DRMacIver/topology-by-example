---
name: $k_{\omega,1}$-spaces are $\sigma$-compact
kind: implication
hypotheses: [k-omega-1-space]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.SatV3.sigmaCompactSpace_of_kOmega
---
## Statement

Every [$k_{\omega,1}$-space](../properties/k-omega-1-space.md) is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

A $k_{\omega,1}$-space is the union of a sequence of compact subspaces that tests closedness. This sequence is a countable cover by compact sets. $\blacksquare$
