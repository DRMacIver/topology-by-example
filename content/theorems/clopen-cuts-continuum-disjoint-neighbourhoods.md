---
name: Discrete clopen neighbourhoods for continuum many points of a nowhere dense set
kind: general
concerns: {properties: [p-space, t1, collectionwise-normal]}
status: lean
lean: TopologyByExample.ColourGraph.ClopenOnNowhereDense.discrete_labels
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) in which every nowhere dense set has a
clopen neighbourhood in each of its open neighbourhoods. Let
$E\subseteq D$ be nowhere dense with $|E|\le\mathfrak c$. Given
an open neighbourhood $H_x$ of each $x\in E$ one can choose
pairwise disjoint clopen neighbourhoods $C_x\subseteq H_x$
which are locally finite in $D$.

## Proof

Code the points of $E$ by distinct binary sequences.
Every subset of $E$ is closed, as it has a clopen neighbourhood
missing any given exterior point. For each coordinate take a
clopen set containing the points with bit 1 and missing the
points with bit 0. Membership in these clopens now gives a
binary code to every point of $D$. The sets of equal code form
an open partition by the P-space property.

Within the piece of each $x\in E$, take a clopen neighbourhood
of $x$ inside $H_x$. This is possible since the singleton is
nowhere dense. Different points of $E$ belong to different
pieces and each piece is open, giving local finiteness. $\blacksquare$
