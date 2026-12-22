---
name: Prescribing the sizes of the fibres over an ordinal
kind: general
concerns:
  properties: [artinian, hereditarily-connected, t0, indiscrete, finite, locally-finite, locally-countable,
    finitely-many-open-sets, second-countable, weight-at-most-c, compact, lindelof, has-isolated-point,
    has-closed-point, has-generic-point, has-focal-point, injectively-path-connected,
    locally-injectively-path-connected, homeomorphism-fixed-point-property, nontrivial-point-stabilizers,
    abelian-homeomorphism-group, torsion-homeomorphism-group, countable-homeomorphism-group,
    finite-homeomorphism-group]
status: lean
lean: TopologyByExample.OrdinalFibres.exists_with_sizes
---
## Statement

Let $(m_\xi)_{\xi<\alpha}$ be a sequence of nonzero cardinals indexed by an
ordinal $\alpha$, with $m_\xi>1$ for at least one $\xi$. There exists a
[hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md) $X$ failing
[T₀](../properties/t0.md), of cardinality $\sum_{\xi<\alpha}m_\xi$,
with all the following properties.

* **Size and covers.** The space is [indiscrete](../properties/indiscrete.md)
  exactly for $\alpha=1$. It has [finitely many open sets](../properties/finitely-many-open-sets.md),
  is [second countable](../properties/second-countable.md) or has
  [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
  exactly when $|\alpha|$ is finite, countable or at most $\mathfrak c$,
  respectively. It is [compact](../properties/compact.md) exactly when
  $\operatorname{cf}(\alpha)$ is finite and [Lindelöf](../properties/lindelof.md)
  exactly when $\operatorname{cf}(\alpha)$ is countable.
* **Local size.** The space is [locally finite](../properties/locally-finite.md)
  exactly when $\alpha\leq\omega$ and each $m_\xi$ is finite. It is
  [locally countable](../properties/locally-countable.md) exactly when
  $\alpha\leq\omega_1$ and each $m_\xi$ is countable.
* **Endpoints and paths.** The space has a [generic point](../properties/has-generic-point.md),
  and has an [isolated point](../properties/has-isolated-point.md) exactly
  when $m_0=1$. It has a [focal point](../properties/has-focal-point.md)
  exactly when there is a last index, and a [closed point](../properties/has-closed-point.md)
  exactly when there is a last index with value one. Each of
  [injective path connectedness](../properties/injectively-path-connected.md)
  and [its local form](../properties/locally-injectively-path-connected.md)
  is equivalent to $m_0\geq\mathfrak c$.
* **Homeomorphisms.** The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  holds exactly when some $m_\xi=1$. All [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md)
  exactly when one value exceeds two or two distinct indices have values
  exceeding one. The group is [abelian](../properties/abelian-homeomorphism-group.md)
  exactly when the values are bounded by two and [torsion](../properties/torsion-homeomorphism-group.md)
  exactly when they have a common finite bound. It is
  [countable](../properties/countable-homeomorphism-group.md) or, equivalently,
  [finite](../properties/finite-homeomorphism-group.md) exactly when all
  values are finite and only finitely many exceed one.

## Proof

For each $\xi<\alpha$ take a set of size $m_\xi$. Form the
[ordinal with these indiscrete fibres](ordinal-indiscrete-fibres.md).
A nonsingleton fibre witnesses failure of T₀, and the topology is
indiscrete exactly when there is only one fibre. The assertions about
[cardinality and local size](ordinal-indiscrete-fibres-sizes.md),
[bases](ordinal-indiscrete-fibres-bases.md), [endpoints](ordinal-indiscrete-fibres-endpoints.md)
and [injective paths](ordinal-indiscrete-fibres-injective-paths.md)
follow from the respective criteria for this space.

On this same space the criteria for
[fixed points](ordinal-indiscrete-fibres-fixed-points.md),
[stabilizers](ordinal-indiscrete-fibres-stabilizers.md),
[commutativity](ordinal-indiscrete-fibres-abelian.md),
[torsion](ordinal-indiscrete-fibres-torsion.md) and
[finiteness of the group](ordinal-indiscrete-fibres-finite-group.md)
give the last assertions. $\blacksquare$
