---
name: 'Restricting two-sided compact-open limits of powers'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.restrict_powers
concerns:
  properties: [compact-open-homeo-group]
---
## Statement

Let $T$ be a homeomorphism of $X$ with $T(Y)=Y$ for a subspace $Y$.
Suppose $T^{u_k}\to T$ and $T^{-u_k}\to T^{-1}$ in the compact-open
topology for integers $u_k$. Both limits hold on $Y$ with the same
exponents.

## Proof

Suppose $K$ is compact in $Y$, $U$ is relatively open, and $TK\subseteq U$.
Write $U=Y\cap V$ with $V$ open in $X$. Then $K$ is compact in $X$,
so eventually $T^{u_k}K\subseteq V$. Invariance gives
$T^{u_k}K\subseteq U$. This checks all subbasic neighbourhoods of
the restriction. Apply the same argument to $T^{-1}$. $\blacksquare$
