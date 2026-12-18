---
name: Nonempty finite upper Vietoris hyperspace
arity: 1
lean: TopologyByExample.FiniteUpper {arg1}
notation: 'H({arg1})'
phrase: the nonempty finite upper Vietoris hyperspace of {arg1}
---
## Definition

Let $H(X)$ be the set of all nonempty finite subsets of $X$. The **upper
Vietoris topology** on $H(X)$ has as a basis the sets
$$
\Box U=\{A\in H(X):A\subseteq U\}
$$
for $U$ open in $X$. Indeed, $\Box X=H(X)$ and $\Box U\cap\Box V=\Box(U\cap V)$.

## Notes

Every neighbourhood of a finite set contains all its nonempty subsets.
Taking unions of pairs of finite sets thus gives
[paths in each basic open set](../theorems/finite-upper-connectedness.md).
