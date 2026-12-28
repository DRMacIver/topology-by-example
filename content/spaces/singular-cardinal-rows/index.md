---
name: Rows of singular cardinality
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SingularRows.Space
  module: TopologyByExample.Spaces.SingularRows
forms:
  subject: the space of rows of singular cardinality
---
## Definition

Put $T_0=\mathbb R$, $T_{n+1}=\mathcal P(T_n)$ and take the
disjoint union $T=\bigsqcup_{n\in\mathbb N}T_n$. Each $T_n$ has
cardinality at least $\mathfrak c$ but strictly smaller than $|T|$,
by Cantor's theorem. Thus $|T|$ has countable cofinality.

On $X=\mathbb N\times T$ declare the empty set open. A nonempty set
is open if it contains
$$
\{i\in\mathbb N:i\ge m\}\times(T\setminus E)
$$
for some $m\in\mathbb N$ and $E\subseteq T$ of cardinality at most
$\mathfrak c$. This condition is preserved by passing to supersets.
For finite intersections take the largest row bound and the union
of the exceptional sets.

## Description

The space is [hyperconnected](hyperconnected.md) and
[σ-closed-discrete](sigma-closed-discrete.md). Its
[density exceeds $\mathfrak c$](density-at-most-c.md), yet it is
[strongly star-Lindelöf](strongly-star-lindelof.md).
Here [every countable set is closed](countable-sets-closed.md)
and there is a [closed discrete set of size $\mathfrak c$](closed-discrete-continuum.md).
The cardinality bound in the
[theorem excluding such sets](../../theorems/strongly-star-lindelof-countable-sets-closed-small-extent.md)
therefore cannot simply be dropped.
