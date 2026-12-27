---
name: Quaternionic projective plane
aliases: ['$\mathbb{HP}^2$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.QuaternionPlane.nonempty}
lean:
  type: TopologyByExample.QuaternionPlane.Plane
  module: TopologyByExample.Spaces.CWQuaternionPlane
forms:
  subject: the quaternionic projective plane
---
## Definition

Write $\mathbb H$ for the quaternions with the Euclidean topology on
their four real coordinates. The quaternionic projective plane
$\mathbb{HP}^2$ is the space of left quaternionic lines through the
origin in $\mathbb H^3$, with the quotient topology from
$\mathbb H^3\setminus\{0\}$. Thus
$[a:b:c]=[qa:qb:qc]$ for every $q\in\mathbb H\setminus\{0\}$.

## Description

The [line at infinity](results/line.md) $a=0$ is a four-sphere.
Off it each point has unique coordinates $[1:u:v]$, with
$u=a^{-1}b$ and $v=a^{-1}c$. This gives a
[CW structure](cw-complex.md) with one cell in dimensions zero, four
and eight. The plane is [compact](compact.md),
[simply connected](simply-connected.md) and
[homogeneous](homogeneous.md). Its [Euler characteristic](euler-characteristic-zero.md)
is three and [every homeomorphism fixes a point](homeomorphism-fixed-point-property.md).
