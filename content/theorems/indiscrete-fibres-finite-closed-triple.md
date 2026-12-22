---
name: Retaining a closed pair and enlarging a third fibre
kind: general
concerns: {properties: [artinian, t0, connected, finite, has-closed-point, has-isolated-point, has-cut-point, collectionwise-hausdorff, pseudonormal, van-douwen-d-space, locally-injectively-path-connected, abelian-homeomorphism-group, finite-homeomorphism-group, torsion-homeomorphism-group, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, finitely-many-open-sets, second-countable, weight-at-most-c, locally-countable, locally-finite]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.finite_triple
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
T₀ space with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose every point is [controlled](commuting-marked-indiscrete-fibres.md)
and $X$ has a [closed triple](closed-triple-embedding.md).
Choose whether to retain isolated points and choose an integer $n\ge 2$.

There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ satisfying the following conditions.

* $Y$ has a closed point. It has isolated points exactly when
  requested. It fails [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md),
  [pseudonormality](../properties/pseudonormal.md) and the
  [D-space condition](../properties/van-douwen-d-space.md).
* If $X$ has no cut point, neither does $Y$. If $X$ has a nonclosed
  isolated cut point, retaining isolated points gives $Y$ a cut point.
* The size of $Y$ is $|X|$ and it has infinitely many open sets.
  It is second countable exactly when $X$ is countable and has
  weight at most $\mathfrak c$ exactly when $|X|\le\mathfrak c$.
  Local finiteness and local countability agree with those of $X$.
  Local injective path connectedness fails.
* Every homeomorphism of $Y$ has a fixed point, and all point
  stabilizers are nontrivial. Its homeomorphism group is abelian
  exactly when $n=2$. Finiteness and the torsion property agree
  with those of the group on $X$.

## Proof

Write $b,c,d$ for the closed triple with a common generisation
for $b,c$. Start with $d$ and, if isolated points are to be omitted,
all isolated points. Enlarge this finite set as in the
[construction preserving commutativity](commuting-marked-indiscrete-fibres.md).
The added points are neither isolated nor closed. The set $E$ so
obtained contains at least two points. Every homeomorphism preserving
$E$ fixes it pointwise and fixes a specified point outside it.

Give each point of $E$ an [indiscrete fibre](indiscrete-fibres-prescribed-sizes.md)
of size $n$ and every other point a singleton fibre. A homeomorphism
of $Y$ acts on $X$ preserving $E$, hence preserves every enlarged
fibre individually and fixes the specified singleton. For $n=2$
the actions on each enlarged fibre commute, as do the actions on
the remaining singletons. For larger $n$ one fibre already admits
noncommuting permutations. A transposition on a fibre away from any
given point fixes it. Apply the [finiteness](indiscrete-fibres-finite-group.md)
and [periodicity](indiscrete-fibres-periodicity.md) tests.

The [finite exceptional fibre calculation](sparse-marked-indiscrete-fibres.md)
gives the size and local assertions. The closed points above $b,c$
have no disjoint neighbourhoods. The fibre over $d$ has no closed
point, so $d$ has no closed specialisation with singleton fibre,
[obstructing a closed discrete kernel](indiscrete-fibres-closed-kernels.md).
The [isolated points](indiscrete-fibres-closed-isolated.md) are
precisely those retained, and
[cut points](indiscrete-fibres-cut-point.md) are precisely the
retained cut points. $\blacksquare$
