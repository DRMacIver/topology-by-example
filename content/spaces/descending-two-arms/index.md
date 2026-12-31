---
name: Two descending arms with a common top
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DescendingTwoArms.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.DescendingTwoArms.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DescendingTwoArms.nontrivial}
lean:
  type: TopologyByExample.DescendingTwoArms.Space
  module: TopologyByExample.Spaces.DescendingTwoArms
forms:
  subject: the two descending arms with a common top
---
## Definition

In each of two arms $b\in\{0,1\}$, take one copy of the reals at
each level $n\in\mathbb N$, with points denoted $(b,n,r)$. Adjoin
a common point $p$. Make $\{p\}$ open and give $(b,n,r)$ the least
open neighbourhood
$$
C(b,n,r)=\{p,(b,n,r)\}\cup
   \{(b,m,s):m<n,\ s\in\mathbb R\}.
$$
These sets form a base since each of them contains the specified
neighbourhood of every one of its points.

## Description

The space is [σ-discrete](sigma-discrete.md), since each level is discrete.
It is [σ-compact](sigma-compact.md), since each $C(b,n,r)$ is compact and
countably many of them cover the space. The arms
are disjoint closed sets that [cannot be separated](normal.md).
Every nonempty closed set contains an entire level of some arm and is
uncountable. So the only countable closed set is empty, and the space is
[pseudonormal](pseudonormal.md).
