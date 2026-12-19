---
name: A network from pairs in a dense set
kind: general
concerns:
  properties: [cut-point-space, locally-connected, countable-network]
status: lean
lean: TopologyByExample.CutPointSpace.network_of_dense
---
## Statement

Let $D$ be dense in a [locally connected](../properties/locally-connected.md)
[cut-point space](../properties/cut-point-space.md) $X$. For $a,b\in D$
let $N(a,b)$ be the intersection of all connected sets containing
both $a$ and $b$. These intersections form a network for $X$.

## Proof

For $x$ in an open set $U$ choose a connected open neighbourhood
$V$ of $x$ contained in $U$. Take open sets $A,B$ in $X$ whose
traces separate $X\setminus\{x\}$ into two nonempty parts.

Both $A$ and $B$ meet $V$. Otherwise, say $A$ misses $V$. Then
$A$ and $B\cup V$ separate $X$, which is connected. By density take
$a\in D\cap A\cap V$ and $b\in D\cap B\cap V$. A connected set
containing $a,b$ must contain $x$, since otherwise its intersections
with $A,B$ would separate it. As $V$ is itself such a connected set,
$x\in N(a,b)\subseteq V\subseteq U$. $\blacksquare$
