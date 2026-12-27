---
name: 'Countable character from collectionwise Hausdorff reflection'
kind: general
concerns:
  properties: [countable-tightness, first-countable, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.Reflection.firstCountable
---
## Statement

Assume [$R(\kappa)$](moore-graph-moore-failure.md) for an
infinite cardinal $\kappa$. If $X$ has countable tightness
and all its subspaces of size at most $\kappa$ are metrizable,
then $X$ is first countable.

## Proof

Fix $x\in X$. Use a [bipartite matrix](moore-graph-matrix.md)
with the neighbourhoods $U$ of $x$ on the left and pairs $(s,m)$
on the right, where $s$ is a sequence converging to $x$ and
$m\in\mathbb N$. Record the pairs $(m,n)$ with $s(n)\notin U$.
Each matrix is finite by convergence.

Take at most $\kappa$ labels on each side. The subspace $Y$
consisting of $x$ and the ranges of the chosen sequences has
size at most $\kappa$. It is metrizable, so take a decreasing
local basis $(B_j)$ at $x$ in $Y$. At $U$ choose $f(U)$
so that $B_{f(U)}\subseteq U$. At $(s,m)$ choose $g(s,m)$
so that $s(n)\in B_m$ for all $n\ge g(s,m)$. If $m\ge f(U)$
and $n\ge g(s,m)$, then $s(n)\in U$, giving the required
solution on the chosen labels.

The [matrix theorem](moore-graph-matrix.md) now gives a
global solution $f,g$. Put $W_m=\bigcap_{f(U)\le m}U$.
If $W_m$ were not a neighbourhood of $x$, countable tightness
would give a countable $D\subseteq X\setminus W_m$ with
$x\in\overline D$. Metrizability of $D\cup\{x\}$ gives a
sequence $s$ in $D$ converging to $x$. But for $n\ge g(s,m)$
the matrix condition puts $s(n)$ in every $U$ with $f(U)\le m$.
This contradiction shows that all $W_m$ are neighbourhoods.
Their interiors give a local basis since $W_{f(U)}\subseteq U$. $\blacksquare$
