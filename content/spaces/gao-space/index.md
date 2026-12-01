---
name: Gao's space of binary functions
aliases: ["David Gao's ultraconnected non-contractible space"]
cross_ids:
  pi-base: S000100
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Gao.Space
  module: TopologyByExample.Spaces.Gao
forms:
  subject: Gao's space of binary functions
references:
  - {source: gao-2024, locator: 'Construction and Remark 2'}
  - {source: pi-base, locator: S000100}
---
## Definition

A word of length $n\in\mathbb Z$ is a function from $\{i\in\mathbb Z:i\le n\}$
to $\{0,1\}$ that is zero at all sufficiently small indices. Its support is
the finite set of indices at which its value is one. Take all such words
subject to the following bounds. A word of empty support has length at most
zero. For nonempty support the least occupied index $j$ must be negative,
and the length must be at most $-j$.

Write $x\preceq y$ when $x$ is the restriction of $y$ to the domain of $x$.
Let $T_y=\{x:x\preceq y\}$ and let $K_n$ consist of the words of length at
most $n$. The sets $T_y$ and $K_n$ form a closed subbasis. Thus the
complements of finite unions of them form an open base.

## Description

The space is [ultraconnected](ultraconnected.md), since two words always
share a zero truncation. It is also [hyperconnected](hyperconnected.md) because
every nonempty open set contains all sufficiently long words.
The [compact subsets](results/compact-subsets.md) are precisely those whose
lengths are bounded below. Although the full space is path connected by
[ultraconnectedness](../../theorems/ultraconnected-implies-path-connected.md),
it is [not locally path connected](locally-path-connected.md). The same
restriction on paths gives an obstruction to a
[contraction of the space](results/noncontractibility.md).
