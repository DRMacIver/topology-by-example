---
name: 'Metacompact punctures of compact Hausdorff spaces'
kind: general
concerns: {properties: [compact, t2, metacompact]}
status: lean
lean: TopologyByExample.WeakProduct.Markers.compact_iff
---
## Statement

Let $Y$ be [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md), $p\in Y$ and $L$ an infinite
set. The following conditions are equivalent.

- There is a point-finite family $(P_\ell)_{\ell\in L}$ of open
  sets with $p\notin\overline{P_\ell}$ such that the complement of
  every neighbourhood of $p$ is covered by finitely many $P_\ell$.
- The character of $p$ is at most $|L|$ and $Y\setminus\{p\}$
  is [metacompact](../properties/metacompact.md).

## Proof

*The puncture and the character bound give the family.* Separate
each point of the puncture from $p$ by disjoint open sets. Refine
the resulting cover of the puncture by a point-finite open cover.
As the puncture is open in $Y$, these sets are open in $Y$ and
their closures miss $p$. For each of at most $|L|$ open basic
neighbourhoods of $p$, finitely many suffice to cover its compact
complement. Retain the chosen sets, at most $|L|$ altogether, and
use empty sets at any spare indices.

*The family bounds the character and makes the puncture metacompact.*
Complements of finite unions of its members form a neighbourhood
base at $p$, of size at most $|L|$. The members cover the puncture,
since for each $y\ne p$ one can take $Y\setminus\{y\}$ as a
neighbourhood of $p$. Given an open cover of the puncture, cover
each compact $\overline{P_\ell}$ by finitely many members and
intersect them with $P_\ell$. The resulting sets form a point-finite
open refinement. $\blacksquare$
