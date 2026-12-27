---
name: 'Quasi-developments from unique neighbourhoods'
order: 35
status: lean
lean: TopologyByExample.EscapingTraces.Data.quasi
---
## Statement

Suppose $\mathcal D_n\subseteq\mathcal B$ are open families such
that for each $x\in X$ and neighbourhood $U$ of $x$ some
$\mathcal D_n$ has a unique member containing $x$, and this member
lies in $U$. Then $Y$ is [quasi-developable](../index.md).

## Proof

For each $n,k$ take the family of all $P(D,k)$ with $D\in\mathcal D_n$.
Also take the family of integer singletons and, for each $k$, the
family of all $T(i,k)$. The latter families give the required stars
at the integers and the points $z_i$.

Given $x\in X$ in $P(B,m)$, choose $\mathcal D_n$ with a unique
member $D$ through $x$ contained in $B$. For large enough $k$ the
star at level $(n,k)$ is $P(D,k)\subseteq P(B,m)$. $\blacksquare$
