---
name: Joint continuity of families of maps after global cocountable coarsening
kind: general
concerns:
  properties: [compact, regular, hereditarily-lindelof, t1, countable]
status: lean
lean: TopologyByExample.CocountableOpens.continuous_family_iff
---
## Statement

Write $\mathcal G(X)$ for $X$ with only the empty set and
the old open sets having countable complement retained. Let $T$
be [compact](../properties/compact.md), [regular](../properties/regular.md)
and [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
and $Y$ a [$T_1$ space](../properties/t1.md). For a continuous
map $H\colon T\times X\to Y$ put
$$E_y=\{x:\exists t\in T,\ H(t,x)=y\text{ and }H(t,\cdot)
\text{ is nonconstant}\}.$$
Then $H\colon T\times\mathcal G(X)\to\mathcal G(Y)$ is continuous
if and only if every $E_y$ is countable.

## Proof

*Necessity.* Fix $y$ and consider all $t$ for which some
$H(t,z)\ne y$. The complement of $\{y\}$ remains open. Around
each such $(t,z)$ take an open rectangle $U_t\times V_t$ in the
new product whose image misses $y$. Countably many of the $U_t$
cover the indicated times. If $H(s,x)=y$ at one of these times
with $s\in U_t$, then $x\notin V_t$. Hence $E_y$ lies in the
countable union of the selected countable complements.

*Sufficiency.* Take $H(t,x)$ in a retained open set with complement
$K$. Choose a closed neighbourhood $S$ of $t$ with $H(s,x)$
outside $K$ for all $s\in S$. In the old space $X$ the set
$B=\{z:\exists s\in S,\ H(s,z)\in K\}$ is closed by projection
along the compact factor $S$. Each such $z$ lies in $E_{H(s,z)}$
because $H(s,x)$ differs from $H(s,z)$. Thus $B$ is countable,
being contained in the union of the $E_y$ for $y\in K$. The
neighbourhood $S\times(X\setminus B)$ of $(t,x)$ in the new
product maps inside the chosen open set. $\blacksquare$
