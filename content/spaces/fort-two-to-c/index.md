---
name: Fort space of cardinality $2^{\mathfrak{c}}$
aliases: ['One-point compactification of discrete $2^{\mathfrak{c}}$']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FortTwoToC.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.FortTwoToC.nontrivial
lean:
  type: TopologyByExample.FortTwoToC.Space
  module: TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
forms:
  subject: the Fort space of cardinality $2^{\mathfrak{c}}$
---
## Definition

Let $D = \mathcal{P}(\mathbb{R})$ carry the discrete topology, so $|D| = 2^{\mathfrak{c}}$. The **Fort space of cardinality $2^{\mathfrak{c}}$** is the Alexandroff one-point compactification $X = D \cup \{\infty\}$, in which every subset of $D$ is open and the open neighbourhoods of $\infty$ are the cofinite subsets of $X$ containing $\infty$.

## Description

The Fort space of cardinality $2^{\mathfrak{c}}$ is [Eberlein compact](eberlein-compact.md), [scattered](scattered.md), and [hereditarily paracompact](hereditarily-paracompact.md), while having [weight exceeding $\mathfrak{c}$](weight-at-most-c.md) because it contains $2^{\mathfrak{c}}$ isolated points. Thus Eberlein compactness and hereditary paracompactness impose no bound on weight or cardinality.
