---
name: 'Separation at closed points passes to the quotient of a D-space'
kind: general
concerns:
  properties: [van-douwen-d-space, countable-closed-point-separation]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_vanDouwen
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md).
Suppose any closed point of $X$ and any countable closed discrete
subset of $X$ missing it have disjoint open neighbourhoods.
Then $X$ has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

Write $q:X\to Q$ for the quotient map. If $p$ is a closed point of
$Q$, its fibre $F$ is closed. Assign $X$ to the points of $F$ and
$X\setminus F$ to the others. A closed discrete set whose assigned
neighbourhoods cover $X$ must meet $F$. Each of its points is closed
in $X$. Thus $F$ contains a closed point, and all points in $F$ are
indistinguishable, so $F$ is a singleton.

Choose a section $j:Q\to X$ of $q$. It is an embedding, since the
open sets of $X$ are precisely the inverse images of open sets of $Q$.
For a closed discrete set $D$ in $Q$, each point of $D$ is closed,
so $j[D]=q^{-1}[D]$ is closed as well as discrete. The same argument
applies to $\{p\}$. If $D$ is countable and misses $p$, separate their
images in $X$ and pull the two open sets back by $j$. $\blacksquare$
