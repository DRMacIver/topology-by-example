---
name: Limiting arcs point towards a fixed root on a dense set
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.dense_radial
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md) second-countable
Hausdorff [Baire space](../properties/baire.md) without a
[circle](../spaces/circle/index.md). Write $D(x)$ for the
[limiting set](contractible-limiting-arcs.md) of the arcs $[x,y]$ as
$y$ approaches $x$.
For each $o\in X$ the set of $x$ for which $D(x)\subseteq[x,o]$ is dense.

## Proof

Fix a countable base. For each basic open set $V$, the set
$C_V=\{x\in X\mid [x,o]\cap V=\emptyset\}$ is closed by
[lower semicontinuity](no-circle-arc-hit.md). The boundary of each $C_V$
is nowhere dense. The points $x$ off all these boundaries form a dense set.

Fix such an $x$. For any $z\notin[x,o]$ choose a basic open neighbourhood
$V$ of $z$ disjoint from the compact arc $[x,o]$. Then $x$ is interior to
$C_V$. For $y$ in this interior,
$$
 [x,y]\subseteq[x,o]\cup[o,y]\subseteq X\setminus V
$$
since the union contains a path between the endpoints. Thus $z\notin D(x)$.
$\blacksquare$
