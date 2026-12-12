---
name: Countable tightness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.AlexandroffDuplicate.tightness_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ has countable tightness.

## Proof

Countable tightness passes to every subspace, since the subspace closure of a set is the trace of its ambient closure.

Write $i$ and $o$ for the inner and outer copies and $p$ for the projection. Suppose $i(x)\in\overline A$. Let $F$ consist of those $y$ with $o(y)\in A$ for which every neighbourhood of $x$ contains $y$. If $F$ is infinite, a sequence of distinct points of $o[F]$ converges to $i(x)$, since a basic neighbourhood omits only finitely many of them.

Otherwise put $A_0=A\setminus o[F]$. Each open neighbourhood $U$ of $x$ satisfies $(p^{-1}(U)\setminus o[F])\cap A\ne\varnothing$, so $x\in\overline{p[A_0]}$. Take a countable subset of $p[A_0]$ with $x$ in its closure and lift one point of $A_0$ over each of its members. For every $o(y)\in A_0$, some open neighbourhood of $x$ omits $y$. By finite intersections we can therefore shrink any neighbourhood of $x$ to avoid the projections of any prescribed finite list of outer points of $A_0$. Thus every basic neighbourhood of $i(x)$ meets the countable set of lifts. An outer point in the closure of $A$ already belongs to $A$, since it is isolated. $\blacksquare$
