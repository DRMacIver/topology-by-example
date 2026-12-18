---
name: Fort space of cardinality $2^{2^{\mathfrak{c}}}$
aliases: ['One-point compactification of discrete $2^{2^{\mathfrak{c}}}$']
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.SmallPropertySetWitnesses.fortSupercontinuum_nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.SmallPropertySetWitnesses.fortSupercontinuum_nontrivial
lean:
  type: TopologyByExample.SmallPropertySetWitnesses.FortSupercontinuum
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: 'the Fort space of cardinality $2^{2^{\mathfrak{c}}}$'
---
## Definition

Let $D = \mathcal{P}(\mathcal{P}(\mathbb{R}))$ carry the discrete topology, so $|D| = 2^{2^{\mathfrak{c}}}$. The **Fort space of cardinality $2^{2^{\mathfrak{c}}}$** is the Alexandroff one-point compactification $X = D \cup \{\infty\}$, in which every subset of $D$ is open and the open neighbourhoods of $\infty$ are the cofinite subsets of $X$ containing $\infty$.

## Description

The space is [compact](compact.md), [Hausdorff](t2.md), and [almost discrete](almost-discrete.md) (with $\infty$ as its unique nonisolated point), while failing to have [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md) because $|D| = 2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$.
