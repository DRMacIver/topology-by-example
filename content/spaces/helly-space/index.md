---
name: Helly space
aliases: [Nondecreasing maps of the closed unit interval]
cross_ids:
  steen-seebach: [107]
  pi-base: S000105
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Helly.Space
  module: TopologyByExample.Spaces.Helly
forms:
  subject: Helly space
references:
  - {source: steen-seebach-2e, locator: 'Example 107, pp. 127–128'}
  - {source: pi-base, locator: S000105}
---
## Definition

Let $I = [0, 1]$. **Helly space** $H$ consists of all nondecreasing functions $f : I \to I$ (that is, $f(s) \le f(t)$ whenever $s \le t$), equipped with the subspace topology from the [continuum cube](../continuum-cube/index.md) $I^I$. Thus a basic open neighbourhood of $f$ in $H$ restricts the values of $f$ at finitely many points of $I$ to prescribed open subintervals of $I$.

## Description

Helly space is [compact](compact.md), [Hausdorff](t2.md), [first countable](first-countable.md), [separable](separable.md) and of [cardinality continuum](cardinality-c.md). Because the value a nondecreasing function takes at a jump discontinuity can be chosen independently, assigning an intermediate value at a single moving jump produces a [discrete subspace of cardinality continuum](results/discrete-jumps.md); consequently Helly space is [not completely normal](completely-normal.md). Straight line segments in $I^I$ show that it is [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md).
