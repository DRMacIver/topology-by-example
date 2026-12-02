---
name: A nowhere-separable Suslin line
aliases:
- Suslin line
- Souslin line
construction: base
requires:
- binary-souslin-tree
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.SuslinLine
forms:
  subject: the selected Suslin line
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 6 (Todorčević), pp. 251–252 and 266–272
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md).
Order its nodes lexicographically, placing a terminating symbol between the
two binary letters. Take the Dedekind completion and remove its endpoints;
the resulting complete dense line $L$ is
[nonseparable and satisfies the countable chain condition](../../theorems/binary-souslin-tree-line.md). Choose a maximal pairwise disjoint family $\mathcal U$ of
nonempty separable open subsets of $L$. This family is countable by the countable
chain condition. Its union is separable and cannot be dense in $L$.
Choose $a<b$ with
$$
(a,b)\subseteq L\setminus\overline{\bigcup\mathcal U}.
$$
The space $S=(a,b)$ carries the inherited order topology.

Every nonempty open subinterval of $S$ is nonseparable: a separable one could
be adjoined to $\mathcal U$, contradicting maximality. The inherited order is
dense, has no endpoints, and every nonempty bounded-above subset has a supremum
in $S$.

## Description

The space is [connected](connected.md) and [locally connected](results/locally-connected.md),
but [every path is constant](totally-path-disconnected.md). It is
[first countable](results/first-countable.md), [perfectly normal](perfectly-normal.md),
[weakly locally compact](weakly-locally-compact.md) and
[sigma compact](sigma-compact.md). It is [nonseparable](separable.md),
[noncompact](compact.md) and has [cardinality continuum](cardinality-c.md).
