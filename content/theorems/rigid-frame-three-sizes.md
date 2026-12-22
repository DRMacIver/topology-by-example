---
name: Independent choices over a rigid finite quotient
kind: general
concerns:
  properties: [finite, rigid, t0, has-isolated-point, has-closed-point, collectionwise-hausdorff,
    van-douwen-d-space, nontrivial-point-stabilizers, has-cut-point, abelian-homeomorphism-group,
    homeomorphism-fixed-point-property, pseudonormal, locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.Frame.varied
---
## Statement

Suppose $X$ satisfies the
[rigid finite quotient hypotheses](rigid-quotient-marked-fibres.md),
with isolated points $a,u,v$, closed points $b,c,t$ and a point $w$
of neither kind. Choose any infinite cardinal $\kappa$ and prescribe
the following four properties or their negations.

* $A$ means there is an [isolated point](../properties/has-isolated-point.md).
* $B$ means there is a [closed point](../properties/has-closed-point.md).
* $H$ means [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md).
* $D$ means the [D-space property](../properties/van-douwen-d-space.md).

Require $D\Rightarrow B\land\neg H$, $\neg H\Rightarrow B$ and,
if $X$ has a [cut point](../properties/has-cut-point.md), $A\lor B$.

There exists a non-T₀ space $Y$ of size $\kappa$ with Kolmogorov
quotient $X$, the four prescribed answers, and a cut point exactly
when $X$ has one. Its homeomorphism group is
[nonabelian](../properties/abelian-homeomorphism-group.md),
and all [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md).

Three further choices are independent.

* Every homeomorphism may be required to have a [fixed point](../properties/homeomorphism-fixed-point-property.md).
  If both $A$ and $B$ fail, one may instead require a fixed-point-free homeomorphism.
* [Pseudonormality](../properties/pseudonormal.md) may fail, or it may hold
  if $\kappa$ is uncountable and $B$ fails.
* [Local injective path connectedness](../properties/locally-injectively-path-connected.md)
  may fail, or it may hold if $\kappa\ge\mathfrak c$ and $A$ fails.

## Proof

Reserve $Q=\{u\}$ in the [construction with three fibre sizes](indiscrete-fibres-three-sizes.md).
For the fixed-point property mark $w$, together with $a$ if $A$ holds,
$b$ if $B$ holds, $c$ if $H$ fails and all closed points if $D$ holds.
The pair $b,c$ detects the requested separation failure, and the third
closed point $t$ is marked exactly when $D$ holds. When $X$ has a cut
point, $a$ and $b$ are both cut points and at least one is marked.
Since $a,b$ lie outside $Q$, the two cardinal choices are available.

For a fixed-point-free homeomorphism use no marks. In this case $H$
holds, $D$ fails and $X$ has no cut point. The identity of $X$
preserves $Q$ and moves every marked point vacuously. $\blacksquare$
