---
name: Antipodal quotient of the nonzero real sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AntipodalSequences.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AntipodalSequences.nontrivial}
lean:
  type: TopologyByExample.AntipodalSequences.Space
  module: TopologyByExample.Spaces.AntipodalSequences
forms:
  subject: the antipodal quotient of the nonzero real sequences
---
## Definition

On the [punctured countable power of the real line](../punctured-real-power/index.md)
$E=\mathbb R^{\mathbb N}\setminus\{0\}$ identify $x$ with $-x$. Let $X$
be the set of pairs $\{x,-x\}$ with the quotient topology for the map
$q\colon E\to X$ sending $x$ to its pair.

## Description

The projection is a [double covering](results/double-covering.md) with
[contractible](../punctured-real-power/contractible.md) total space.
Thus $X$ is [aspherical](aspherical.md), and its
[fundamental group](results/fundamental-group.md) has order two.
In particular an aspherical space can have
[torsion in its fundamental group](torsion-free-fundamental-group.md).
