---
name: A sequence converging to every term in a k₃-space
kind: general
concerns: {properties: [k3-space]}
status: lean
lean: TopologyByExample.CompactTests.KThree.constant_of_tendsto_to_terms
---
## Statement

In a [$k_3$-space](../properties/k3-space.md), a sequence converging
to every one of its terms is constant.

## Proof

Let $S$ be the range of the sequence. A Hausdorff subspace $K$
meets $S$ in only finitely many points. Indeed, if it contains two
distinct terms, separate them in $K$ by the traces of two ambient
open sets. Both open sets contain a tail of the sequence, so $K$
misses a tail.

For any $x\in S$ the set $S\setminus\{x\}$ therefore has finite,
hence closed, intersection with every compact Hausdorff subspace.
It is closed by the $k_3$ condition. Convergence to $x$ now implies
that the sequence is eventually equal to $x$. This holds for every
$x\in S$, so all terms coincide. $\blacksquare$
