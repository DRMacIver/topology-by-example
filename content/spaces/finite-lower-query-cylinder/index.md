---
name: Finite lower Vietoris hyperspace of the cylinder space of finite extension tests
construction:
  operator: finite-lower
  args: [query-cylinder]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.QueryCylinder.Space
  module: TopologyByExample.Spaces.QueryCylinder
forms:
  subject: the finite lower Vietoris hyperspace of the cylinder space of finite extension tests
---
## Definition

Let $X$ be the [cylinder space of finite extension tests](../query-cylinder/index.md).
Take its [finite lower Vietoris hyperspace](../../operators/finite-lower.md)
$\mathcal F_-(X)$. The points are nonempty finite sets of labelled words,
and a basic open set requires them to meet each of a finite list of
prescribed open subsets of $X$. Write $H(U)$ for the family of sets
meeting $U$.

## Description

This is a [countable](../../theorems/finite-lower-countable.md),
[second countable](../../theorems/finite-lower-second-countable.md)
[$T_D$ space](../../theorems/finite-lower-t-d.md).
It is [coherent](../../theorems/finite-lower-coherent.md) and
[core-compact](../../theorems/finite-lower-core-compact.md),
yet [the singleton of the empty word has no compact neighbourhood](weakly-locally-compact.md).
The [specialisation order is inclusion](../../theorems/finite-lower-t-d.md).
Every [bounded directed family has a greatest member](../../theorems/finite-lower-bounded-directed.md),
but the whole hyperspace is directed and has
[no upper bound](../../theorems/finite-lower-d-space.md).
