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

Let $I = [0, 1]$. The **continuum power of the discrete naturals** is the product $\mathbb{N}^I$ with the product topology, where each factor $\mathbb{N}$ carries the discrete topology. A *basic cylinder* is a set of the form
$$
\{f \in \mathbb{N}^I : f(t) = n_t \text{ for all } t \in F\},
$$
where $F \subseteq I$ is finite and $n_t \in \mathbb{N}$ for each $t \in F$; these basic cylinders form a base of clopen sets for the product topology.

## Description

The space is [separable](separable.md), [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and [Baire](baire.md), with [cardinality](results/cardinality.md) $2^{\mathfrak{c}}$. It contains a [closed discrete subset of cardinality $\mathfrak{c}$](closed-discrete-continuum.md), so by [Jones's lemma](../../theorems/jones-lemma-implies-not-normal.md) it is not normal. It is also [not countably metacompact](countably-metacompact.md), [not first countable](first-countable.md), [not weakly locally compact](weakly-locally-compact.md) and [not pseudocompact](pseudocompact.md).
