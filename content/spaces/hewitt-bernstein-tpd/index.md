---
name: Hewitt's condensed Bernstein TPD corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittBernsteinTPD.Space
  module: TopologyByExample.Spaces.HewittBernsteinTPD
forms:
  subject: Hewitt's condensed Bernstein TPD corkscrew
---
## Definition

Let $B \subseteq \mathbb{R}^2$ be the [Bernstein connected set](../bernstein-connected-set/index.md), which meets every nondegenerate closed connected subset of the plane and whose complement does the same, so that $B$ is dense, connected, locally connected, and totally path disconnected. Let $L$ be the subspace of the [Niemytzki plane](../niemytzki-plane/index.md) consisting of the $x$-axis $\mathbb{R} \times \{0\}$ together with $B \cap (\mathbb{R} \times (0, \infty))$. Thus points of $L$ in the open upper half-plane carry the Euclidean subspace topology from $B$, while a basic neighbourhood of a point $(x, 0)$ on the axis consists of $\{(x, 0)\}$ together with the intersection of $B$ with an open Euclidean disc tangent to the $x$-axis at $(x, 0)$.

Partition $\mathbb{R}$ into a Bernstein set $E$ and its complement $\mathbb{R} \setminus E$, and set $H = E \times \{0\}$ and $K = (\mathbb{R} \setminus E) \times \{0\}$ inside $L$. Form a two-ended corkscrew $T$ from integer-indexed copies of $L$ by identifying $(2m, y)$ with $(2m + 1, y)$ for $y \in H$ and $(2m - 1, y)$ with $(2m, y)$ for $y \in K$, and adjoining two ideal ends $a^-$ and $a^+$ whose basic neighbourhoods are the downward and upward tails of levels, respectively. Call the points of $T \setminus \{a^-, a^+\}$ its *ordinary points*; each ordinary point is determined by a normalised integer level $k \in \mathbb{Z}$ and a coordinate $y \in L$, and for each $n \in \mathbb{Z}$ write $q_n : L \to T$ for the $n$-th level chart.

Take a copy $T_i$ of $T$ for each real number $i \in \mathbb{R}$, and let $X$ be the disjoint union of the sets of ordinary points of all copies $T_i$, identified with $\mathbb{R} \times \mathbb{Z} \times L$. Since $|L| = \mathfrak{c}$ and $|\mathbb{Z}| = \aleph_0$, both $X$ and $X \times X$ have cardinality $\mathfrak{c} = |\mathbb{R}|$; fix a bijection $\Gamma : \mathbb{R} \to X \times X$.

For each $i \in \mathbb{R}$, define $c_i : T \to X$ by mapping each ordinary point $(k, y)$ to $(i, k, y) \in X$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Give $X$ the final topology induced by the family $\{c_i : i \in \mathbb{R}\}$, so that $U \subseteq X$ is open if and only if $c_i^{-1}(U)$ is open in $T$ for every $i \in \mathbb{R}$.

## Description

Hewitt's condensed Bernstein TPD corkscrew is [regular](regular.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), [totally path disconnected](totally-path-disconnected.md), [countably metacompact](countably-metacompact.md), and [nontrivial](subsingleton.md). Because [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md) and [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), it is Urysohn and Hausdorff.

Being nontrivial and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), hence not completely regular (as [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md)). Because it is nontrivial, Hausdorff, and locally connected, it is not biconnected (since [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)). Being nontrivial and totally path disconnected, it is not path connected (as [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and being connected and nontrivial, it is not locally path connected (as [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)).
