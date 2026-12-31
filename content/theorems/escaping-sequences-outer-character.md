---
name: 'An uncountable family of escaping sequences bounds the outer bases of compact sets from below'
kind: general
concerns:
  properties: [pointwise-countable-type, first-countable]
status: lean
lean: TopologyByExample.BranchHedgehog.outer_bound
---
## Statement

Let $(a_i)_{i\in I}$ be an uncountable family of sequences in
$X$, and let $x\in X$. Suppose the following conditions hold.

* For every $i$ and every $y\in X$ there is a neighbourhood
  of $y$ eventually missed by $a_i$.
* Every neighbourhood of $x$ contains a tail of $a_i$ for all
  but finitely many $i$.

If a compact set $K$ contains $x$, every outer base for $K$
has size at least $|I|$. Here an outer base for $K$ is a family of
open sets containing $K$ such that every open set containing $K$
contains a member of the family.

## Proof

Let $\mathcal B$ be an outer base for $K$. For each $B\in\mathcal B$,
only finitely many sequences fail to have a tail inside $B$.
We show that these finite exceptional sets cover $I$.

Fix $i$. Cover $K$ by open sets eventually missed by $a_i$
and take a finite subcover. The union of this subcover is an
open neighbourhood of $K$ eventually missed by $a_i$. Some
$B\in\mathcal B$ is contained in that union, so $i$ belongs
to the exceptional set for $B$.

Consequently $|I|\leq|\mathcal B|\cdot\aleph_0$. Since $I$
is uncountable this implies $|I|\leq|\mathcal B|$.
$\blacksquare$

In particular no compact set containing $x$ has a countable outer
base, so $X$ is not of
[pointwise countable type](../properties/pointwise-countable-type.md).
