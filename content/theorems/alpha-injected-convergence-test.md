---
name: 'Testing the $\alpha$-properties by matching convergence at a single point'
kind: general
concerns:
  properties: [almost-discrete, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.of_convergence_test
---
## Statement

Let $X$ be a space whose points except possibly $x$ are isolated.
Suppose there are an injection $f:X\to Y$ and a point $y\in Y$
such that, for each $A\subseteq X$, the set $A$ converges to $x$
if and only if $f[A]$ converges to $y$. Here convergence of a set
means that every neighbourhood of the limit misses only finitely
many of its points. The point $y$ need not equal $f(x)$.

If $Y$ has one of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md),
then so does $X$.

## Proof

An infinite set cannot converge to an isolated point, so take rows
converging to $x$. Their images converge to $y$ and remain pairwise
disjoint if the original rows were disjoint. Apply the property to these images. The selected set lies in the union of the images, so
its inverse image is countably infinite and converges to $x$.
All the intersection and difference conditions on the rows follow
by injectivity.
$\blacksquare$
