---
name: Small neighbourhoods throughout a Toronto space with an isolated point
kind: general
concerns: {properties: [toronto, finite, has-isolated-point]}
status: lean
lean: TopologyByExample.TorontoCovers.small_neighbourhood
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md) with an
[isolated point](../properties/has-isolated-point.md).
Each point of $X$ has an open neighbourhood of cardinality less than $|X|$.

## Proof

Let $D$ be the set of points with such a neighbourhood. If $|D|<|X|$, then
$|X\setminus D|=|X|$ and $X\setminus D$ is homeomorphic to $X$. In particular,
$X\setminus D$ has an isolated point $x$. Some open set in $X$ meets
$X\setminus D$ in $\{x\}$ and is therefore contained in $D\cup\{x\}$.
This gives $x$ a neighbourhood of size less than $|X|$, contradicting
$x\notin D$.

Thus $|D|=|X|$. Each point of $D$ has a neighbourhood of size less than
$|X|$ in $D$, obtained by intersecting one in $X$ with $D$. Since $D$ is
homeomorphic to $X$, the same holds throughout $X$. $\blacksquare$
