---
name: A finite model of the three-sphere with one closed point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PointedThreeSphere.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.PointedThreeSphere.distinct}
  - {condition: odd-class-sizes, status: lean, lean: TopologyByExample.PointedThreeSphere.odd}
  - {condition: at-most-one-closed-point, status: lean, lean: TopologyByExample.PointedThreeSphere.uniqueClosed}
  - {condition: three-sphere-type, status: lean, lean: TopologyByExample.PointedThreeSphere.equiv}
lean:
  type: TopologyByExample.PointedThreeSphere.Space
  module: TopologyByExample.Spaces.PointedThreeSphere
forms:
  subject: the finite model of the three-sphere with one closed point
---
## Definition

Let $M$ be the [two-pole extension of the nonzero sign triples](../two-pole-sign-triples/index.md),
and let $B$ be its [private extension](../../operators/private-extension.md), with
two isolated leaves above each point of $M$. Thus $B$ has $84$ points.

Choose one of the two poles of $M$ and label it $0$. Assign distinct integers
from $1$ through $83$ to the other points of $B$. For each point labelled $i$
take $2i+1$ copies. Give the resulting set $Z$ the topology induced by the
map $q:Z\to B$ forgetting the copy index.

## Description

The [sign triples form a $T_0$ space](../nonzero-sign-triples/t0.md), so
[$M$ is $T_0$](../../theorems/two-pole-extension-t0.md) and
[so is $B$](../../theorems/private-extension-basis.md). Thus the
fibres of $q$ are precisely the classes of topologically indistinguishable
points of $Z$, and their sizes are odd and pairwise distinct. This
[semiregular](semiregular.md) space is [homotopy equivalent to $M$](simply-connected.md).
It is simply connected and has the
[integral homology of the $3$-sphere](../../theorems/product-three-sphere-model-homology.md).
It has just [one closed point](has-closed-point.md) and
[no isolated points](has-isolated-point.md).
