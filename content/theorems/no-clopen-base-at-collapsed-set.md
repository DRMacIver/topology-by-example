---
name: A closed set witnessing failure of a clopen base at a collapsed point
kind: general
concerns:
  properties: [zero-dimensional]
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.no_clopen_at_collapseOne
---
## Statement

Let $A,B$ be disjoint subsets of $X$ with $B$ closed. Suppose no
clopen contains $A$ and misses $B$. Let $q$ collapse $A$ to a point
$p$ and give the image the quotient topology. Then $p$ has an open
neighbourhood containing no clopen neighbourhood of $p$.

## Proof

The set $A$ is nonempty since otherwise the empty clopen separates
the two sets. The complement of $q(B)$ is an open neighbourhood of
$p$ since its inverse image is $X\setminus B$. Any clopen neighbourhood
of $p$ inside it would pull back to a clopen containing $A$ and
missing $B$. $\blacksquare$
