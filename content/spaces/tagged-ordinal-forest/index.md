---
name: Tagged forest of ordinal intervals under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedForest.Space
  module: TopologyByExample.Spaces.UpperChain.TaggedForest
forms:
  subject: the tagged forest under a Scott chain
---
## Definition

Let $K$ be the [extension of $\beta\mathbb N$ by countably many forests of ordinal intervals](../ordinal-forest-chain/index.md)
before the Scott chain is added. Give its underlying set a well-order
$\le$ of the least possible order type. Adjoin distinct tags $a_x,b_x$
for each $x\in K$ and a point $c_{xy}$ for every pair $x\le y$.
In the resulting space $L$ a set $U$ is open when

1. $U\cap K$ is open in $K$,
2. $a_x\in U$ implies $x\in U$, and
3. $c_{xy}\in U$ implies $a_x,b_y\in U$.

These conditions pass to arbitrary unions and finite intersections.
They give $K$ as an open subspace. The tags form a discrete subspace,
as do the comparison points $c_{xy}$.

Adjoin the disjoint [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$. The open subsets of $X=L\cup T$ are
$\varnothing$, the rays $R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$,
and the sets $V\cup T$ for $V$ open in $L$. In particular $L$ is
closed and $T$ is open, each with its given topology.

## Description

A comparison point records a single pair of tags. These pairs recover
the well-order and force the homeomorphisms of $X$ to fix $L$ pointwise.
The [compact-open topology makes the homeomorphism group a topological group](compact-open-homeo-group.md).
Every point of $L$ has a neighbourhood in $L$ containing only finitely many
points outside $K$. This is what allows [coherence](coherent.md) to
pass from $K$ to $L$.
