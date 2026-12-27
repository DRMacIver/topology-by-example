---
name: The delayed row space
family: delayed-row-powers
requires: [ch]
hypothesis: [finite]
hypothesis_phrase: '$J$ is finite, here a singleton'
witness:
  C: 'TopologyByExample.DelayedRows.Construction.ofCH required_pos_ch'
  J: 'Unit'
example: 'the delayed row space'
example_name: 'The delayed row space'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.DelayedRowsSpace
forms:
  subject: 'the delayed row space'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take the subspace $X_C$ of $2^{\omega_1}$ made up of the
[rows of a delayed construction](../../families/delayed-row-powers/index.md),
identified with its one-factor power.

## Description

A [clopen neighbourhood assignment](../../families/delayed-row-powers/results/assignment.md)
has no closed discrete kernel, although the
[countable power](../delayed-rows-countable/index.md) is
[hereditarily Lindelöf](../../families/delayed-row-powers/values/hereditarily-lindelof.md).
Every continuous map into this space from a hereditarily Lindelöf
space of countable $\pi$-character
[uses only countably many columns](../../families/delayed-row-powers/results/columns.md).
