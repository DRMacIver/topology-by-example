---
name: 'Twice-punctured plane'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TwicePuncturedPlane.nonempty}
lean:
  type: TopologyByExample.TwicePuncturedPlane
  module: TopologyByExample.Spaces.TwicePuncturedPlane
forms:
  subject: the twice-punctured plane
---
## Definition

The **twice-punctured plane** is $P=\mathbb C\setminus\{0,-1\}$
with the topology induced by the complex plane.

## Description

Draw the two circles of radius $1/2$ about the missing points.
They touch at $-1/2$. The plane with these punctures
[deforms onto their union](results/deformation.md), a
[figure eight](../figure-eight/index.md), so its
[fundamental group](results/fundamental-group.md) is free on two generators.

The punctures have a useful interpretation for
[ordered triples](../ordered-plane-triples/results/coordinates.md).
For three points $a,b,d$ with $a\ne b$, the ratio $(d-b)/(b-a)$
equals $0$ when $d=b$ and $-1$ when $d=a$.
