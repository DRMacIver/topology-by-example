---
name: 'Separating complementary families of lines'
order: 13
status: lean
lean: TopologyByExample.Pruefer.separated_fibres_iff
---
## Statement

For $S\subseteq A$ the sets $\bigcup_{a\in S}L_a$ and
$\bigcup_{b\in A\setminus S}L_b$ have disjoint open neighbourhoods in
$P_A$ if and only if $S$ and $A\setminus S$ are both $G_\delta$ in
$A$.

## Proof

*If both are relatively $G_\delta$.* Write $S=\bigcap_n U_n$ and
$A\setminus S=\bigcap_n V_n$ with $U_n,V_n$ relatively open.
For $a\in A$ and $r>0$ put
$$
W(a,r)=L_a\cup
\{(x,y)\in H:y<r^2,\ |x-a|<\sqrt y/2\}.
$$
In the chart at $a$ this is given by $y<r^2$ and $(2s)^2y<1$,
so it is open. If $W(a,r)$ meets $W(b,t)$ for distinct centres, then
a point of intersection at height $y$ gives
$|a-b|<\sqrt y<\min(r,t)$.

For $a\in S$ take any $n$ with $a\notin V_n$ and $r>0$ such that
the ball of radius $r$ about $a$ in $A$ lies in
$\bigcap_{i\le n} U_i$. For $b\in A\setminus S$ take $m$ with
$b\notin U_m$ and $t>0$ such that the corresponding ball lies in
$\bigcap_{i\le m} V_i$. If the two neighbourhoods met, $n\le m$
would force $a\in V_n$ while $m\le n$ would force $b\in U_m$.
Thus taking the union on each side gives the required separation.

*If the lines have disjoint open neighbourhoods.* Restrict to the
points $[a,0]$ and apply the [vertical test](vertical-test.md) to $S$
and to $A\setminus S$. $\blacksquare$
