---
name: Homeomorphic to its own countable power
status: lean
lean: TopologyByExample.CantorSet.nonempty_homeomorph_pi
order: 2
---
## Statement

The Cantor set $C$ is homeomorphic to its countable power $C^{\mathbb{N}}$.

## Proof

This is the case $X = \{0, 1\}$ of the theorem that
[a countable power is homeomorphic to its square and to its own countable power](../../../theorems/countable-power-square-and-power.md).
Explicitly, fix a bijection $\pi : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$; then
$x \mapsto ((x_{\pi(m, n)})_n)_m$ is a homeomorphism of $C$ onto $C^{\mathbb{N}}$.
$\blacksquare$
