---
name: 'Local second countability from a σ-point-finite base in a Baire space'
kind: implication
hypotheses: [locally-ccc, baire, sigma-point-finite-base]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.locallySecondCountable
---
## Statement

A [locally ccc](../properties/locally-ccc.md)
[Baire space](../properties/baire.md) with a
[σ-point-finite base](../properties/sigma-point-finite-base.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

Take the interior of a neighbourhood satisfying the countable chain
condition. This open neighbourhood inherits the chain condition and
is Baire. Traces of basic open sets give a base for the subspace and
taking traces preserves point finiteness. Thus the neighbourhood
[has a countable base](sigma-point-finite-base-baire-ccc-imply-second-countable.md).
$\blacksquare$
