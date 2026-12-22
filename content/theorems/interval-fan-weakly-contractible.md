---
name: Weak contractibility of interval fans over totally path disconnected spaces
kind: transfer
operator: interval-fan
clauses:
  - [~arg1.totally-path-disconnected, result.weakly-contractible]
status: lean
lean: TopologyByExample.IntervalFan.weaklyContractible
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.IntervalFan.weaklyContractible"
---
## Statement

If $X$ is [totally path disconnected](../properties/totally-path-disconnected.md),
then its [interval fan](../operators/interval-fan.md) is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

The fan contains the apex. Each sphere $S^n$ is locally path connected,
being a retract by radial projection of the open set
$\mathbb R^{n+1}\setminus\{0\}$. Hence every map from a sphere to the
fan [contracts](interval-fan-nullhomotopic.md). $\blacksquare$
