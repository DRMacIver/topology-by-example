---
name: Tychonoff corkscrew
aliases: [Tychonoff's corkscrew]
cross_ids:
  steen-seebach: [90]
  pi-base: S000088
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TychonoffCorkscrew.Space
  module: TopologyByExample.Spaces.TychonoffCorkscrew
forms:
  subject: the Tychonoff corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 90, pp. 109–111'}
  - {source: pi-base, locator: S000088}
---
## Definition

Let $P = ([0, \omega_1] \times [0, \omega]) \setminus \{(\omega_1, \omega)\}$ be the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md), with *top edge* $H = [0, \omega_1) \times \{\omega\}$ and *right edge* $K = \{\omega_1\} \times \mathbb{N}$.

First form an unglued auxiliary space $Z$ from disjoint copies $P_n = \{n\} \times P$ indexed by $n \in \mathbb{Z}$ together with two additional points $a^-$ and $a^+$ (the *ends*, or *ideal points*). A subset $U \subseteq Z$ is open if $U \cap P_n$ is open in $P_n$ for every $n \in \mathbb{Z}$, $a^+ \in U$ implies $\bigcup_{n \ge N} P_n \subseteq U$ for some $N \in \mathbb{Z}$, and $a^- \in U$ implies $\bigcup_{n \le N} P_n \subseteq U$ for some $N \in \mathbb{Z}$. This collection contains $\emptyset$ and $Z$, is closed under arbitrary unions, and is closed under finite intersections by taking the maximum of upper tail indices and the minimum of lower tail indices, so it defines a topology on $Z$.

Now identify edges of adjacent copies in $Z$ as follows: for each integer $n$, identify $(2n, y) \in P_{2n}$ with $(2n + 1, y) \in P_{2n+1}$ for every $y \in H$ (gluing along top edges), and identify $(2n - 1, y) \in P_{2n-1}$ with $(2n, y) \in P_{2n}$ for every $y \in K$ (gluing along right edges). Since $H$ and $K$ are disjoint, each equivalence class has size $1$ or $2$, and $a^-$ and $a^+$ are identified with no other points. The **Tychonoff corkscrew** is the resulting quotient space $X$ with the quotient topology induced by the quotient map $q : Z \to X$.

We still write $a^-$ and $a^+$ for $q(a^-)$ and $q(a^+)$. For each $n \in \mathbb{Z}$, write $q_n : P \to X$ for the canonical map $y \mapsto q(n, y)$, and call the image $q_n(P)$ the $n$-th *plank quadrant*. Geometrically, four consecutive planks form the four quadrants of one turn of a corkscrew around the deleted corner, with inner sides alternating between top and right edges; neighbourhoods of $a^-$ and $a^+$ defined by tails of full turns coincide with those defined by tails of individual quadrants.

## Description

The Tychonoff corkscrew is a [regular](regular.md) and [scattered](scattered.md) space (hence [Hausdorff](../../theorems/urysohn-implies-t2.md), via [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)) that is [not functionally Hausdorff](functionally-hausdorff.md), and therefore [not completely regular](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md): every continuous map from $X$ to a metric space [takes the same value at both ends](results/ideal-values.md).

It is [pseudocompact](pseudocompact.md) and [countably metacompact](countably-metacompact.md), and has [cardinality $\aleph_1$](results/cardinality.md). Each [plank quadrant is a closed embedded copy of the deleted Tychonoff plank](results/closed-plank.md), whose [right edge is a closed discrete copy of $\mathbb{N}$](results/right-edge.md); through this closed copy of the deleted plank, the corkscrew is [not countably paracompact](countably-paracompact.md), [not metacompact](metacompact.md), and [not first countable](first-countable.md), and it fails the [countable chain condition](countable-chain-condition.md).
