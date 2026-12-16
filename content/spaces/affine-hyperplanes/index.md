---
name: Complements of finite-coordinate affine hyperplanes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AffineHyperplanes.Space
  module: TopologyByExample.Spaces.AffineHyperplanes
forms:
  subject: the topology of complements of finite-coordinate affine hyperplanes
---
## Definition

On $\mathbb R^{\mathbb N}$ take as a subbasis the sets
$\{x:f(x)\ne 0\}$ for all affine functions $f$ of finitely many
coordinates. An affine function here satisfies
$$
f(x+t(y-z))=f(x)+t(f(y)-f(z))
$$
for real $t$. Nonconstant functions give complements of hyperplanes.
The constant functions contribute only the empty set and the whole
space.

## Description

This [$T_1$](t1.md) topology is
[strongly $2$-homogeneous](strongly-2-homogeneous.md).
It contains a sequence whose range is
[discrete](results/discrete-range.md), yet which
[converges to every point of a line](results/convergence.md).
Its limits yield a failure of [coherence](coherent.md).
