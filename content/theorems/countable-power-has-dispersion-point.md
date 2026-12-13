---
name: A countable power has a dispersion point iff the space is a one-point space
kind: transfer
operator: countable-power
clauses:
  - [~result.has-dispersion-point, arg1.has-dispersion-point]
  - [~result.has-dispersion-point, arg1.subsingleton]
  - [~arg1.has-dispersion-point, ~arg1.subsingleton, result.has-dispersion-point]
status: lean
lean: TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff
lean_proof: '⟨fun h ↦ by obtain ⟨h1, h2⟩ := TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h; exact TopologyByExample.HasDispersionPoint.of_subsingleton, fun h ↦ (TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h).2, fun h1 h2 ↦ TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.2 ⟨let ⟨p, _⟩ := h1.exists_point; ⟨p⟩, h2⟩⟩'
---
## Statement

The countable power $X^{\mathbb{N}}$ [has a dispersion point](../properties/has-dispersion-point.md) if and only if $X$ has a dispersion point and [at most one point](../properties/subsingleton.md) (equivalently, $X$ is a one-point space).

## Proof

*If $X^{\mathbb{N}}$ has a dispersion point.* Every space with a dispersion point is nonempty and [biconnected](dispersion-point-implies-biconnected.md). Thus $X^{\mathbb{N}}$ is nonempty, so $X$ is nonempty, and $X$ has at most one point by the theorem that [a countable power is biconnected iff the space has at most one point](countable-power-biconnected.md). Being a one-point space, $X$ has a dispersion point.

*If $X$ has a dispersion point and at most one point.* Since $X$ has a dispersion point, it is nonempty; having at most one point, it is a one-point space. Hence $X^{\mathbb{N}}$ is also a one-point space, and its unique point is a dispersion point. $\blacksquare$
