---
name: 'Clopen separators from omitted real values'
kind: general
concerns: {properties: [strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.of_interval_omission
---
## Statement

Suppose every continuous real-valued function on $X$ misses a value
of $[0,5]$. Then $X$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $A,B$ be disjoint zero sets of continuous real functions $f,g$.
The function
$$
k=\frac{7|f|}{|f|+|g|}-1
$$
is continuous since the denominator is everywhere positive. It equals
$-1$ on $A$ and $6$ on $B$. Take $r\in[0,5]$ outside its image. The
open set $\{k<r\}$ contains $A$, and its complement $\{k>r\}$ is open
and contains $B$. $\blacksquare$
