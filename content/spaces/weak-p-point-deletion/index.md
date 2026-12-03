---
name: The Stone–Čech remainder with a weak non-P-point removed
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.WeakPPointDeletion
  module: TopologyByExample.Spaces.WeakPPointDeletion
references:
- source: nyikos-2007
  locator: p. 2 of the author’s manuscript, example following Problem 2
forms:
  subject: the punctured remainder
---
## Definition

A point $p$ of a topological space is a *weak P-point* if it lies outside the
closure of every countable set not containing $p$. It is a *P-point* if every
countable intersection of neighbourhoods of $p$ is again a neighbourhood of
$p$.

Choose a [weak P-point that is not a P-point](../../theorems/weak-p-not-p-existence.md)
in the [Stone–Čech remainder](../stone-cech-remainder/index.md) $\mathbb{N}^*$.
The **Stone–Čech remainder with a weak non-P-point removed** is the subspace
$$X = \mathbb{N}^* \setminus \{p\}$$
with the subspace topology inherited from $\mathbb{N}^*$.

## Description

The space $X$ is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md),
[weakly locally compact](weakly-locally-compact.md) and
[ω-bounded](omega-bounded.md), yet [not compact](compact.md) and
[not strongly ω-bounded](results/not-strongly-omega-bounded.md): every
countable subset has compact closure, whereas some σ-compact subset does not.

It is [sequentially discrete](sequentially-discrete.md) and therefore
[not sequentially compact](sequentially-compact.md). It contains an
[open (hence clopen) copy of $\mathbb{N}^*$](results/remainder-copy.md), so it
has [cardinality $2^{\mathfrak{c}}$](results/cardinality.md), is
[not completely normal](completely-normal.md),
[not extremally disconnected](extremally-disconnected.md),
[not scattered](scattered.md), and does not satisfy the
[countable chain condition](countable-chain-condition.md). Whether it is
[normal](normal.md) in ZFC is an open question, though
[normality fails](../../theorems/ch-puncture-nonnormality.md) under
[the continuum hypothesis](../../axioms/ch.md).
