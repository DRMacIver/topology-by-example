---
name: The ordinal interval with a split endpoint and isolated leaves
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitOrdinal.Space
  module: TopologyByExample.Spaces.SplitOrdinal
forms:
  subject: the ordinal interval with a split endpoint and isolated leaves
---
## Definition

Let $K$ be the [closed ordinal interval](../omega-one-plus-one/index.md)
$[0,\omega_1]$. Keep the countable ordinals, replace $\omega_1$ by two
points $p_0,p_1$, and add isolated points $(i,t,r)$, called leaves,
for $i=0,1$, $t\in K$ and $r\in\mathbb R$. Project onto $K$ by fixing
the countable ordinals and sending $p_i$ to $\omega_1$ and $(i,t,r)$
to $t$. Side $i$ consists of $p_i$ and all leaves with first coordinate $i$.

For a countable ordinal take as basic neighbourhoods the inverse images
of its open neighbourhoods in $K$, with finitely many leaves removed.
At $p_i$ take the inverse images of open neighbourhoods of $\omega_1$,
intersect them with side $i$ and again allow the removal of finitely
many leaves.

## Description

The leaves form a dense set of isolated points. Each row above a
fixed coordinate on one side is uncountable, giving the
[almost P property](almost-p-space.md). Compactness of $K$ makes
the space [H-closed](h-closed.md), although the two poles
[have no neighbourhoods with disjoint closures](urysohn.md).
