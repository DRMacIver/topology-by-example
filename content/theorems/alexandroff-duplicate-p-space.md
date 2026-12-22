---
name: Alexandroff duplicates of T₁ P-spaces are P-spaces
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.p-space, ~arg1.t1, result.p-space]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.pSpace_lift
lean_proof: "fun h₁ h₂ ↦ @TopologyByExample.AlexandroffDuplicate.pSpace_lift _ _ h₂ h₁"
---
## Statement

If $X$ is a [T₁](../properties/t1.md) [P-space](../properties/p-space.md), then its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is a P-space.

## Proof

Let $V$ be the intersection of open sets $V_n\subseteq D(X)$, $n\in\mathbb N$, and let $z\in V$. If $z=o(x)$ is an outer
point, then $\{z\}\subseteq V$ is an open neighbourhood of $z$.

Let $z=i(x)$. For each $n$ there are an open neighbourhood $U_n$ of $x$ and a finite set $F_n$ with
$p^{-1}(U_n)\setminus o[F_n]\subseteq V_n$. The countable set $F=\bigcup_nF_n\setminus\{x\}$
[is closed in $X$](t1-p-space-implies-countable-sets-closed.md), so $U=\bigcap_nU_n\setminus F$ is an open neighbourhood
of $x$. No point of $U$ other than $x$ belongs to any $F_n$. Hence $p^{-1}(U)\setminus\{o(x)\}$ is an open neighbourhood
of $z$ contained in $V$. $\blacksquare$
