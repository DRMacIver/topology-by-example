---
name: Complex projective spaces
parameters: 'a nonnegative integer $n$, the complex dimension'
conditions:
  - {id: positive, statement: '$n\ge 1$', lean: '(1 ≤ n)'}
  - {id: even, statement: '$n$ is even', lean: '(Even n)'}
  - {id: odd, statement: '$n$ is odd', lean: '(Odd n)'}
lean:
  binders: '(n : ℕ)'
  space: TopologyByExample.BlowUp.CP n
  module: TopologyByExample.Spaces.BlowUp.CPProfile
forms:
  subject: a complex projective space
---
## Definition

Complex projective $n$-space $\mathbb{CP}^n$ consists of the complex lines
through the origin in $\mathbb C^{n+1}$, with the quotient topology from
$\mathbb C^{n+1}\setminus\{0\}$. Write $[z_0:\cdots:z_n]$ for the line
spanned by a nonzero vector $(z_0,\ldots,z_n)$. Simultaneous multiplication
of all coordinates by a nonzero complex scalar leaves the line unchanged.

## Description

The points with last nonzero coordinate $z_j$ form an open $2j$-cell in
a [finite cell structure](values/cw.md). There is a single
[homology generator](results/homology.md) in each of the degrees
$0,2,\ldots,2n$. In particular $\mathbb{CP}^0$ is a point, and
$\mathbb{CP}^2$ is the [complex projective plane](../../spaces/complex-projective-plane/index.md).

In positive complex dimension the action of a continuous self-map
on the generator in degree two
[determines every higher trace](results/traces.md).
In even complex dimension this forces a [fixed point](values/fixed.md).
In odd complex dimension even a [fixed-point-free involution](results/involution.md)
exists.
