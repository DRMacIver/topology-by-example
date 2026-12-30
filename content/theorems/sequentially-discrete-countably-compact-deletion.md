---
name: Deleting a point from a countably compact set in a sequentially discrete space
kind: general
concerns: {properties: [sequentially-discrete, countably-compact]}
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.isCountablyCompact_sdiff_singleton
---
## Statement

Let $A$ be a [countably compact](../properties/countably-compact.md)
subset of a [sequentially discrete](../properties/sequentially-discrete.md)
space. For any point $x$, the set $A\setminus\{x\}$ is countably compact.

## Proof

The space is [T₁](../properties/t1.md), since a constant sequence can
converge only to its value. It therefore suffices to find an
[accumulation point](t1-limit-point-compact-implies-countably-compact.md)
in $A\setminus\{x\}$ for each infinite subset $B$ of this set.

Some open neighbourhood $U$ of $x$ misses infinitely many points of $B$.
Otherwise any sequence of distinct points of $B$ would converge to $x$.
By countable compactness, $B\setminus U$ has an accumulation point in
$A$. This point lies outside $U$ and is an accumulation point of $B$. $\blacksquare$
