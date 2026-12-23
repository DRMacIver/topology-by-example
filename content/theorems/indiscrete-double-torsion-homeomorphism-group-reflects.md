---
name: "Indiscrete double reflects torsion homeomorphism groups"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.torsion-homeomorphism-group, arg1.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.torsion_reflects
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.torsion_reflects (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then so does $X$.

## Proof

For a homeomorphism $f$ of $X$, the map $f\times\mathrm{id}$ is a homeomorphism of the double. If its $n$-th iterate is the identity, then so is the $n$-th iterate of $f$. $\blacksquare$
