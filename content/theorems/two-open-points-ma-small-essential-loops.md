---
name: Essential loops in small two-point extensions under Martin’s axiom
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.cardinality-less-than-c, ~arg1.t1, arg1.discrete, ~result.semilocally-simply-connected]
axioms: [martins-axiom-sigma-centred]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_semiSimple_of_ma
lean_proof: >-
  fun hc ht hs => Classical.byContradiction fun h =>
    @TopologyByExample.TwoOpenPoints.not_semiSimple_of_ma X _ ht a1 hc h hs
---
## Statement

Assume [Martin’s axiom for σ-centred posets](../axioms/martins-axiom-sigma-centred.md).
If $X$ is a nondiscrete [$T_1$](../properties/t1.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md),
its [extension by two isolated points](../operators/two-open-points.md)
is not [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The assumption makes the
[compact partition number equal to the continuum](ma-sigma-centred-compact-partition-number.md).
Apply the [essential loop obstruction](two-open-points-small-partition-obstruction.md).
$\blacksquare$
