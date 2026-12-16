---
name: Scott's modified Arens square
aliases: [modified Arens square]
cross_ids:
  pi-base: S000080
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ScottArensSquare.isArensSet.left_mem⟩⟩"}
lean:
  type: TopologyByExample.ScottArensSquare
  module: TopologyByExample.Spaces.DomainTheory.Bundle01
---
## Definition

Let $Q = \mathbb{Q} \cap (0, 1)$. Fix a bijection $q \mapsto p_q$ from $Q$ onto the set of prime
numbers, and for $q \in Q$ let $Q_q$ be the set of $r \in Q$ whose denominator in lowest terms has
least prime factor $p_q$. Every $r \in Q$ has denominator at least $2$, so the sets $Q_q$ partition
$Q$. Each $Q_q$ is dense in $(0, 1)$: for $n$ not divisible by $p = p_q$ and $k \ge 1$, the
fraction $n / p^k$ is in lowest terms, and every interval of length greater than $2/p^k$ contains
two consecutive fractions $n/p^k$ and $(n + 1)/p^k$, at least one of which has numerator not
divisible by $p$.

The points of the space $X$ are the *corners* $L = (0, 0)$ and $R = (1, 0)$ and the points
$(q, r)$ with $q \in Q$ and $r \in Q_q$. Let $M$ be the set of these points with $q = \tfrac12$ and
$S$ the set of the others. For a point $p$ we write $p_x$ and $p_y$ for its coordinates, and call
$p_y$ its *height*. Distinct points of $S \cup M$ have distinct heights, since the sets $Q_q$ are
disjoint. For $\varepsilon > 0$ define

- for $s \in S$: $U_\varepsilon(s) = \{p \in S : |p_x - s_x| < \varepsilon,\ |p_y - s_y| < \varepsilon\}$;
- $U_\varepsilon(L) = \{L\} \cup \{p \in S : p_x < \tfrac14,\ p_y < \varepsilon\}$;
- $U_\varepsilon(R) = \{R\} \cup \{p \in S : p_x > \tfrac34,\ p_y < \varepsilon\}$;
- for $m \in M$: $U_\varepsilon(m) = \{p \in S \cup M : \tfrac14 < p_x < \tfrac34,\ |p_y - m_y| < \varepsilon\}$,
  a horizontal strip around $m$.

A set $U \subseteq X$ is open if it contains some $U_\varepsilon(p)$ for each of its points $p$.
These sets form a topology, and each $U_\varepsilon(p)$ is open: every point $q$ of
$U_\varepsilon(p)$ has some $U_\delta(q) \subseteq U_\varepsilon(p)$ (for a point $q$ of $S$ take
$\delta$ at most the distance from $q$ to the edges of $U_\varepsilon(p)$, and for a point $q$ of
$M$ in a strip $U_\varepsilon(m)$ take $\delta = \varepsilon - |q_y - m_y|$). So the sets
$U_\varepsilon(p)$, $\varepsilon > 0$, form a neighbourhood base at $p$.

## Description

The space is defined like the [Arens square](../arens-square/index.md), with the same kinds of
neighbourhoods, but its points off the axis are chosen so that no two of them have the same
height. It is [countable](countable.md) and [second countable](second-countable.md). It is
[Urysohn](urysohn.md): points at different heights are separated by neighbourhoods inside
disjoint closed horizontal bands. Since
[Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md),
[Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md) and
[T₁ spaces are T₀](../../theorems/t1-implies-t0.md), it is also Hausdorff, T₁ and T₀. But
[every continuous real function takes the same value at the two corners](results/corners-identified.md),
so it is [not functionally Hausdorff](functionally-hausdorff.md). So a countable second countable
Urysohn space need not be functionally Hausdorff. Being T₀, it is not completely regular, since
[completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md),
but it is [semiregular](semiregular.md). It is [totally disconnected](totally-disconnected.md) but not
totally separated, since
[totally separated spaces are functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md).
It [has no isolated point](has-isolated-point.md), so, being countable and T₁, it is
[not of second category](../../theorems/countable-t1-second-category-implies-isolated-point.md).
It is [not pseudocompact](pseudocompact.md).
