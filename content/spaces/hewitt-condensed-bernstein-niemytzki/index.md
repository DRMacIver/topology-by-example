---
name: Hewitt's condensed Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittCondensedBernsteinNiemytzki.Space
  module: TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
forms:
  subject: Hewitt's condensed Bernstein–Niemytzki corkscrew
---
## Definition

Let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), constructed from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ glued along alternating Bernstein subsets $H, K \subseteq N$ of the $x$-axis together with two ends $a^-$ and $a^+$. Call the remaining points of $T$ its *ordinary points*; each ordinary point is determined by a normalised integer level $k \in \mathbb{Z}$ and a coordinate $y \in N$, and for each $n \in \mathbb{Z}$ write $q_n : N \to T$ for the $n$-th level chart.

Take a copy $T_i$ of $T$ for each real number $i \in \mathbb{R}$, and let $X$ be the disjoint union of the sets of ordinary points of all copies $T_i$, identified with $\mathbb{R} \times \mathbb{Z} \times N$. Since $|N| = \mathfrak{c}$ and $|\mathbb{Z}| = \aleph_0$, both $X$ and $X \times X$ have cardinality $\mathfrak{c} = |\mathbb{R}|$; fix a bijection $\Gamma : \mathbb{R} \to X \times X$.

For each $i \in \mathbb{R}$, define $c_i : T \to X$ by mapping each ordinary point $(k, y)$ to $(i, k, y) \in X$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Give $X$ the final topology induced by the family $\{c_i : i \in \mathbb{R}\}$, so that $U \subseteq X$ is open if and only if $c_i^{-1}(U)$ is open in $T$ for every $i \in \mathbb{R}$.

## Description

Hewitt's condensed Bernstein–Niemytzki corkscrew is [Hausdorff](t2.md), [regular](regular.md), [strongly connected](strongly-connected.md), [locally path connected](locally-path-connected.md), and [countably metacompact](countably-metacompact.md). Because it is nontrivial and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), hence not completely regular (as [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)).

Since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), the space is both injectively path connected and locally injectively path connected. Because [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md), it is not biconnected.
