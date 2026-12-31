---
name: Ramsey selection in countable powers
order: 4
status: lean
lean: TopologyByExample.Alpha.TowerGroup.ramsey_power
---
## Statement

For every countable set $I$ the power $H(B)^I$ has the
[Ramsey property](../../../theorems/bisequential-ramsey.md).

## Proof

As in the [strict Fréchet argument](countable-powers.md), embed the
power into $C_p(B,(\mathbb Z/2\mathbb Z)^I)$. The [γ property](gamma.md)
and metrizability of the target give
[Ramsey selection](../../../theorems/pointwise-ramsey-gamma.md) in
the ambient function space. It
[passes to the subspace](../../../theorems/ramsey-inducing.md).
$\blacksquare$
