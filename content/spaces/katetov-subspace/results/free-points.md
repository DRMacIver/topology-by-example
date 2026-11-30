---
name: The points $p_r$ are free
status: lean
lean: TopologyByExample.KatetovSubspace.point_le_cofinite
order: 2
---
## Statement

For every irrational $r$, the ultrafilter $p_r$ is free: it contains every subset of
$\mathbb{N}$ with finite complement.

## Proof

An ultrafilter that is not free contains a finite set, and then one of its points, so it is a
principal ultrafilter $\hat{k}$. But for every $k$ the set $\mathbb{R} \setminus \{\varphi(k)\}$
is a neighbourhood of the irrational $r$, so
[$\{j : \varphi(j) \ne \varphi(k)\} = \mathbb{N} \setminus \{k\}$ belongs to $p_r$](points-over-reals.md),
and $p_r \ne \hat{k}$. $\blacksquare$
