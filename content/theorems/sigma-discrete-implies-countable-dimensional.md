---
name: "σ-discrete spaces are countable-dimensional"
kind: implication
hypotheses: [sigma-discrete]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countableDimensional
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) space
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Each discrete subspace is zero-dimensional since its singletons
form a clopen base. The countable discrete cover therefore suffices. $\blacksquare$
