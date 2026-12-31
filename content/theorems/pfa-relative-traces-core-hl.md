---
name: Compact neighbourhoods in hereditarily Lindelöf core-compact $k$-Menger spaces under PFA
kind: implication
hypotheses: [hereditarily-lindelof, core-compact, k-menger]
conclusion: weakly-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.core_hereditarilyLindelof
lean_proof: "@TopologyByExample.Bisequential.core_hereditarilyLindelof X t h3 a1 h1 h2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[core-compact](../properties/core-compact.md)
[$k$-Menger](../properties/k-menger.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

For any point $x$ take an open neighbourhood $U\ll X$. Every open
cover of $X$ has a finite subfamily covering $U$, so $U$ lies in a
[compact set](pfa-relative-traces-bounds.md). This set is a compact
neighbourhood of $x$. $\blacksquare$
