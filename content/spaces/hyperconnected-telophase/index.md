---
name: Hyperconnected extension of the telophase space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HyperconnectedTelophase.Space
  module: TopologyByExample.Spaces.HyperconnectedTelophase
forms:
  subject: the hyperconnected extension of the telophase space
---
## Definition

Start with the [telophase space](../telophase/index.md) $T$, the interval
$I=[0,1]$ with its right endpoint doubled. Let $J$ be the set of finite
subsets of $\mathbb N^I$, ordered by inclusion. For each $j\in J$ adjoin
a disjoint copy $H_j$ of $I$ and one point $b(x,j)$ for each $x\in T$.
Call $b(x,j)$ a *bridge* from $x$ to $H_j$.

A set $U$ is open if it satisfies the following conditions.

* The trace $U\cap T$ is open in $T$.
* For each $x\in U\cap T$ there is an $i\in J$ such that $b(x,j)\in U$
  whenever $j\supseteq i$.
* If $b(x,j)\in U$, then $x\in U$.
* If $U$ contains a bridge of index $j$ or meets $H_j$, then
  $H_k\subseteq U$ for every $k\supseteq j$.

These conditions are preserved by unions and finite intersections.
In the second condition one takes the union of finitely many indices.
Each $H_j$ has the indiscrete topology. Every open subset of $T$ is the
trace of an open set, obtained by adjoining the bridges over its points
and all the $H_j$.

## Description

Any two nonempty open sets contain a common $H_j$, giving
[hyperconnectedness](hyperconnected.md). The bridges allow injective
paths from the original space to the added intervals, even within
[arbitrarily small neighbourhoods](locally-injectively-path-connected.md).

Yet the two copies of the right endpoint
[cannot be joined by an injective path](injectively-path-connected.md).
For any one path a diagonal argument gives a neighbourhood of $T$ in
which that path visits only points of $T$. An injective path between the
doubled endpoints would therefore have to traverse part of the ordinary
interval twice.
