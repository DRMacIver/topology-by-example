---
name: Simplified Arens square
aliases: []
cross_ids:
  steen-seebach: [81]
  pi-base: S000073
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.SimplifiedArensSquare.left⟩"}
lean:
  type: TopologyByExample.SimplifiedArensSquare
  module: TopologyByExample.Spaces.SimplifiedArensSquare
---
## Definition

Let $S = (0, 1)^2$ be the open unit square. The points of the space $X$ are those of $S$ and the
two *corners* $L = (0, 0)$ and $R = (1, 0)$. For a point $p$ we write $p_x$ and $p_y$ for its
coordinates. For $\varepsilon > 0$ define

- for $s \in S$: $U_\varepsilon(s) = \{p \in S : |p_x - s_x| < \varepsilon,\ |p_y - s_y| < \varepsilon\}$;
- $U_\varepsilon(L) = \{L\} \cup \{p \in S : p_x < \tfrac12,\ p_y < \varepsilon\}$;
- $U_\varepsilon(R) = \{R\} \cup \{p \in S : p_x > \tfrac12,\ p_y < \varepsilon\}$.

A set $U \subseteq X$ is open if it contains some $U_\varepsilon(p)$ for each of its points $p$.
These sets form a topology, and each $U_\varepsilon(p)$ is open, since each of its points $q \in S$
has a small square $U_\delta(q)$ inside it. So the sets $U_\varepsilon(p)$, $\varepsilon > 0$,
form a neighbourhood base at $p$: the points of $S$ have their Euclidean neighbourhoods, and the
corner $L$ is approached through the points of $S$ with $p_x < \tfrac12$ near the bottom edge, and $R$ through those with $p_x > \tfrac12$.

The topology is coarser than the Euclidean topology on the set $X \subseteq \mathbb{R}^2$: each
$U_\varepsilon(p)$ contains all points of $X$ within Euclidean distance $\min(\varepsilon, \tfrac12)$
of $p$ when $p$ is a corner, and within $\min(\varepsilon, p_y)$ of $p$ when $p \in S$.

## Description

The space is [Hausdorff](t2.md) but [not Urysohn](urysohn.md): the closures of any neighbourhoods
of the two corners [meet](results/corner-closures-meet.md), in the points $(\tfrac12, y)$ with $y$
small, and so [every continuous map from it to a Urysohn space takes the same value at the two
corners](results/maps-to-urysohn-identify-corners.md). It is nevertheless
[semiregular](semiregular.md), [second countable](second-countable.md) and
[σ-compact](sigma-compact.md). Since its topology is coarser than the Euclidean one, it is
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md). It is
[of second category](second-category.md). It is [not pseudocompact](pseudocompact.md).
