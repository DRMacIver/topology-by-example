---
value: false
status: lean
lean: TopologyByExample.CofiniteTorus.not_semiregular_punctured
---
Every regular open neighbourhood of $q(0,1)$ contains $q(0,2)$.
Indeed, if $U$ is open and contains $q(0,1)$, then
$q(x,1)\in U$ for all $x$ in some open neighbourhood $V$ of zero.
At each such $x$ the unmarked heights $q(x,n)$ form a
[hyperconnected](../../properties/hyperconnected.md) subspace. Hence $\overline U$ contains the entire open set
$\{q(x,n):x\in V,\ n\in\mathbb N\}$, putting $q(0,2)$ in
$\operatorname{int}\overline U$. Since the space is [$T_1$](t1.md),
the complement of $q(0,2)$ supplies a neighbourhood where the
regular open sets fail to be a base. $\blacksquare$
