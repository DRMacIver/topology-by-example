---
name: 'Baire sequentially discrete uniform bridge tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqUniformBridgeTree.Rich
  module: TopologyByExample.Spaces.SeqUniformBridgeTree
forms:
  subject: 'the Baire sequentially discrete uniform bridge tree'
---
## Definition

Let $T$ be [the sequentially discrete uniform bridge tree](../seq-uniform-bridge-tree/index.md), and let $R$ be the rim extension of the sequence-split complete [Erdős space](../complete-erdos-space/index.md), which is a regular, Lindelöf, paracompact, totally disconnected, sequentially discrete space containing a countable closed discrete rim $\{r_n : n \in \mathbb{N}\}$ such that $R \setminus \{r_n : n \in \mathbb{N}\}$ is nonmeagre and every nonempty clopen subset of $R$ meets the rim. Form the quotient space $X$ of $T \sqcup R$ obtained by identifying each rim point $r_n$ with the global apex $a_{(\alpha_0, n)}$ of $T$ for a fixed $\alpha_0 \in \omega_1$.

## Description

The space is [Hausdorff](t2.md), [paracompact](paracompact.md), [not Lindelöf](lindelof.md), [biconnected](biconnected.md), has [no countable dispersion set](has-countable-dispersion-set.md), is [sequentially discrete](sequentially-discrete.md), [of second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
