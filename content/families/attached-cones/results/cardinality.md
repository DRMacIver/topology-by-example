---
name: The number of points and lines
order: 4
when: [nonempty]
status: lean
lean: TopologyByExample.AttachedCone.cardinality
---
## Statement

If $X$ is nonempty, $A(X)$ has cardinality $\max(|X|,\mathfrak c)$.

## Proof

The cone contains the copy of $X$ at height one and one radial segment
homeomorphic to $[0,1]$. On the other hand it consists of
$X\times(0,1]$ and one more point. Thus the number of lines is
$\max(|X|,\mathfrak c)$. Multiplication by $\mathfrak c$ leaves this
infinite cardinal unchanged. $\blacksquare$
