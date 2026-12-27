---
name: 'Infinitely many closed discs in each neighbourhood'
status: lean
lean: TopologyByExample.MandelbrotInterior.infinite_component_closures_near
order: 25
---
## Statement

Every plane neighbourhood of a point of $B$ contains the entire closures
of infinitely many distinct components of the interior of $M$.

## Proof

Fix $b\in B$ and take $r>0$ with the ball of radius $2r$ about $b$
inside the given neighbourhood. The ball of radius $r$ contains centres
of [infinitely many components](many-components.md).
Discard the [finitely many large components](../../mandelbrot-interior/results/diameters.md)
of diameter at least $r$. Each remaining component has closure contained
in the larger ball, by the triangle inequality. These closures are
[topological closed discs](../../mandelbrot-interior/results/jordan.md). $\blacksquare$
