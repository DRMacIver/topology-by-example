---
name: Ordinal fibres of constant size with finitely many exceptions
kind: general
concerns:
  properties: [artinian, hereditarily-connected, t0, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, abelian-homeomorphism-group, torsion-homeomorphism-group,
    countable-homeomorphism-group, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.OrdinalFibres.exists_constant_off_finite
---
## Statement

Let $\alpha$ be an infinite ordinal and $S\subseteq\alpha$ finite. Choose
a nonzero cardinal $d$ and a nonzero cardinal $r_\xi$ for each $\xi\in S$.
Assume that at least one of these cardinals is greater than one.

There is a [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md) $X$ failing [T₀](../properties/t0.md)
with [prescribed fibre sizes](ordinal-indiscrete-fibres-prescribed-sizes.md)
$r_\xi$ on $S$ and $d$ elsewhere. For any cardinal $\kappa$,
$$
|X|\leq\kappa \quad\Longleftrightarrow\quad
|\alpha|\leq\kappa,\quad d\leq\kappa,\quad
r_\xi\leq\kappa\ \text{for all }\xi\in S.
$$

* Its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
  exactly when $d$ and all the $r_\xi$ are finite, and
  [abelian](../properties/abelian-homeomorphism-group.md) exactly when all
  these cardinals are at most two.
* The group is [finite](../properties/finite-homeomorphism-group.md) or,
  equivalently, [countable](../properties/countable-homeomorphism-group.md)
  exactly when $d=1$ and every $r_\xi$ is finite.
* The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  holds exactly when $d=1$ or some $r_\xi=1$.
* All [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md)
  exactly when $d>1$, some $r_\xi>2$, or two distinct indices in $S$
  have prescribed sizes greater than one.

## Proof

Apply the [construction with prescribed sizes](ordinal-indiscrete-fibres-prescribed-sizes.md).
Since $\alpha$ is infinite, $X$ is infinite and the cardinality test applies
even for finite $\kappa$, when both sides are false.

Only finitely many different fibre sizes occur. Hence these sizes have a
common finite bound exactly when each is finite. The value $d$ occurs
infinitely often. Thus if $d>1$ there are infinitely many nonsingleton
fibres, and if $d=1$ all the nonsingleton fibres occur in $S$. Substituting
these observations in the criteria for the homeomorphisms of the
constructed space gives all four assertions. $\blacksquare$
