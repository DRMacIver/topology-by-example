---
name: Asymmetric ordered tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilterTree.Asymmetric.Space
  module: TopologyByExample.Spaces.FilterWords.AsymmetricValues
forms:
  subject: the asymmetric ordered tree
---
## Definition

Let $L$ be a set of *left letters* ordered in type $\omega_1$, and let $R$
be a disjoint set of *right letters* ordered in type $\omega$, written
$0,1,2,\ldots$. Call a set $A\subseteq L\cup R$ *allowed* if there are
thresholds $a\in L$ and $b\in R$ such that $A$ contains all left letters
$x\ge a$ and all right letters $y\ge b$. The allowed sets form a filter.
The space is its
[filter tree](../../theorems/filter-tree-monotonically-normal.md). Its points
are the finite words over $L\cup R$, including the empty word. With $C(s)$ the
set of all words beginning with $s$, the *stars*
$$
\{s\}\cup\bigcup_{x\in A}C(sx),\qquad A\text{ allowed},
$$
form a neighbourhood base at $s$.

Equivalently, order the words lexicographically, where the end of a word
counts as a symbol and the symbols are ordered as
$$
L+\{\mathrm{end}\}+R^{\mathrm{op}}.
$$
The topology is the
[order topology of this linear order](../../theorems/filter-tree-two-tail-order.md).

## Description

The right children of a word provide
[countable $\pi$-character](countable-pi-character.md), while the
left children prevent [any point from being a $G_\delta$](results/no-gdelta-points.md).
In particular a countable intersection of open subsets of the square
cannot equal the diagonal, since each section would make a singleton
a $G_\delta$. The tree is
[homogeneous on ordered pairs](strongly-2-homogeneous.md).

The tree is [strategically Rothberger](strategically-rothberger.md)
but [not 2-Markov Menger](2-markov-menger.md).
It is [$k$-Lindelöf](k-lindelof.md) but [not $k$-Menger](k-menger.md).
