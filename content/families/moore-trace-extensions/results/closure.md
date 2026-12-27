---
name: 'Closure of a lifted basic set'
order: 3
status: lean
lean: TopologyByExample.MooreTraces.Data.patch_closure
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Construction 4.1, p. 154'
---
## Statement

For $B\in\mathcal B$ and $k\in\mathbb N$,
$$
 \overline{B^k}^{\,Y}=B^k\cup\overline B^{\,X}.
$$

## Proof

The right hand side is contained in the left since
$B\subseteq B^k$ and $X$ has the
[subspace topology](embedding.md).
An integer outside $B^k$ is isolated. For
$x\in X\setminus\overline B^{\,X}$ choose a basic
neighbourhood $C$ disjoint from $B$. The intersection
$A_B\cap A_C$ is finite, so some $C^m$ misses $B^k$. $\blacksquare$
