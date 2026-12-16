---
name: Two copies of a Luzin set with disjoint dense sets of parameters
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedLuzin.Point
  module: TopologyByExample.Spaces.Polish.Bundle11
forms:
  subject: the paired Luzin space
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $L$ be the
[generic Luzin set](../generic-luzin-set/index.md), and choose disjoint
countable dense subsets $D_0,D_1$ of the real line. For example, take
the rationals and a countable dense subset of the irrationals.

For $i=0,1$ take separate copies of $L$ and $D_i$. Write $y_i$ for the
point labelled by $y\in L$ and $a_i(x)$ for the point labelled by
$x\in D_i$. These are distinct even if $x=y$. The $y_i$ are isolated.
A basic neighbourhood of $a_i(x)$ consists of this point together with
all $y_i$ for $y$ in some open real interval about $x$.

## Description

The space is [Rothberger](rothberger.md), since any open set covering
the countably many points $a_i(x)$ [misses at most countably many
points](results/concentration.md). The pairs $\{y_0,y_1\}$ obstruct
the [$\omega$-Lindelöf property](omega-lindelof.md).
