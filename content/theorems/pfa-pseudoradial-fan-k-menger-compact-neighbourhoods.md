---
name: Compact neighbourhoods in pseudoradial spaces of countable fan tightness under PFA
kind: implication
hypotheses: [pseudoradial, k-menger, countable-fan-tightness]
conclusion: weakly-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.local_pseudoradial
lean_proof: "TopologyByExample.Bisequential.local_pseudoradial (X := X) h2 h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [$k$-Menger](../properties/k-menger.md)
[pseudoradial space](../properties/pseudoradial.md) with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

This is the case of pseudoradial spaces in the
[compact neighbourhood theorem](bisequential-compact-neighbourhoods.md). $\blacksquare$
