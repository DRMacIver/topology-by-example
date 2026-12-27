---
name: Dense neighbourhoods preclude subparacompactness
kind: general
concerns:
  properties: [baire, countable-sets-closed, subparacompact]
status: lean
lean: TopologyByExample.CountableDeletion.not_subparacompact_of_cofinite
---
## Statement

Let $X$ be a nonempty [Baire space](../properties/baire.md) in which
[countable sets are closed](../properties/countable-sets-closed.md).
Suppose a countable set $D\subseteq X$ has the property that every open
set containing cofinitely many points of $D$ is dense in $X$. Then $X$
is not [subparacompact](../properties/subparacompact.md).

## Proof

Use the open cover $\{X\setminus(D\setminus\{x\}):x\in X\}$. For each
open cover $\mathcal V$ refining it, let $G(\mathcal V)$ be the set
of points lying in at least two distinct members of $\mathcal V$.

*Double coverage is dense.* The set $G(\mathcal V)$ is open. In any
nonempty open test set $W$ pick a point and take a member $V$ of
$\mathcal V$ containing it. Since $V$ meets $D$ in at most one point,
the union of all other members of $\mathcal V$ contains cofinitely many
points of $D$. It is therefore dense and meets $V\cap W$, giving a point
of $G(\mathcal V)$ in $W$.

*No sequence of refinements suffices.* For every sequence of such
refinements $\mathcal V_n$, the Baire property gives a point of
$\bigcap_n G(\mathcal V_n)$. This point never belongs to exactly one
member of a refinement, contradicting subparacompactness. $\blacksquare$
