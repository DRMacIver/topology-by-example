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

Let $K = [0, 1]^{\mathbb{N}}$ be the set of sequences in $[0, 1]$ indexed by $\mathbb{N}$. Order $K$ lexicographically by the first differing coordinate: for distinct sequences $a = (a_n)_{n \in \mathbb{N}}$ and $b = (b_n)_{n \in \mathbb{N}}$, set $a < b$ if $a_n < b_n$ at the least index $n \in \mathbb{N}$ where $a_n \ne b_n$. The **lexicographically ordered Hilbert cube** is $K$ equipped with the order topology of this linear order. Its least element is the constant zero sequence $0_K = (0, 0, \dots)$ and its greatest element is the constant one sequence $1_K = (1, 1, \dots)$.

## Description

This space is [completely linearly orderable](complete-linearly-orderable.md) (and therefore compact, since [completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md)), [first countable](first-countable.md), [connected](connected.md), and [locally connected](locally-connected.md). Nevertheless, [every path is constant](totally-path-disconnected.md). It has [cardinality $\mathfrak{c}$](cardinality-c.md) and [fails the countable chain condition](countable-chain-condition.md).
