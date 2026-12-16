---
name: Partition into finite blocks of every positive size
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrbitArray.Point false
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle07
forms:
  subject: the partition into finite blocks of every positive size
---
## Definition

Take $X=\{(n,k)\in\mathbb N^2:k\le n\}$.
Give $X$ the topology in which the open sets are all unions of
the rows $R_n=\{(n,k):0\le k\le n\}$.

## Description

This [partition space](partition-topology.md) is [countable](countable.md) and has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
