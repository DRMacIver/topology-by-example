---
name: "\u03a3-compact, Submetrizable implies Weight at most $\\mathfrak{c}$"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

A [σ-compact submetrizable space has a countable network](sigma-compact-submetrizable-implies-countable-network.md), and every
[space with a countable network has weight at most $\mathfrak{c}$](countable-network-implies-weight-at-most-c.md).
$\blacksquare$
