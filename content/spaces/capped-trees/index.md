---
name: Capped trees
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CappedTrees.Space
  module: TopologyByExample.Spaces.CappedTreeSequences
forms:
  subject: the space of capped trees
---
## Definition

Form well-founded trees with the following constructors. There is a
distinguished leaf $o$ and, for every subset $i$ of $\mathbb R$, a
leaf $t_i$ and a symbol $v_i$. Only $o$ and the $t_i$ will be called
leaves. For a sequence $s$ of trees and a
sequence $a$ of natural numbers, form a tree $[s,a]$, called a *cap*.
Its children are the $s_j$ in the given order.

Associate to each tree $x$ a decreasing sequence of sets $U(x,n)$.
At a leaf take the singleton. Put $U(v_i,n)=\{v_i,o,t_i\}$ and
$$
U([s,a],n)=\{[s,a],o\}\cup\bigcup_{j\ge n}U(s_j,a_j).
$$
The union takes the specified set $U(s_j,a_j)$ for each child in a tail.

Retain a tree $x$ precisely when, for every other tree $y$ that is
not a leaf, some $U(x,n)$ misses $y$. Write $X$ for the set of retained
trees. All leaves and all $v_i$ belong to $X$. At $x\in X$ take
$U(x,n)\cap X$ as a neighbourhood base. Indeed, by induction on $x$,
if $y\in U(x,n)$ then some $U(y,m)$ lies in $U(x,n)$. At a cap use
the induction hypothesis on a child whose chosen set contains $y$,
unless $y$ is the cap itself or $o$. In those cases the given set
or the singleton suffices.

## Description

The space has [countable neighbourhoods](locally-countable.md) but
[every dense set has cardinality greater than the continuum](density-at-most-c.md).
Each [injective sequence converges](results/injective-sequences.md).
For such a sequence $s$ one can choose $a$ so that every nonleaf
occurs in only finitely many of the sets $U(s_j,a_j)$. This ensures
that $[s,a]$ is retained.
