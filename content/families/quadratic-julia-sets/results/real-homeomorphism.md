---
name: 'Sign coordinates on the Cantor fibres'
status: lean
lean: TopologyByExample.exists_homeomorph_realJuliaPoint
order: 53
---
## Statement

For each real $b<-2$ the [sign coding](sign-coding.md)
$\pi_b:\{-1,1\}^{\mathbb N}\to J_b$ is a homeomorphism.

## Proof

Each point specifies a sequence of signs, and no two codes
give the same point because an orbit in $J_b$ never meets the
[escaping critical point](../../../spaces/mandelbrot-set/results/real-trace.md).
This makes the continuous coding a bijection from a compact space
to a Hausdorff space. $\blacksquare$
