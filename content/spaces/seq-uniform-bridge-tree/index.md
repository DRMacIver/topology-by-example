---
name: 'Sequentially discrete uniform bridge tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqUniformBridgeTree.Tree
  module: TopologyByExample.Spaces.SeqUniformBridgeTree
forms:
  subject: 'the sequentially discrete uniform bridge tree'
---
## Definition

Let $Z$ be the [norm-preserving sequence-split modification of Erdős space](../split-iter-erdos-norm-extension-rat/index.md), which is a regular, Lindelöf, separable, paracompact, sequentially discrete space containing two distinct points $p, q$ that belong to the exact same clopen sets. Let $I = \omega_1 \times \mathbb{N}$ equipped with a fixed uniform ultrafilter $\mathcal{U}$ on $I$ containing every tail $\omega_1 \times [n, \infty)$.

Start with a set of global apex vertices $\{a_i : i \in I\}$. Inductively attach to every existing vertex $w$ and every $i \in I$ a copy of $Z$ with its point $q$ identified with $a_i$ and its remaining points forming fresh children of $w$. Declare a subset $U$ of the resulting tree $T$ to be open if its trace on every attached copy of $Z$ is open and for every $w \in U$ the set of indices $i \in I$ for which the point $p$ of the $i$-th copy at $w$ lies in $U$ belongs to $\mathcal{U}$.

## Description

The space is [Hausdorff](t2.md), [paracompact](paracompact.md), [not Lindelöf](lindelof.md), [biconnected](biconnected.md), has [no countable dispersion set](has-countable-dispersion-set.md), is [sequentially discrete](sequentially-discrete.md), [not of second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
