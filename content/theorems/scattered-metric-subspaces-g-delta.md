---
name: Scattered subspaces of metric spaces are G-delta sets
kind: general
concerns: {properties: [scattered, metrizable]}
status: lean
lean: TopologyByExample.isGδ_of_scatteredSpace
---
## Statement

Let $A$ be a [scattered](../properties/scattered.md) subspace of a metric space
$Y$. Then $A$ is a $G_\delta$ subset of $Y$, meaning a countable intersection of
open subsets of $Y$.

## Proof

*Isolating neighbourhoods.* Define subsets of $A$ by transfinite recursion:
$A_0=A$, let $A_{\alpha+1}$ be the set of non-isolated points of $A_\alpha$,
and put $A_\lambda=\bigcap_{\alpha<\lambda}A_\alpha$ at a limit ordinal.
This decreasing sequence stabilises: otherwise its strict decreases would
supply more distinct points than $A$ has. A nonempty stable set would have no
isolated point, contrary to scatteredness, so some stage is empty. Each
$x\in A$ therefore belongs to $A_{\rho(x)}\setminus A_{\rho(x)+1}$ for an
ordinal $\rho(x)$; its first absence cannot occur at a limit stage.
Choose $\varepsilon_x>0$ so that
$$B_Y(x,\varepsilon_x)\cap A_{\rho(x)}=\{x\}.$$
Consequently, if $y\in A$, $y\ne x$ and $d(y,x)<\varepsilon_x$, then
$\rho(y)<\rho(x)$.

*The open sets.* For $n\in\mathbb N$ put
$$U_n=\bigcup_{x\in A}B_Y\!\left(x,\min\left\{\varepsilon_x,\frac1{n+1}\right\}\right).$$
Every $U_n$ is open and contains $A$. Suppose $z\in\bigcap_n U_n\setminus A$.
There is an $x\in A$ with $d(z,x)<\varepsilon_x$; choose one whose rank
$\rho(x)$ is least among all such points. Choose $n$ with
$$\frac1{n+1}<\min\{\varepsilon_x-d(z,x),d(z,x)\}.$$
Since $z\in U_n$, some $y\in A$ satisfies
$d(z,y)<\min\{\varepsilon_y,1/(n+1)\}$. The choice of $n$ gives $y\ne x$
and, by the triangle inequality, $d(y,x)<\varepsilon_x$. Thus
$\rho(y)<\rho(x)$, contradicting minimality since $d(z,y)<\varepsilon_y$.
Hence $A=\bigcap_n U_n$. $\blacksquare$
