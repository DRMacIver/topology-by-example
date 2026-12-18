---
name: Finite derivatives in an open subspace
kind: general
concerns: {properties: [finite-cantor-bendixson-rank, scattered]}
status: lean
lean: TopologyByExample.CountableRank.finite_derivative
---
## Statement

If $U$ is open in $X$ and $n\ge0$ is an integer, then
$$
U\cap X^{(n)}\subseteq U^{(n)},
$$
where the superscripts denote [Cantor–Bendixson derivatives](../properties/finite-cantor-bendixson-rank.md).

## Proof

At $n=0$ this is equality. Suppose the inclusion holds at $n$ and
$x\in U\cap X^{(n+1)}$. By induction $x$ lies in $U^{(n)}$.
Every relatively open neighbourhood of $x$ in $U$ is open in $X$,
so contains a point of $X^{(n)}$ different from $x$. This point also
lies in $U^{(n)}$ by induction. Thus $x\in U^{(n+1)}$.
$\blacksquare$
