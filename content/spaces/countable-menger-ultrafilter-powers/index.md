---
name: 'Countably infinite powers of Menger ultrafilters'
family: ultrafilter-powers
requires: [ch]
hypothesis: [infinite, menger]
hypothesis_phrase: '$J$ is countably infinite and $p$ is Menger'
witness:
  p: 'TopologyByExample.Canjar.slow required_pos_ch'
  J: 'ℕ'
witness_proofs:
  menger: 'TopologyByExample.Canjar.slow_menger required_pos_ch'
example: 'the countably infinite power of a Menger ultrafilter'
example_name: 'a countably infinite power of a Menger ultrafilter'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.CanjarStudy
forms:
  subject: 'a countably infinite power of a free Menger ultrafilter'
references:
  - source: medini-milovich-2012-ultrafilters
    locator: 'Theorem 24, p. 11'
    note: 'A countable dense homogeneous countable power under Martin’s axiom for countable partial orders.'
---
## Definition

In the [ultrafilter power](../../families/ultrafilter-powers/index.md)
let $J$ be countably infinite and take a Menger ultrafilter $p$.
For example, use the same ultrafilter as in the
[finite powers](../menger-ultrafilter-powers/index.md) under the
continuum hypothesis, now with $J=\mathbb N$.

## Description

All [finite powers](../../families/ultrafilter-powers/results/powers.md)
of $p$ are Menger. The countably infinite power
[fails Menger selection](../../families/ultrafilter-powers/values/infinite-not-menger.md).
Since $p$ is a [$P$-point](../../families/ultrafilter-powers/results/pseudointersection.md),
the power is [countable dense homogeneous](../../families/ultrafilter-powers/values/cdh.md).
It has [no dense Čech-complete subspace](../../families/ultrafilter-powers/results/complete-subspaces.md).
