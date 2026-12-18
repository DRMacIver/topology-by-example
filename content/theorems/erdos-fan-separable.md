---
name: Separability of an Erdős fan
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metrizable, ~result.separable, arg1.separable]
  - [~arg1.metrizable, ~arg1.separable, result.separable]
status: lean
lean: TopologyByExample.ErdosFan.separable
lean_proof: "⟨fun h ↦ (TopologyByExample.ErdosFan.separable h).mp, fun h ↦ (TopologyByExample.ErdosFan.separable h).mpr⟩"
---
## Statement

For a nonempty [metrizable](../properties/metrizable.md) space $X$, the
[Erdős fan](../operators/erdos-fan.md) $F_E(X)$ is
[separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

The space $E$ is [second countable](../spaces/complete-erdos-dispersion-space/second-countable.md)
and hence separable. If $X$ is separable then so are $E\times X$ and its
[continuous image](erdos-fan-metrizable.md) $F_E(X)$.
Conversely, if the fan is separable, its open subspace obtained by removing
the tip is separable. This subspace is [homeomorphic](erdos-fan-metrizable.md)
to $(E\setminus\{p\})\times X$, which projects continuously onto $X$.
Thus $X$ is separable. $\blacksquare$
