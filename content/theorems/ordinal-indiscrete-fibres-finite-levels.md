---
name: Finite chains of indiscrete fibres
kind: general
concerns:
  properties: [artinian, hereditarily-connected, t0, finite, finitely-many-open-sets, indiscrete,
    has-isolated-point, has-closed-point, injectively-path-connected, locally-injectively-path-connected,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, abelian-homeomorphism-group,
    torsion-homeomorphism-group, countable-homeomorphism-group, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.OrdinalFibres.exists_finite_levels
---
## Statement

Let $m_0,\ldots,m_n$ be a finite list of nonzero cardinals, at least one of
which exceeds one. There exists a [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md) $X$ failing [T₀](../properties/t0.md)
with [finitely many open sets](../properties/finitely-many-open-sets.md)
and cardinality $m_0+\cdots+m_n$, satisfying the following conditions.

* The space is [indiscrete](../properties/indiscrete.md) exactly when $n=0$.
  It has an [isolated point](../properties/has-isolated-point.md) exactly
  when $m_0=1$, and a [closed point](../properties/has-closed-point.md)
  exactly when $m_n=1$.
* Each of [injective path connectedness](../properties/injectively-path-connected.md)
  and [its local form](../properties/locally-injectively-path-connected.md)
  is equivalent to $m_0\geq\mathfrak c$.
* The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  holds exactly when some $m_i=1$. The [point stabilizers are all nontrivial](../properties/nontrivial-point-stabilizers.md)
  exactly when some entry exceeds two or at least two entries exceed one.
* The homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
  exactly when every entry is at most two. Each of
  [torsion](../properties/torsion-homeomorphism-group.md),
  [countability](../properties/countable-homeomorphism-group.md) and
  [finiteness](../properties/finite-homeomorphism-group.md) of this group
  is equivalent to [finiteness of $X$](../properties/finite.md), hence to
  finiteness of all the entries.

## Proof

Use the [construction with prescribed fibre sizes](ordinal-indiscrete-fibres-prescribed-sizes.md)
over the ordinal $n+1$, with its successive fibres of the listed sizes.
This gives the cardinality and the tests for the endpoints, paths,
fixed points, stabilizers and commutativity. A finite list of cardinals
has a common finite bound exactly when every entry is finite. Also, only
finitely many entries can exceed one. Thus all three group conditions
in the last assertion reduce to finiteness of every fibre, which is
[precisely finiteness of the space](ordinal-indiscrete-fibres-sizes.md).
$\blacksquare$
