---
name: Real projective seven-space
aliases: ['$\mathbb{R}P^7$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SevenProjective.nonempty}
lean:
  type: TopologyByExample.SevenProjective.Space
  module: TopologyByExample.Spaces.SevenSphere.Projective
forms:
  subject: real projective seven-space
---
## Definition

**Real projective seven-space** $\mathbb{R}P^7$ is the quotient of the
[seven-sphere](../seven-sphere/index.md) $S^7$ by the identification
$x\sim -x$. Write $q:S^7\to\mathbb{R}P^7$ for the quotient map and
$[x]=q(x)$ for the antipodal pair containing $x$.

## Description

Real projective seven-space is a [compact](compact.md),
[path connected](path-connected.md), [homogeneous](homogeneous.md)
[CW-complex](cw-complex.md) with [fundamental group of order two](finite-fundamental-group.md).
Octonion multiplication gives it an [H-space structure](h-space.md),
but it [admits no topological group structure](admits-topological-group-structure.md).
A quarter turn on the sphere induces a
[fixed-point-free involution](homeomorphism-fixed-point-property.md).
