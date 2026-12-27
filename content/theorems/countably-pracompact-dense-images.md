---
name: 'Dense continuous images of countably pracompact spaces'
kind: general
concerns:
  properties: [countably-pracompact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[countably pracompact](../properties/countably-pracompact.md), so is $Y$.

## Proof

Choose a dense set $D\subseteq X$ such that every sequence in $D$ has a
cluster point in $X$. By continuity $f[D]$ is dense in $f[X]$ and therefore
in $Y$. Lift a sequence of points of $f[D]$ to one in $D$. A cluster point
of the lift maps to a cluster point of the original sequence, since
neighbourhoods pull back to neighbourhoods. $\blacksquare$
