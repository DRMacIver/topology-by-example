---
name: A quotient onto the real line
order: 2
status: lean
lean: TopologyByExample.SequenceBridges.isQuotientMap_label
---
## Statement

The map $q$ from the [space of branching bridges](../index.md) to
the [real line](../../real-line/index.md) given by
$$
q(d_x)=x,\qquad q(p_{s,n})=s_n,\qquad q(v_{s,j,w})=s_j
$$
is a quotient map.

## Proof

The shared points give surjectivity. The map is constant on the least
neighbourhood of each finite-index vertex. At a vertex $v_{s,\infty,w}$,
all of $A(s,\infty,w)$ maps to $s_\infty$, and every open neighbourhood
of $s_\infty$ contains $s_n$ for all sufficiently large $n$. This proves
continuity, since all remaining points are isolated.

Suppose $q^{-1}(F)$ is closed. If a sequence $s$ in $F$ converges to
$x$ in the real line, all $p_{s,n}$ belong to $q^{-1}(F)$. They converge
to $v_{s,\infty,\varepsilon}$, so that vertex is in $q^{-1}(F)$ and
$x\in F$. The real line is metrizable, so this proves that $F$ is
closed. $\blacksquare$
