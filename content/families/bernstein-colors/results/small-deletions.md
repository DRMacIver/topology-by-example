---
name: 'Stability under small deletions'
order: 11
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.delete
---
## Statement

If $X$ is a Bernstein set in a Polish space $V$ and $D\subseteq V$
has size less than $\mathfrak c$, then $X\setminus D$ is a Bernstein set.

## Proof

Each uncountable closed set still meets $X\setminus D$, since
[its trace on $X$](trace.md) has size $\mathfrak c$. The other
colour only gains points. $\blacksquare$
