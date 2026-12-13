---
name: Radiality and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: radial
status: lean
lean: TopologyByExample.AlexandroffDuplicate.radial_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is [radial](../properties/radial.md) if and only if $X$ is radial.

## Proof

Radiality is hereditary. A well-ordered net with terms and limit in a subspace converges there whenever it converges in the ambient space.

Write $i$ and $o$ for the inner and outer copies and $p$ for the projection. Suppose $i(x)\in\overline A$. Let $F$ consist of those $y$ with $o(y)\in A$ for which every neighbourhood of $x$ contains $y$. If $F$ is infinite, a sequence of distinct points of $o[F]$ converges to $i(x)$, since a basic neighbourhood omits only finitely many of them.

Otherwise put $A_0=A\setminus o[F]$. Each open neighbourhood $U$ of $x$ satisfies $(p^{-1}(U)\setminus o[F])\cap A\ne\varnothing$, so $x\in\overline{p[A_0]}$. Choose a well-ordered net in $p[A_0]$ converging to $x$ and lift each term to $A_0$. For every $o(y)\in A_0$, some open neighbourhood of $x$ omits $y$. By finite intersections we can therefore shrink any neighbourhood of $x$ to avoid the projections of any prescribed finite list of outer points of $A_0$. The lifted net therefore converges to $i(x)$. An outer point in the closure of $A$ already belongs to $A$, since it is isolated. $\blacksquare$
