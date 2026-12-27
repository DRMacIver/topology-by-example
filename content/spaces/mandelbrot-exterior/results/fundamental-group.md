---
name: 'Winding number'
status: lean
lean: TopologyByExample.MandelbrotExterior.fundamentalGroup_mulEquiv_int
order: 4
---
## Statement

For every $c\in E$, $\pi_1(E,c)$ is isomorphic to the additive group of integers.

## Proof

In [cylinder coordinates](cylinder.md) retract the real factor linearly to the height
of $c$. This deformation fixes the circle at that height, so the fundamental group
is that of a circle. Winding number in the parameter plane about any point of $M$ gives the same
homomorphism, since winding is locally constant off a loop and
[$M$ is connected](../../mandelbrot-set/connected.md). The circle of radius three
about zero, joined to $c$ by a path and traversed once counterclockwise, has winding
number one by the [escape bound](../../mandelbrot-set/results/escape-test.md).
This homomorphism from an infinite cyclic group onto $\mathbb Z$ is an isomorphism. $\blacksquare$
