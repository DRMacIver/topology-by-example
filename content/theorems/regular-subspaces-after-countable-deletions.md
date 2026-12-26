---
name: Regular subspaces after countable deletions
kind: general
concerns:
  properties:
  - hereditarily-lindelof
  - countable-tightness
  - regular
  - countable
status: lean
lean: TopologyByExample.CountableDeletion.countable_of_regular
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
with [countable tightness](../properties/countable-tightness.md).
Refine its topology by allowing countably many points to be deleted
from open sets. Every [regular](../properties/regular.md) subspace of
the refinement is countable.

## Proof

Let $S$ be a regular subspace of the refinement, and write $L$ for the
same subset in the original topology. Let $A$ consist of the points of
$L$ having a neighbourhood that meets $L$ in only countably many points.
A countable collection of these neighbourhoods covers $A$ by hereditary
Lindelöfness, so $A$ is countable.

Suppose $x\in L\setminus A$. Every neighbourhood of $x$ meets
$L\setminus(A\cup\{x\})$. By countable tightness, there is a countable
subset $D$ of this set with $x\in\overline D$. But $D$ is closed in $S$.
Separate $x$ and $D$ by disjoint relatively open sets $P$ and $Q$ in $S$.

There is an original open neighbourhood $U$ of $x$ such that
$(L\cap U)\setminus P$ is countable. Choose $d\in D\cap U$ and take
an original open neighbourhood $V$ of $d$ with $(L\cap V)\setminus Q$
countable. Since $d\notin A$, the set $L\cap U\cap V$ is uncountable.
It must therefore meet $P\cap Q$, a contradiction. Thus $L=A$.
$\blacksquare$
