---
name: A finite model of the three-sphere with no closed points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OddThreeSphere.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.OddThreeSphere.distinct}
  - {condition: odd-class-sizes, status: lean, lean: TopologyByExample.OddThreeSphere.odd}
  - {condition: three-sphere-type, status: lean, lean: TopologyByExample.OddThreeSphere.equiv}
lean:
  type: TopologyByExample.OddThreeSphere.Space
  module: TopologyByExample.Spaces.OddThreeSphere
forms:
  subject: the finite model of the three-sphere with no closed points
---
## Definition

Let $B$ be the [private extension](../../operators/private-extension.md) of the
[two-pole extension of the nonzero sign triples](../two-pole-sign-triples/index.md),
with the labels from $0$ through $83$ used for the
[model with one closed point](../pointed-three-sphere-model/index.md). Take $2i+3$ copies of each point
labelled $i$, and give their union $Z$ the topology induced by the
map $q:Z\to B$ forgetting the copy index.

## Description

The classes of topologically indistinguishable points are exactly the fibres
of $q$, since $B$ is [$T_0$](../../theorems/private-extension-basis.md). Their sizes are odd and pairwise distinct. This
[semiregular](semiregular.md) space has [no closed point](has-closed-point.md)
and [no isolated points](has-isolated-point.md). It is
[homotopy equivalent](simply-connected.md) to the two-pole extension of the
nonzero sign triples.
