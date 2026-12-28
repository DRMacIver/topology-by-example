---
name: The γ property for a sparse tower with isolated infinite supports
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.MichaelTower.gamma
references:
  - {source: orenshtein-tsaban-2011, locator: "Theorem 3.6 and Lemma 3.7 for the ordinary subspace topology"}
---
## Statement

Identify subsets of $\mathbb N$ with their characteristic functions
in [Cantor space](../spaces/cantor-set/index.md). Let $D$ consist of
the finite subsets. Let $(x_\alpha)_{\alpha<\omega_1}$ be a family
of distinct infinite subsets, almost decreasing in the sense that
$x_\beta\setminus x_\alpha$ is finite whenever $\alpha<\beta$.

Suppose that for every strictly increasing sequence $(m_i)$ of natural
numbers and every $\alpha$ there is a $\beta>\alpha$ such that
$x_\beta$ misses infinitely many of the open intervals $(m_i,m_{i+1})$.
Call such a family a **sparse tower**.

On $M=D\cup\{x_\alpha:\alpha<\omega_1\}$ keep the usual relative
neighbourhoods at $D$ and isolate each $x_\alpha$. Then $M$ is a
[γ-space](../properties/gamma-space.md).

## Proof

Let $\mathcal U$ be an open [$\omega$-cover](gamma-and-omega-covers.md)
of $M$. Fix $\alpha$ and exhaust
$S_\alpha=D\cup\{x_\xi:\xi<\alpha\}$ by increasing finite sets $E_m$.
Choose $U_m\in\mathcal U$ containing $E_m$ and all subsets of
$\{0,\ldots,m\}$. These last points retain their ordinary
neighbourhoods. Choose a common length $b(m)>m$ so that every point
agreeing with any one of them below $b(m)$ lies in $U_m$.
Thus any tower member missing $(m,b(m))$ belongs to $U_m$.

Iterate $b$ starting at zero. By sparsity, some $x_\beta$ with
$\beta>\alpha$ misses infinitely many of the resulting intervals.
Consequently, for every finite $F\subseteq S_\alpha$ and every
$k$ there is a member of $\mathcal U$ containing $F$ and all
$x_\xi$ with $x_\xi\setminus x_\beta\subseteq[0,k)$.
Indeed, choose a missed interval starting at $m\geq k$ with
$F\subseteq E_m$ and take $U_m$.

Iterate the passage from $\alpha$ to $\beta$ to get
$\alpha_0<\alpha_1<\cdots$, and put $\lambda=\sup_j\alpha_j$.
Exhaust $S_\lambda$ by increasing finite sets $H_j$. Choose $k_j\geq j$
so large that $x_\lambda\setminus x_{\alpha_{j+1}}\subseteq[0,k_j)$.
Use the preceding conclusion with $\alpha=\alpha_j$,
$\beta=\alpha_{j+1}$, $F=H_j\cap S_{\alpha_j}$ and $k=k_j$ to choose $V_j$.

Every point of $S_\lambda$ belongs to $H_j\cap S_{\alpha_j}$
eventually. For $\xi\geq\lambda$, the finite difference
$x_\xi\setminus x_\lambda$ is contained in $[0,j)$ eventually, so
$x_\xi\setminus x_{\alpha_{j+1}}\subseteq[0,k_j)$ eventually as well.
Thus every point belongs to all but finitely many $V_j$. Each $V_j$
is proper, so the choices have infinite range and give a $\gamma$-cover.
$\blacksquare$
