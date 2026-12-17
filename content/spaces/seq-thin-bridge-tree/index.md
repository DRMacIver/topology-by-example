---
name: 'Sequentially discrete thin bridge tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqThinFamily.ThinMeagre.Space
  module: TopologyByExample.Spaces.SeqThinFamily
forms:
  subject: 'the sequentially discrete thin bridge tree'
---
## Definition

Let $E$ be the norm-preserving sequence-split modification of [Erdős space](../erdos-space/index.md), obtained by adjoining a norm-preserving pair of points $p, q$ that cannot be separated by any clopen set and iteratively splitting all nontrivial convergent sequences while preserving the regular, Lindelöf, separable, totally disconnected, sequentially discrete topology. Let $U = \mathbb{N} \cup \{\infty\}$ be the one-point free-ultrafilter space determined by a fixed free ultrafilter $\mathcal{U}$ on $\mathbb{N}$, and let the bridge $M$ be the subspace of $E \times U$ consisting of $(E \times \mathbb{N}) \cup \{(p, \infty)\}$, with bottom port $(q, 0)$ and upper ports $\{(p, n) : n \in \mathbb{N}\}$ together with $(p, \infty)$.

Starting from a single base vertex and a countably infinite set of global apex vertices indexed by $\mathbb{N}$, inductively attach a copy of $M$ to every existing vertex by identifying the bottom port with the parent and the upper ports with the corresponding global apexes, equipped with the final topology. Choose a countable dense subset of $M$ and take the subspace $Y$ formed by the union of those copies of $M$ whose attachment parents lie in the countable family generated from the base vertex and the global apexes by iterating steps into this countable dense set.

## Description

The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [normal](normal.md), [paracompact](paracompact.md), [Lindelöf](lindelof.md), [separable](separable.md), [sequentially discrete](sequentially-discrete.md), [biconnected](biconnected.md), has a [countable dispersion set](has-countable-dispersion-set.md) and no [dispersion point](has-dispersion-point.md), is [not of second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
