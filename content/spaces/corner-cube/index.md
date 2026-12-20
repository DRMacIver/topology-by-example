---
name: Cube with restricted neighbourhoods at one corner
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CornerCube.Space
  module: TopologyByExample.Spaces.CornerCube
forms:
  subject: the cube with restricted neighbourhoods at one corner
---
## Definition

In $Q=[0,1]^3$ put $o=(0,0,0)$ and $b=(1,1,1)$. Call $P\subseteq Q$
*thin* if there is a countable set $D\subseteq[0,1]$ such that every
point of $P$ has at least two of its three coordinates in $D$.
Equivalently, $P$ is covered by countably many lines parallel to
coordinate axes.

An ordinarily open subset $U$ of $Q$ is open in the modified cube
if either $o\notin U$ or both of the following hold.

* The complement $P=Q\setminus U$ is thin.
* Some ordinary neighbourhood of $b$ meets $P$ in a countable set.

This defines a topology because the two conditions on $P$ pass to
subsets and finite unions.

## Description

The cube has the [fixed-point property](fixed-point-property.md).
It is [locally arc connected](locally-arc-connected.md), yet
[no arc joins the two corners](arc-connected.md).
