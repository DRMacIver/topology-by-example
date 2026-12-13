---
name: Countable powers and having a closed point
kind: transfer
operator: countable-power
rule: iff-all
property: has-closed-point
status: lean
lean: TopologyByExample.GapTransfers.hasClosedPoint_power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ [has a closed point](../properties/has-closed-point.md) if and only if $X$ does.

## Proof

If $\{x\}$ is closed in $X$, then the constant sequence at $x$ is closed as a countable intersection of preimages of $\{x\}$. Conversely, if $\{f\}$ is closed in $X^{\mathbb{N}}$, then $\{f(0)\}$ is closed as its preimage under updating coordinate $0$. $\blacksquare$
