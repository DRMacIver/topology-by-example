---
name: Rigid extension of the countable bouquet of circles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidCountableBouquet.Space
  module: TopologyByExample.Spaces.RigidCountableBouquet
forms:
  subject: the rigid extension of the countable bouquet of circles
---
## Definition

Choose a sequence $(d_n)_{n\geq 0}$ with dense range in the
[countable bouquet of circles](../countable-bouquet-of-circles/index.md).
At $d_n$ attach a chain of $n+1$ new points. An open set has open
trace on the bouquet and meets each chain in a final segment, possibly
empty. Whenever it contains $d_n$, it must contain the whole chain at
$d_n$ indexed by $n$.

## Description

The chains make the space [rigid](rigid.md) while preserving
[local connectedness](locally-connected.md). The bouquet still
witnesses the [failure of $\alpha_4$](alpha-4.md) and of
[finite generation of homology](finitely-generated-homology.md).
