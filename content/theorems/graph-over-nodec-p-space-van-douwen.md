---
name: A discrete kernel theorem for graphs over crowded nodec P-spaces
kind: general
concerns: {properties: [van-douwen-d-space, p-space, baire, nodec, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.dspace
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) with no
[isolated points](../properties/has-isolated-point.md) and
[every nowhere dense set closed](../properties/nodec.md). Let $Y$ be
[second countable](../properties/second-countable.md). Every subspace
$X\subseteq D\times Y$ on which the first projection is injective is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

The space $D$ is an [almost P-space](p-space-implies-almost-p-space.md),
so it is [Baire](nodec-almost-p-space-imply-baire.md).

Given a neighbourhood assignment $N(x)$, well order $X$. Select a
point if it has not been covered by neighbourhoods of earlier
selected points. The resulting set $S$ has $\bigcup_{x\in S}N(x)=X$.
In each nonempty subset of $S$ the first point $x$ is the only
member inside $N(x)$.

Fix a countable base $(K_n)$ of $Y$. For each $n$ take the selected
points $x$ admitting an open rectangle $H\times K_n$ about $x$
whose trace lies inside $N(x)$. Write $B_n$ for their horizontal
projections. These projections are nowhere dense. Otherwise, in
a nonempty open set where $B_n$ is dense take the first selected
point of this group projecting into it. Its rectangle shows that
its projection is isolated in $B_n$ inside this open set, forcing
an isolated point of $D$ since singletons are closed.

All $B_n$ are closed. Their union is closed by the P-space property
and nowhere dense by Baire. The projection of every subset of $S$
lies in this union and is therefore closed. Pulling back along
the continuous injective projection shows that $S$ and all its
subsets are closed. Thus $S$ is a closed discrete kernel. $\blacksquare$
