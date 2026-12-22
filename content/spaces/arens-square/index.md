---
name: Arens square
aliases: []
cross_ids:
  steen-seebach: [80]
  pi-base: S000072
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.ArensSquare.not_t25Space)"}
lean:
  type: TopologyByExample.ArensSquare
  module: TopologyByExample.Spaces.SparseTwin007
forms:
  subject: the Arens square
---
## Definition

Let $S$ be the set of points $(a, b)$ of the open unit square $(0, 1)^2$ with both coordinates
rational and $a \ne \tfrac12$, and let $M$ be the set of points $(\tfrac12, r\sqrt2)$ with $r$
rational and $0 < r\sqrt2 < 1$. The points of the space $X$ are those of $S$ and $M$ and the two
*corners* $L = (0, 0)$ and $R = (1, 0)$. For a point $p$ we write $p_x$ and $p_y$ for its
coordinates, and call $p_y$ its *height*. For $\varepsilon > 0$ define

- for $s = (a, b) \in S$: $U_\varepsilon(s) = \{(c, d) \in S : |c - a| < \varepsilon,\ |d - b| < \varepsilon\}$;
- $U_\varepsilon(L) = \{L\} \cup \{(c, d) \in S : c < \tfrac14,\ d < \varepsilon\}$;
- $U_\varepsilon(R) = \{R\} \cup \{(c, d) \in S : c > \tfrac34,\ d < \varepsilon\}$;
- for $m = (\tfrac12, h) \in M$: $U_\varepsilon(m) = \{(c, d) \in S \cup M : \tfrac14 < c < \tfrac34,\ |d - h| < \varepsilon\}$,
  a horizontal strip around $m$.

A set $U \subseteq X$ is open if it contains some $U_\varepsilon(p)$ for each of its points $p$.
These sets form a topology, and each $U_\varepsilon(p)$ is open: every point $q$ of
$U_\varepsilon(p)$ has some $U_\delta(q) \subseteq U_\varepsilon(p)$ (for a point $q$ of $S$ take
$\delta$ at most the distance from $q$ to the edges of $U_\varepsilon(p)$, and for a point $q$ of
$M$ in a strip $U_\varepsilon(m)$ take $\delta = \varepsilon - |q_y - m_y|$). So the sets
$U_\varepsilon(p)$, $\varepsilon > 0$, form a neighbourhood base at $p$. The points of $S$ thus
carry their Euclidean neighbourhoods, $L$ is approached through the points of $S$ with $x < \tfrac14$
near the bottom edge and $R$ through those with $x > \tfrac34$, and the points of $M$ have
neighbourhoods reaching across the middle half of the square.

## Description

The space is [countable](countable.md) and [second countable](second-countable.md), and it is
[Hausdorff](t2.md). But it is [not Urysohn](urysohn.md): the two rational points
$(\tfrac13, \tfrac12)$ and $(\tfrac23, \tfrac12)$
[have no neighbourhoods with disjoint closures](results/closures-meet.md), since every horizontal
strip around a point of $M$ near height $\tfrac12$ crosses both of their neighbourhoods. Moreover
[every continuous real function takes the same value at the two corners](results/corners-identified.md).
Since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and
[functionally Hausdorff spaces are Urysohn](../../theorems/functionally-hausdorff-implies-urysohn.md),
it is neither regular nor functionally Hausdorff; but it is [semiregular](semiregular.md). It is
[totally disconnected](totally-disconnected.md), but not totally separated, since
[totally separated spaces are Urysohn](../../theorems/totally-separated-implies-urysohn.md).
It [has no isolated point](has-isolated-point.md), so, being countable and T₁, it is
[not of second category](../../theorems/countable-t1-second-category-implies-isolated-point.md).
It is [not pseudocompact](pseudocompact.md).
