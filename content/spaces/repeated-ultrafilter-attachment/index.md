---
name: Repeated ultrafilter attachment
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.WeakHausdorffCopies.Space
  module: TopologyByExample.Spaces.WeakHausdorffCopies
forms:
  subject: the repeated ultrafilter attachment
---
## Definition

Let $\mathbb N^*$ be the [space of free ultrafilters](../stone-cech-remainder/index.md)
on $\mathbb N$ and write $B^*=\{u\in\mathbb N^*:B\in u\}$.
Fix a continuous open surjection $\pi:F\to\mathbb N^*$ from a compact
totally disconnected Hausdorff space such that $\pi$ has no continuous
section over any nonempty clopen subset of $\mathbb N^*$. Such a map
[exists](../../theorems/open-surjection-without-local-sections.md)
because each nonempty clopen subset of $\mathbb N^*$ contains
[disjoint open sets without a clopen separator](../stone-cech-remainder/results/no-clopen-separator.md).

Attach countably many copies of $F$ to the same set of isolated natural
numbers. More precisely, put
$$
X=\mathbb N\sqcup(\mathbb N\times F).
$$
Declare $B\sqcup W$ open if $W$ is open in the topological sum of
the copies of $F$ and $\pi(x)\in B^*$ for every $(i,x)\in W$.
This defines a topology since each $\pi(x)$ is a filter. The second
summand is closed and has its original topology, since any open $W$
there extends to $\mathbb N\sqcup W$.

## Description

The isolated natural numbers are [dense](separable.md), yet every
continuous map from a compact Hausdorff space
[hits only finitely many of them](results/finite-naturals.md).
Consequently $X$ is [weak Hausdorff](weak-hausdorff.md).
Tests by [compact Hausdorff subspaces](k3-space.md) and even by all
[continuous maps from compact Hausdorff spaces](k2-space.md)
miss the failure of $\mathbb N$ to be closed.

The space has a [base of compact open sets](compact-open-basis.md).
At each attached point the closure of every neighbourhood meets
all the other copies, and
[no such closure is compact](locally-relatively-compact.md).
Folding the copies onto one of them gives a
[nonclosed retract](closed-retracts.md).
