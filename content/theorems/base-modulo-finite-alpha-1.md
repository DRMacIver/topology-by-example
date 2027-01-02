---
name: "Small neighbourhood bases modulo finite sets give $\\alpha_1$"
kind: general
concerns:
  properties: [alpha-1, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.HasBaseModFinite.one
---
## Statement

A *neighbourhood base modulo finite sets* at $x\in X$ is a family
$\mathcal B$ of neighbourhoods of $x$ such that for each neighbourhood
$U$ of $x$ there is a $B\in\mathcal B$ with $B\setminus U$ finite.

If $x$ has such a family of size at most $\kappa$, where $\kappa$ is
less than the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$, then [$\alpha_1$](../properties/alpha-1.md) holds at $x$.

## Proof

Let $(S_n)_{n\in\mathbb N}$ be countably infinite sets converging
to $x$. Enumerate each $S_n$ without repetition as
$\{s_n(k)\mid k\in\mathbb N\}$. For each $B\in\mathcal B$ choose
$f_B(n)$ so that $s_n(k)\in B$ whenever $k\ge f_B(n)$.
There are fewer than $\mathfrak b$ functions $f_B$, so a single
function $g$ eventually dominates each of them.

Set
$$
A=\bigcup_{n\in\mathbb N}\{s_n(k)\mid k\ge g(n)\}.
$$
This is a countably infinite subset of $\bigcup_n S_n$ containing
all but finitely many points of each $S_n$. For any $B\in\mathcal B$
only finitely many indices $n$ contribute points to $A\setminus B$,
and each contributes finitely many by convergence. Given a neighbourhood
$U$ of $x$, choose $B$ with $B\setminus U$ finite. Then
$$
A\setminus U\subseteq (A\setminus B)\cup(B\setminus U)
$$
is finite. Thus $A$ converges to $x$. $\blacksquare$
