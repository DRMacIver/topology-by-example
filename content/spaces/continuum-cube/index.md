---
name: Continuum power of the unit interval
aliases: [Tychonoff cube of weight continuum]
cross_ids:
  steen-seebach: [105]
  pi-base: S000103
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ContinuumCube
  module: TopologyByExample.Spaces.ContinuumCube
forms:
  subject: the continuum cube
references:
  - {source: steen-seebach-2e, locator: 'Example 105, pp. 125–126'}
  - {source: pi-base, locator: S000103}
---
## Definition

Let $I=[0,1]$. The **continuum cube** is the set $I^I$ of all functions from
$I$ to $I$, with the product topology. A basic neighbourhood restricts the
values at finitely many coordinates to prescribed open subsets of $I$.

## Description

The continuum cube is [compact](compact.md), [Hausdorff](t2.md),
[separable](separable.md), and [locally injectively path connected](locally-injectively-path-connected.md).
It is [not sequentially compact](sequentially-compact.md): a sequence of
coordinate indicators has no convergent subsequence. The
[Sorgenfrey plane embeds in it](results/sorgenfrey-plane-embeds.md), so it is
[not completely normal](completely-normal.md).
