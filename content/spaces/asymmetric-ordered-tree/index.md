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

Take finite words, including the empty word, over a left alphabet
$L$ of type $\omega_1$ and a disjoint right alphabet $R$ of type
$\omega$. Compare words lexicographically with their terminal
symbol placed in the order
$$
L+\{\mathrm{end}\}+R^{\mathrm{op}}.
$$
Give this linear order its order topology. Equivalently, by the
[two-tail order theorem](../../theorems/filter-tree-two-tail-order.md),
a basic neighbourhood at a word $s$ consists of $s$ and the entire
cones of extensions of $sa$ for a tail of left letters $a$ and a
tail of right letters. The two thresholds may be chosen independently.

## Description

The right children of a word provide
[countable $\pi$-character](countable-pi-character.md), while the
left children prevent [any point from being a $G_\delta$](results/no-gdelta-points.md).
In particular a countable intersection of open subsets of the square
cannot equal the diagonal, since each section would make a singleton
a $G_\delta$. The tree is
[homogeneous on ordered pairs](strongly-2-homogeneous.md).

The tree admits a [Rothberger strategy](strategically-rothberger.md)
but [no 2-Markov Menger strategy](2-markov-menger.md).
For compact targets, [countable subcovers](k-lindelof.md)
exist but [finite selections from sequences](k-menger.md) can fail.
