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

A point $p$ is a **weak P-point** if it lies outside the closure of every countable set that omits it. It is a **P-point** if every countable intersection of its neighbourhoods is again a neighbourhood.

Choose a [weak P-point that is not a P-point](../../theorems/weak-p-not-p-existence.md) in the [Stone–Čech remainder](../stone-cech-remainder/index.md) $\mathbb N^*$. The space considered here is
$$X=\mathbb N^*\setminus\{p\},$$
with the subspace topology.

## Description

The punctured remainder is [locally compact](weakly-locally-compact.md) and [ω-bounded](omega-bounded.md), but [not strongly ω-bounded](results/not-strongly-omega-bounded.md): every countable subset has compact closure, whereas some sigma-compact subset does not.

It is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md), and [sequentially discrete](sequentially-discrete.md). It contains a [clopen copy of the whole remainder](results/remainder-copy.md), and has [cardinality $2^{\mathfrak c}$](results/cardinality.md).
