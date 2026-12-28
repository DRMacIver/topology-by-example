---
name: Isolated points escaping compact sets obstruct continuous inversion
kind: general
concerns:
  properties: [t2, compact-open-homeo-group]
status: lean
lean: TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md), with set of isolated
points $D$. Suppose some compact $K\subseteq X$ has
$x\in\overline{K\cap D}$, and take $y\notin K$. Suppose also that
each neighbourhood of either $x$ or $y$ contains isolated points
outside any prescribed compact set. Then inversion on the
[homeomorphism group with the compact-open topology](../properties/compact-open-homeo-group.md)
is discontinuous.

## Proof

Choose disjoint open neighbourhoods $W,U$ of $K,y$ respectively.
Every basic neighbourhood of the identity prescribes finitely
many inclusions $g[K_i]\subseteq V_i$ for compact $K_i\subseteq V_i$
and open $V_i$. Put $L=\bigcup_i K_i$. Choose an open neighbourhood
$V$ of $x$ contained in each $V_i$ with $x\in K_i$ and missing
each $K_i$ with $x\notin K_i$.

Choose isolated points
$c\in V\cap K$, $d\in V\setminus(L\cup K)$ and
$b\in U\setminus(L\cup\{d\})$. The cycle $b\mapsto c\mapsto d\mapsto b$
fixing all other points is a homeomorphism since the three singletons
are clopen. Only $c$ can move in $L$, and it moves within $V$, so
all prescribed inclusions hold. Yet $g^{-1}[K]$ contains $b\notin W$,
which excludes the inverse from a fixed neighbourhood of the identity. $\blacksquare$
