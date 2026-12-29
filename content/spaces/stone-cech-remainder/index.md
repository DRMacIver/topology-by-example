---
name: The Stone–Čech remainder of the natural numbers
aliases:
- ℕ*
- N*
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.StoneCechRemainder
  module: TopologyByExample.Spaces.StoneCechRemainder
references:
- source: gillman-jerison
  locator: Problems 6R.1 and 6S, pp. 98–99
forms:
  subject: the Stone–Čech remainder of the natural numbers
---
## Definition

Let $\beta\mathbb{N}$ be the [space of ultrafilters on the natural numbers](../stone-cech-naturals/index.md), with basic clopen sets $\widehat{A} = \{u \in \beta\mathbb{N} : A \in u\}$ for $A \subseteq \mathbb{N}$ and principal ultrafilters $\hat{n} = \{A \subseteq \mathbb{N} : n \in A\}$. Its **remainder** $\mathbb{N}^*$ is the subspace of nonprincipal (or *free*) ultrafilters on $\mathbb{N}$, obtained by deleting $\{\hat{n} : n \in \mathbb{N}\}$ from $\beta\mathbb{N}$. For $A \subseteq \mathbb{N}$, write $A^* = \widehat{A} \cap \mathbb{N}^* = \{u \in \mathbb{N}^* : A \in u\}$; the sets $A^*$ are clopen and form a base for the subspace topology on $\mathbb{N}^*$.

## Description

The remainder is [compact](compact.md), [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md). Its [clopen subsets](results/clopen-subsets.md) are exactly the sets $A^*$, and their [inclusion relation](results/clopen-inclusion.md) records inclusion of subsets of $\mathbb{N}$ modulo finite sets.

It is [not extremally disconnected](extremally-disconnected.md), [not completely normal](completely-normal.md) and [not sequentially compact](sequentially-compact.md), and it fails the [countable chain condition](countable-chain-condition.md). It contains a [closed copy of $\beta\mathbb{N}$](results/compactification-copy.md) and has [cardinality $2^{\mathfrak{c}}$](results/cardinality.md). Some [subspace of it](../../theorems/remainder-clopen-separation.md) is not [strongly zero-dimensional](../../properties/strongly-zero-dimensional.md).
