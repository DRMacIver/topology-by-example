---
name: A large set with a closed discrete tail
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeDiscreteTail.Point
  module: TopologyByExample.Spaces.LargeDiscreteTail
forms:
  subject: the space with a large closed discrete tail
---
## Definition

Let $D=\mathcal P(\mathbb R)$. For each at most countable subset $C$ of
$D$ and each $r\in D$, adjoin a distinct point $p_{C,r}$ to $D$.
Declare a subset $U$ of the resulting space $X$ open if it is empty or
$|D\setminus U|\leq\mathfrak c$.

Every superset of a nonempty open set is open. Intersecting two
nonempty open sets omits at most the union of their two exceptional
sets in $D$, still of size at most $\mathfrak c$. Since $D$ has size
$2^{\mathfrak c}$, this intersection is nonempty.

## Description

The added points form a closed discrete subspace. Its complement $D$
is open, as is $D\cup\{p_{C,r}\}$ for each added point. These points
allow a cover witnessing the [failure of strong star-Lindelöfness](strongly-star-lindelof.md)
even though the space is [hyperconnected](hyperconnected.md) and
[completely Baire](completely-baire.md).
