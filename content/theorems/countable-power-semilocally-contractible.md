---
name: Semilocal contractibility of countable powers
kind: transfer
operator: countable-power
conditions: [arg1.nonempty]
clauses:
  - [~result.semilocally-contractible, arg1.contractible]
  - [~arg1.contractible, result.semilocally-contractible]
lean_proof: "⟨fun h ↦ TopologyByExample.LocalHomotopy.semiContractible_power.mp h, fun h ↦ TopologyByExample.LocalHomotopy.semiContractible_power.mpr h⟩"
status: lean
lean: TopologyByExample.LocalHomotopy.semiContractible_power
---
## Statement

For nonempty $X$, the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$ is [semilocally contractible](../properties/semilocally-contractible.md)
if and only if $X$ is [contractible](../properties/contractible.md).

## Proof

Suppose a neighbourhood of the constant sequence at $x$ contracts
in the power. It contains a basic neighbourhood restricting only
finitely many coordinates. Pick an unrestricted coordinate $k$ and
embed $X$ into the neighbourhood by varying only the $k$th coordinate
and keeping the others equal to $x$. Restrict the contraction to
this copy and project onto coordinate $k$ to contract $X$.

Conversely, if $X$ is contractible then
[so is the power](countable-power-contractible.md), and the whole
power serves as a neighbourhood at each point. $\blacksquare$
