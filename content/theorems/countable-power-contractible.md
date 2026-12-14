---
name: Countable powers and contractibility
kind: transfer
operator: countable-power
rule: iff-all
property: contractible
status: lean
lean: TopologyByExample.GapTransfers.contractibleSpace_power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [contractible](../properties/contractible.md) if and only if $X$ is.

## Proof

Applying a contracting homotopy of $X$ coordinatewise contracts $X^{\mathbb{N}}$. Conversely, $X$ is a retract of $X^{\mathbb{N}}$ via the constant-sequence inclusion and the projection onto coordinate $0$, so any contracting homotopy of $X^{\mathbb{N}}$ restricts to one of $X$. $\blacksquare$
