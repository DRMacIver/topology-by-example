---
name: 'Stationary escape and the bounding number'
kind: general
status: lean
lean: TopologyByExample.LabelledLadders.StationaryEscape.bounding
---
## Statement

Write $f\le^*g$ if $f(n)\le g(n)$ for all sufficiently large $n$.
Consider all tables
$$
t\colon [\omega_1]^{<\omega}\times\mathbb N
   \longrightarrow \omega_1\times\mathbb N\times\mathbb N.
$$
For a stationary set $S\subseteq\omega_1$, let $T_\alpha$ for
$\alpha\in S$ assign to each table a function in $\mathbb N^{\mathbb N}$.
Require that for each $t$ and $m$, the value $T_\alpha(t)(m)$ be
determined by finitely many entries $t(s,n)$ with $s\subseteq\alpha$.
The entries may depend on $t$. Any other table agreeing on those entries
must give the same value.

Consider the following **stationary escape condition**. For every such
$S$ and family $(T_\alpha)$, there are functions
$g_\alpha\in\mathbb N^{\mathbb N}$ such that for every table $t$ the set
$$
\{\alpha\in S:g_\alpha\not\le^*T_\alpha(t)\}
$$
is stationary. A subset of $\omega_1$ is stationary if it meets every
closed unbounded subset.

This condition implies that the
[bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ equals $\aleph_1$.

## Proof

Take $S=\omega_1$ and let $T_\alpha(t)(m)$ read the last component
of $t(\emptyset,m)$. Every function in $\mathbb N^{\mathbb N}$ can
be read this way simultaneously at all stages. Thus no one function
eventually dominates all $g_\alpha$, giving $\mathfrak b\le\aleph_1$.
Conversely every countable family $(f_i)$ is eventually bounded by
$n\mapsto\max_{i\le n} f_i(n)$. $\blacksquare$
