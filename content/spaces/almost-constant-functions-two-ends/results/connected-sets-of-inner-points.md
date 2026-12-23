---
name: Connected sets of inner points
status: lean
lean: TopologyByExample.HiddenCone.subsingleton_of_inner
order: 1
---
## Statement

Every connected set of inner points in the topology of $X$ has at most one point.

## Proof

Let $S$ be such a set. For $i\in I$ and $n\in\mathbb N$ the function $f\mapsto f(i)_n$ is continuous on the inner points and has values in $\{0,1\}$. So it is constant on $S$. Hence any two elements of $S$ have the same values, and they are equal. $\blacksquare$
