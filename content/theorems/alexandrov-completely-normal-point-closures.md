---
name: Complete normality of Alexandrov spaces via point closures
kind: general
concerns:
  properties: [alexandrov, completely-normal, hereditarily-connected]
status: lean
lean: TopologyByExample.completelyNormal_iff_specializes
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) is
[completely normal](../properties/completely-normal.md)
exactly when the specialisation relation
$x\le y$ given by $y\in\overline{\{x\}}$ is total on each point closure.

## Proof

Suppose $y,z$ in the closure of $x$ are incomparable. The singletons
$\{y\}$ and $\{z\}$ are separated, but every open neighbourhood of
either point contains $x$. This rules out complete normality.

Conversely, suppose each point closure is totally preordered and
$A,B$ are separated sets. Take their smallest open neighbourhoods,
which exist by the Alexandrov property. A point $x$ in their
intersection would lie below both some $y\in A$ and some $z\in B$.
Then $y\le z$ or $z\le y$, contradicting separation. Thus these
neighbourhoods are disjoint. $\blacksquare$
