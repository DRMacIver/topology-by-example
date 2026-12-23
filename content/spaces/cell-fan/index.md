---
name: Cell fan
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CellLadders.Space required_pos_diamond
  module: TopologyByExample.Spaces.CellFan
forms:
  subject: the cell fan
---
## Definition

Assume [diamond](../../axioms/diamond.md). For $k,i\in\mathbb N$ call $C_{k,i}=\{(k,i,m):m\in\mathbb N\}$ a *cell* and
$B_k=\bigcup_iC_{k,i}$ a *block* of $\mathbb N^3$. A *selector* is a function $g:\mathbb N\to\mathbb N$ with $g(k)\le
k$ for all $k$. Fix selectors $g_\alpha$ and functions $h_\alpha:\mathbb N\to\mathbb N$ for $\alpha<\omega_1$, and let
$$
A_\alpha=\{(k,g_\alpha(k),h_\alpha(k)):k\in\mathbb N\}.
$$
For finite $F\subseteq\omega_1$ write $A(F)=\bigcup_{\alpha\in F}A_\alpha$. We require the following conditions.

1. Every selector is $g_\alpha$ for some $\alpha$.
2. Let $K\subseteq\mathbb N^3$, and suppose that $K\setminus A(F)$ is infinite for every finite $F\subseteq\omega_1$.
   Then $K$ has an infinite subset $D$ such that $D\cap A_\alpha$ is finite for every $\alpha$.
3. For $n\in\mathbb N$ let $\mathcal V_n$ be a family of subsets of $\mathbb N^3$, each of which meets every
   $A_\alpha$ in a finite set. Suppose that for all $n$ and all finite sets $F\subseteq\omega_1$ and
   $E\subseteq\mathbb N^3$ some member of $\mathcal V_n$ is disjoint from $A(F)\cup E$. Then there are finite
   $\mathcal S_n\subseteq\mathcal V_n$ such that for all finite sets $F\subseteq\omega_1$ and $E\subseteq\mathbb N^3$
   some member of $\bigcup_n\mathcal S_n$ is disjoint from $A(F)\cup E$.

[Such a choice exists](results/system.md). Adjoin a point $p$ to $\mathbb N^3$. A set $U$ is open if and only if
$p\notin U$ or every $A_\alpha\setminus U$ is finite.

## Description

The space is [countable](countable.md) and [Hausdorff](t2.md), and $p$ is its [only nonisolated
point](almost-discrete.md). It is [Fréchet–Urysohn](frechet-urysohn.md). A compact set consists of [finitely many
points together with subsets of finitely many $A_\alpha$](results/compact-sets.md). The space is
[$k$-Menger](k-menger.md) but [not $k$-Rothberger](k-rothberger.md).
