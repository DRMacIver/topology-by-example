---
name: Dense interval with ℵ₁ added points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DenseIntervalTips.Space
  module: TopologyByExample.Spaces.DenseIntervalTips
forms:
  subject: the dense interval with ℵ₁ added points
---
## Definition

Let $I=[0,1]$ with the usual topology and let $R$ be a set of
cardinality $\aleph_1$ disjoint from $I$. Put $X=I\cup R$.
Declare $U\subseteq X$ open when $U\cap I$ is open in $I$ and,
if $U$ meets $R$, the set $U\cap I$ is also dense in $I$.
The intersection of two dense open sets is dense and open, so
these sets form a topology.

## Description

The interval is open and dense in $X$, whereas $R$ is
[closed and discrete](countable-extent.md). The requirement on
open sets through the added points relates two properties of $X$
to category on the interval.

- $X$ has a [small diagonal](small-diagonal.md) exactly when
  [no Luzin set exists](../../axioms/exists-luzin-set.md).
- $X$ is [strongly star-compact](strongly-star-compact.md) exactly when
  the [covering number of the meagre ideal](../../axioms/meagre-covering-aleph-one.md)
  exceeds $\aleph_1$.
