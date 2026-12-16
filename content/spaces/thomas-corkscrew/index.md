---
name: Thomas corkscrew
aliases: ["Thomas's corkscrew"]
cross_ids:
  steen-seebach: [94]
  pi-base: S000092
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThomasCorkscrew.Space
  module: TopologyByExample.Spaces.General.Bundle20
forms:
  subject: the Thomas corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 94, pp. 113–114'}
  - {source: pi-base, locator: S000092}
---
## Definition

Let $P = ((\mathbb{R} \cup \{\infty\}) \times [0, \omega]) \setminus \{(\infty, \omega)\}$ be the [Thomas plank](../thomas-plank/index.md), with *top edge* $H = \mathbb{R} \times \{\omega\}$ and *right edge* $K = \{\infty\} \times \mathbb{N}$ (where $\mathbb{R} \cup \{\infty\}$ is the Fort space on $\mathbb{R}$ and $[0, \omega] = \mathbb{N} \cup \{\omega\}$ has every natural number isolated and cofinite neighbourhoods at $\omega$).

First form an unglued auxiliary space $Z$ from disjoint copies $P_n = \{n\} \times P$ indexed by $n \in \mathbb{Z}$ together with two additional points $a^-$ and $a^+$ (the *ends*, or *ideal points*). A subset $U \subseteq Z$ is open if $U \cap P_n$ is open in $P_n$ for every $n \in \mathbb{Z}$, $a^+ \in U$ implies $\bigcup_{n \ge N} P_n \subseteq U$ for some $N \in \mathbb{Z}$, and $a^- \in U$ implies $\bigcup_{n \le N} P_n \subseteq U$ for some $N \in \mathbb{Z}$. This collection contains $\emptyset$ and $Z$, is closed under arbitrary unions, and is closed under finite intersections (by taking the maximum of upper tail indices and the minimum of lower tail indices), so it defines a topology on $Z$.

Now identify edges of adjacent copies in $Z$ as follows: for each $n \in \mathbb{Z}$, identify $(2n, y) \in P_{2n}$ with $(2n + 1, y) \in P_{2n+1}$ for every $y \in H$ (gluing along top edges), and identify $(2n - 1, y) \in P_{2n-1}$ with $(2n, y) \in P_{2n}$ for every $y \in K$ (gluing along right edges). Since $H$ and $K$ are disjoint, each equivalence class has size $1$ or $2$, and $a^-$ and $a^+$ are identified with no other points. The **Thomas corkscrew** is the resulting quotient space $X$ with the quotient topology induced by the quotient map $q : Z \to X$.

Write $a^-$ and $a^+$ for $q(a^-)$ and $q(a^+)$. For each $n \in \mathbb{Z}$, write $q_n : P \to X$ for the map $y \mapsto q(n, y)$, and call its image $q_n(P)$ the $n$-th *plank quadrant*. Geometrically, four consecutive planks form the four quadrants of one turn of a corkscrew around the deleted corner, with inner sides alternating between top and right edges; the same gluing and end-neighbourhood scheme is used in the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md).

## Description

The Thomas corkscrew is [regular](regular.md), [scattered](scattered.md) and [metacompact](metacompact.md), with [cardinality $\mathfrak{c}$](cardinality-c.md). Because [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md), it is Hausdorff; yet it is [not functionally Hausdorff](functionally-hausdorff.md), because [every continuous map from $X$ to a metric space takes the same value at both ends](results/ideal-values.md), and therefore it is not completely regular (since [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md)).

Each [plank quadrant is a closed embedded copy of the Thomas plank](results/closed-plank.md). Through these quadrants, the corkscrew is [not countably paracompact](countably-paracompact.md), [not first countable](first-countable.md), [not pseudocompact](pseudocompact.md) and [does not satisfy the countable chain condition](countable-chain-condition.md).
