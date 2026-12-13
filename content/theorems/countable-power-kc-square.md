---
name: A countable power has KC square iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: kc-square
status: lean
lean: TopologyByExample.CorePowerTransfers.kcSquare_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ has [KC square](../properties/kc-square.md) if and only if $X$ has KC square.

## Proof

Interleaving even and odd coordinates gives a homeomorphism $X^{\mathbb{N}} \times X^{\mathbb{N}} \cong X^{\mathbb{N}}$. Hence $X^{\mathbb{N}} \times X^{\mathbb{N}}$ is [KC](../properties/kc-space.md) if and only if $X^{\mathbb{N}}$ is KC, which holds if and only if $X$ has KC square by the theorem that [a countable power is KC iff the space has KC square](countable-power-kc-space.md). $\blacksquare$
