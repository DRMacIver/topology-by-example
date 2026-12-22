---
name: Regular open sets in a private star
kind: transfer
operator: private-star
clauses:
  - [arg1.has-focal-point, result.semiregular]
  - [~result.semiregular, ~arg1.has-focal-point]
status: lean
lean: TopologyByExample.PrivateStar.semiregular_iff
lean_proof: >-
  ⟨or_iff_not_imp_left.mpr TopologyByExample.PrivateStar.semiregular_iff.mpr,
  TopologyByExample.PrivateStar.semiregular_iff.mp⟩
---
## Statement

The [private star](../operators/private-star.md) is semiregular
if and only if $X$ has no [focal point](../properties/has-focal-point.md).

## Proof

*Suppose $X$ has no focal point.* The least root neighbourhood $R$
is regular open. Each $x_0$ is isolated outside $R$, so every
neighbourhood of $x$ meets the complement of $\overline R$.

For a point $z$ of $P(X)$, choose a proper open neighbourhood $U$
of its projection in $X$. Inside any given open neighbourhood of $z$,
choose a [regular open neighbourhood](private-extension-basis.md)
in $P(X)$ contained in $E(U)$. It remains regular open in the star.
Indeed, $P(X)$ is open, and the root cannot enter the interior of
its closure because $R$ contains an isolated leaf $y_1$ with $y\notin U$.

*Suppose $X$ has a focal point $x$.* Every open neighbourhood of
$x$ contains $P(X)$, which is dense since $R$ contains $x_1$.
No regular open neighbourhood of $x$ can therefore lie inside
$P(X)$. $\blacksquare$
