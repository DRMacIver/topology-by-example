---
name: Lexicographically ordered Hilbert cube
aliases: [lexicographic unit-interval countable power]
cross_ids:
  pi-base: S000212
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicHilbertCube
  module: TopologyByExample.Spaces.LexicographicHilbertCube
forms:
  subject: the lexicographically ordered Hilbert cube
references:
  - {source: pi-base, locator: S000212}
---
## Definition

The underlying set is $[0,1]^{\mathbb N}$. Distinct sequences are ordered by their first differing coordinate: $a<b$ if $a_n<b_n$ at the least index $n$ for which $a_n\ne b_n$. The space carries the order topology of this lexicographic order.

## Description

This space is [compact](complete-linearly-orderable.md), [first countable](first-countable.md), [connected](connected.md) and [locally connected](locally-connected.md). Nevertheless, [every path is constant](totally-path-disconnected.md). It has [continuum cardinality](cardinality-c.md) and [fails the countable chain condition](countable-chain-condition.md).
