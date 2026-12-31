---
name: Compact neighbourhoods in $k_1$-spaces of countable fan tightness under PFA
kind: implication
hypotheses: [k1-space, k-menger, countable-fan-tightness]
conclusion: weakly-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.local_kOne
lean_proof: "TopologyByExample.Bisequential.local_kOne (X := X) h2 h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [$k$-Menger](../properties/k-menger.md)
[$k_1$-space](../properties/k1-space.md) with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Apply the [compact neighbourhood theorem](bisequential-compact-neighbourhoods.md)
using compact coherence at each point. $\blacksquare$
