---
name: 'A compact ordinal test through the anchors'
status: lean
lean: TopologyByExample.Alpha.NoethTower.interval_continuous
---
## Statement

The map $h:[0,\omega_1]\to X$ taking $\delta<\omega_1$ to
$a_\delta$ and $\omega_1$ to $\infty$ is continuous.

## Proof

For a block $F(p,A)$ with $p=(\delta,u)$,
[convergence to the stage](../noetherian.md) shows that every
order neighbourhood of $\delta$ contains the ordinal coordinates
of all but finitely many nodes of the block. Its inverse image under
$h$ contains $\delta$ because the anchor $a_\delta$ is in the block.
This inverse image is therefore compact and hence closed in the
ordinal interval. Singleton preimages are closed by injectivity,
which completes the closed subbasis test.
$\blacksquare$
