---
name: Continuum power of the discrete naturals
aliases: []
cross_ids:
  steen-seebach: [103]
  pi-base: S000101
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NaturalsContinuumPower
  module: TopologyByExample.Spaces.NaturalsContinuumPower
forms:
  subject: the continuum power of the discrete naturals
references:
  - {source: steen-seebach-2e, locator: 'Example 103, pp. 123–124'}
  - {source: pi-base, locator: S000101}
---
## Definition

Let $I=[0,1]$. This space is $\mathbb N^I$ with the product topology, where each
factor $\mathbb N$ is discrete. A basic neighbourhood prescribes the values at
finitely many coordinates.

## Description

The space is [separable](separable.md), [Hausdorff](t2.md), and
[zero dimensional](zero-dimensional.md). It has a
[closed discrete subset of cardinality continuum](closed-discrete-continuum.md),
so it is [not normal](../../theorems/jones-lemma-implies-not-normal.md). Its [cardinality](results/cardinality.md)
is $2^{\mathfrak c}$.
