---
name: 'Finite lists over a regular $\kappa$-bounded T₁ space form a totally $\kappa$-normal space'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.totallyKappaNormal
concerns:
  properties: [regular, t1]
---
## Statement

Let $\kappa$ be an infinite cardinal, $X$ a [regular](../properties/regular.md) [T₁](../properties/t1.md) [$\kappa$-bounded](bardyla-osipov-bounded.md) space, and $a,b$ distinct points of $X$. Then the [list space](bardyla-osipov-list-constant.md) $L(X,a,b)$ is [totally $\kappa$-normal](bardyla-osipov-total-normality.md).

## Proof

Let $C$ be a set of at most $\kappa$ lists and $F$ a closed subset of the list space contained in $\overline C$. To [shrink any open neighbourhood of $F$](bardyla-osipov-list-separation.md) it suffices to show that $\phi_w^{-1}(F)$ is compact for every list $w$. We do this by enclosing $C$ in a closed set whose preimages are compact.

*Suffixes and first entries.* Let $T$ consist of the empty list and all suffixes of lists in $C$, where a suffix is obtained by deleting any number of initial entries. There are finitely many suffixes per list, so $|T|\le\kappa$. For each $w\in T$ let
$$
 A_w=\{x\in X\setminus\{a,b\}:xw\in T\}.
$$
The map $x\mapsto xw$ injects $A_w$ into $T$, so $\overline{A_w}$ is compact in $X$.

*A closed set containing $C$.* Put
$$
 B=T\cup\{xw:w\in T,\ x\in\overline{A_w}\setminus\{a,b\}\}.
$$
For $w\in T$ the inverse image $\phi_w^{-1}(B)$ is $\overline{A_w}\cup\{a,b\}$. Indeed both $w$ and the empty list lie in $T$, and for $x\ne a,b$ membership of $xw$ in $T$ already implies $x\in A_w$. For $w\notin T$ the preimage is contained in $\{a,b\}$, since $xw\in T$ would imply $w\in T$, and every list added to $T$ has its first entry followed by a member of $T$. All these preimages are closed and compact.

By the final topology, $B$ is closed. Thus $F\subseteq\overline C\subseteq B$, and each $\phi_w^{-1}(F)$ is closed in the compact set $\phi_w^{-1}(B)$. The required shrinking now follows. $\blacksquare$
