---
name: Iterated hairy colimit of the long circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyLongCircle.Space
  module: TopologyByExample.Spaces.HairyLongCircle
forms:
  subject: the iterated hairy colimit of the long circle
---
## Definition

Start with the [long circle](../long-circle/index.md) $Y_0 = M^*$ and iterate the hairy extension
with unit-interval hairs $([0, 1], 0)$ $\omega$ times: at each stage $Y_{n+1} = H(Y_n, [0, 1], 0)$,
attach a copy of $[0, 1]$ at every point $y \in Y_n$ so that each punctured hair
$\{y\} \times (0, 1]$ is open and a basic neighbourhood of $(y, 0)$ combines a neighbourhood of $0$
in its own hair with all full hairs over a punctured neighbourhood of $y$ in $Y_n$. The
**iterated hairy colimit of the long circle** is the direct limit $X = \varinjlim_n Y_n$.

## Description

Each stage $Y_n$ is compact Hausdorff, completely normal, locally connected, and arc connected, and
sits inside $Y_{n+1}$ as a closed nowhere-dense retract. Consequently $X$ is $\sigma$-compact,
meagre, completely normal, locally connected, and arc connected of cardinality $\mathfrak{c}$.
Because the uncountable base $Y_0$ spawns continuum-many disjoint open hairs at stage $1$, $X$ fails
the countable chain condition; because $Y_0$ embeds as a closed retract, $X$ is neither countably
tight nor locally path connected.
