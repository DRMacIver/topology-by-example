---
name: The one-point compactification of a countable discrete space is linearly orderable
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countable, ~arg1.discrete, result.linearly-orderable]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_countable_discrete_linearlyOrderable
lean_proof: "fun _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_countable_discrete_linearlyOrderable"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a
[countable](../properties/countable.md) [discrete](../properties/discrete.md) space is
[linearly orderable](../properties/linearly-orderable.md).

## Proof

If $X$ is finite, then its one-point compactification $X^*$ is finite and $T_1$, hence discrete and
linearly orderable. If $X$ is countably infinite, any bijection $X \simeq \mathbb{N}$ extends to a
homeomorphism from $X^*$ onto $\omega + 1$ with its order topology. $\blacksquare$
