---
name: Avoiding a closed set with a partition
kind: general
concerns: {properties: [normal, zero-dimensional, ultranormal]}
status: lean
lean: TopologyByExample.ChartDimension.avoid
---
## Statement

Let $A,B$ be disjoint closed sets in a [normal](../properties/normal.md)
space $X$, and let $Z\subseteq X$ be closed. Suppose there is a
continuous map $f:Z\to Y$ to a space of covering dimension at most
zero and disjoint closed sets $F,G\subseteq Y$ containing $f(A\cap Z)$
and $f(B\cap Z)$ respectively. Then $A,B$ admit a
[partition](partitions-imply-covering-dimension.md) missing $Z$.

## Proof

The space $Y$ is [ultranormal](ultranormal-iff-covering-dimension-zero.md).
Separate $F$ and $G$ by complementary clopen sets and pull them
back under $f$ to get complementary clopen sets $C,D$ in $Z$.

Since $Z$ is closed, $A\cup C$ and $B\cup D$ are closed in $X$.
They are disjoint by the choice of $C,D$. Normality gives disjoint
open neighbourhoods of these enlarged closed sets. The complement
of their union is a partition between $A,B$ and misses $Z$. $\blacksquare$
