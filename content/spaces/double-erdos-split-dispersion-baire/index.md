---
name: 'Double norm-shell dispersion extension of the sequence-split complete Erdős space'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqDispersionFamily.DoubleBaire
  module: TopologyByExample.Spaces.SeqDispersionFamily
forms:
  subject: 'the double norm-shell dispersion extension of the sequence-split complete Erdős space'
---
## Definition

Let $X$ be the [norm-shell dispersion extension of the sequence-split complete Erdős space](../erdos-split-dispersion-baire/index.md) with dispersion point $\infty$, and fix a point $p_0 \in X \setminus \{\infty\}$. The space $Y$ is the wedge sum of two copies of $X$ formed by identifying the two copies of $p_0$.

## Description

The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [connected](connected.md), [not biconnected](biconnected.md), [sequentially discrete](sequentially-discrete.md), [not locally connected](locally-connected.md), [of second category](second-category.md), and [not $\sigma$-compact](sigma-compact.md); it [has a countable dispersion set](has-countable-dispersion-set.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
