---
name: Countable dispersion in a homogeneous space without closed points
kind: implication
hypotheses: [homogeneous, has-countable-dispersion-set, ~t1]
conclusion: countable
status: lean
lean: TopologyByExample.HomogeneousDispersion.countable
---
## Statement

Every uncountable [homogeneous](../properties/homogeneous.md)
space having a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [T₁](../properties/t1.md).

## Proof

Let $D$ be a countable set with totally disconnected complement.
Join two distinct points if one is in the closure of the other.
Each such pair is connected, so every edge meets $D$.

Take $a$ outside $D$. All neighbours of $a$ lie in $D$, so $a$
has countably many neighbours. By homogeneity every point has
countably many neighbours. If any edge exists, homogeneity also
gives each point at least one neighbour. Then $D$ together with the
neighbours of points of $D$ covers the whole space, contradicting
uncountability. Thus every singleton is closed. $\blacksquare$
