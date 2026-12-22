---
name: Totally path disconnected
aliases: [totally pathwise disconnected]
cross_ids:
  steen-seebach: totally-path-disconnected
  pi-base: P000046
lean: TopologyByExample.TotallyPathDisconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.totallyPathDisconnectedSpace_iff]
forms:
  adjective: totally path disconnected
  predicate: is totally path disconnected
  negation: is not totally path disconnected
  plural: are totally path disconnected
  plural_negation: are not totally path disconnected
---
## Definition

A *path* in a space $X$ from $x$ to $y$ is a continuous map
$\gamma : [0, 1] \to X$ with $\gamma(0) = x$ and $\gamma(1) = y$; the points $x$
and $y$ are then *joined* by $\gamma$. A space $X$ is
**totally path disconnected** if any two points of $X$ joined by a path are
equal.

Equivalently, every path in $X$ is constant. If $\gamma$ is a path and
$t \in [0, 1]$, the map $s \mapsto \gamma(st)$ is a path from $\gamma(0)$ to
$\gamma(t)$, so $\gamma(t) = \gamma(0)$. Conversely, a constant path from $x$ to
$y$ has $x = \gamma(0) = \gamma(1) = y$.

## Motivation

Total path disconnectedness is the path analogue of
[total disconnectedness](totally-disconnected.md), capturing spaces in which no
two distinct points can be joined by a continuous path. It is strictly weaker
than total disconnectedness, since a [connected](connected.md) space can still
admit only constant paths, and it separates the absence of non-trivial paths
from the absence of non-trivial connected subsets.

## Conventions

- This property is also called *totally pathwise disconnected*.
