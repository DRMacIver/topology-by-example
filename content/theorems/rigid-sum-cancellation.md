---
name: Cancelling a finite discrete factor with one rigid space
kind: general
concerns: {properties: [rigid, finite, discrete]}
status: lean
lean: TopologyByExample.RigidSpace.cancelDiscrete
---
## Statement

Let $I$ be a nonempty finite discrete space. If $X$ is
[rigid](../properties/rigid.md) and $Y\times I$ is homeomorphic
to $X\times I$, then $Y$ is homeomorphic to $X$.

## Proof

Fix such a homeomorphism $e$. The points $(y,i)$ and $(y,j)$
are in a common orbit since we may permute the copies of $Y$.
Their images lie in a common orbit by conjugation with $e$.
The [orbit description for a rigid space](rigid-sum-orbits.md)
puts these images in one fibre over $X$.

Each fibre over $Y$ therefore maps into a single fibre over $X$.
Both have the same finite size, so the image is the whole fibre.
The map $e$ induces a bijection $Y\to X$. Fix any $i\in I$.
This bijection and its inverse have the continuous formulas
$y\mapsto\pi_1 e(y,i)$ and $x\mapsto\pi_1 e^{-1}(x,i)$.
$\blacksquare$
