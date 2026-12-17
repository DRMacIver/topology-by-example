---
name: Hewitt condensation of the complete arc space over Rudin’s Dowker space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittCondensedRudinArc
  module: TopologyByExample.Spaces.HewittCondensedRudinArc
forms:
  subject: the Hewitt condensation of the complete arc space over Rudin’s Dowker space
---
## Definition

Let $B$ be the [complete arc space over Rudin’s Dowker space](../rudin-arc-space/index.md), and let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), built from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ glued along alternating Bernstein subsets of the $x$-axis together with two ideal ends $a^-$ and $a^+$. Call the remaining points of $T$ its *ordinary points*; each ordinary point is given by a normalised integer level $k \in \mathbb{Z}$ and a coordinate $y \in N$, and for each $n \in \mathbb{Z}$ write $q_n : N \to T$ for the $n$-th level chart.

Let $\Lambda = B \sqcup \mathbb{R}$, and define the underlying set
$$
X = B \sqcup (\Lambda \times \mathbb{Z} \times N).
$$
Write $\iota : B \to X$ for the inclusion of the first summand. Because $|N| = \mathfrak{c}$, $|\mathbb{Z}| = \aleph_0$, and $|\Lambda| \ge \mathfrak{c}$, both $X$ and $X \times X$ have cardinality $|\Lambda|$; fix a bijection $\Gamma : \Lambda \to X \times X$.

For each $i \in \Lambda$, define $c_i : T \to X$ by sending each ordinary point $(k, y)$ of $T$ to $(i, k, y) \in \Lambda \times \mathbb{Z} \times N$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_i : i \in \Lambda\}$, so that $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in \Lambda$.

## Description

This space is [Hausdorff](t2.md), [regular](regular.md), [strongly connected](strongly-connected.md), and [locally path connected](locally-path-connected.md), yet [not countably metacompact](countably-metacompact.md). Because it [has at least two points](subsingleton.md) and is strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), hence not completely regular (as [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)).

Since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), the space is both injectively path connected and locally injectively path connected. Because [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md), it is not biconnected.
