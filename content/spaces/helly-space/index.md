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

Let $I=[0,1]$. **Helly space** consists of all functions $f:I\to I$ such
that $f(s)\le f(t)$ whenever $s\le t$. Its topology is the subspace
topology from the [continuum cube](../continuum-cube/index.md). A basic
neighbourhood of $f$ restricts its values at finitely many points of $I$
to prescribed relatively open intervals.

## Description

Helly space is [compact](compact.md), [first countable](first-countable.md)
and [separable](separable.md). The value a function takes at a jump is
part of the function. Assigning an intermediate value at a single moving
jump produces a [discrete subspace of cardinality continuum](results/discrete-jumps.md).
Consequently Helly space is [not completely normal](completely-normal.md).
Straight segments give [arcs](arc-connected.md) and
[arc-connected neighbourhoods](locally-arc-connected.md).
