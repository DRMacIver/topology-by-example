---
name: Two sheets joined at one point of each rational column
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RationalSequenceBridges.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.RationalSequenceBridges.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RationalSequenceBridges.nontrivial}
lean:
  type: TopologyByExample.RationalSequenceBridges.Space
  module: TopologyByExample.Spaces.RationalSequenceBridges
forms:
  subject: the two sheets joined at one point of each rational column
---
## Definition

Let $R$ be the real line with the
[rational sequence topology](../rational-sequence-topology/index.md).
The rationals are isolated. A basic neighbourhood of an irrational
$x$ consists of $x$ together with a tail of the sequence
$2^{-k}\lfloor 2^kx\rfloor$. Write $D$ for the irrationals in $R$.

The first sheet is the subspace
$$
L=(R\times\mathbb R\times\{0\})
  \cup (D\times\{0\}\times\mathbb R)
  \quad\subseteq\quad R\times\mathbb R^2.
$$
Thus each column $\{x\}\times\mathbb R\times\{0\}$ with $x$
irrational meets an extra transverse line.

The second sheet is the ordinary plane $P=\mathbb R^2$. Fix an
enumeration $(q_n)_{n\in\mathbb N}$ of the rationals without
repetitions. Identify $(q_n,n,0)$ in $L$ with $(q_n,n)$ in $P$
for every $n$. A set in the resulting space is open if and only
if its preimages in $L$ and $P$ are open.

## Description

The intersections of the two sheets link all rational columns,
giving [connectedness](connected.md), while the transverse lines
[prevent separability](separable.md). Spacing the intersections
at successive integer heights keeps the space
[locally compact](locally-compact.md) and allows a
[continuous injection into four-dimensional Euclidean space](submetrizable.md).
