---
name: 'Discrete families are disjoint'
kind: implication
hypotheses: [sigma-discrete-base]
conclusion: sigma-disjoint-base
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.of_sigmaDiscrete
---
## Statement

A [σ-discrete base](../properties/sigma-discrete-base.md) is
[σ-disjoint](../properties/sigma-disjoint-base.md).

## Proof

If two distinct members of a discrete family met at $x$,
every neighbourhood of $x$ would meet both. $\blacksquare$
