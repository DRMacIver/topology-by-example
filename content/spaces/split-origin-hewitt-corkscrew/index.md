---
name: Split-origin Hewitt condensed Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitOriginHewittCorkscrew.Space
  module: TopologyByExample.Spaces.SplitOriginHewittCorkscrew
forms:
  subject: the split-origin Hewitt condensed Bernstein–Niemytzki corkscrew
---
## Definition

Let $H$ be [Hewitt's condensed Bernstein–Niemytzki corkscrew](../hewitt-condensed-bernstein-niemytzki/index.md), with underlying set $\mathbb{R} \times \mathbb{Z} \times N$ and corkscrew maps $c_i : T \to H$ ($i \in \mathbb{R}$), where $N$ is the [Niemytzki plane](../niemytzki-plane/index.md) and $q_n : N \to T$ is the $n$-th level chart. Write $\varphi : N \to H$ for $y \mapsto c_0(q_0(y))$ and fix the interior point $p_0 = \varphi(0, 2) = (0, 0, (0, 2)) \in H$. Let $H' = H \setminus \{p_0\}$ with the subspace topology from $H$.

For each $\varepsilon > 0$, define the open quadrant subsets of $H'$:
$$Q^+(\varepsilon) = \{\varphi(x, y) : 0 < x < \varepsilon,\; 2 < y < 2 + \varepsilon\}, \qquad Q^-(\varepsilon) = \{\varphi(x, y) : 0 < x < \varepsilon,\; 2 - \varepsilon < y < 2\}.$$
Both subsets avoid $p_0$ because $x > 0$ throughout.

The **split-origin Hewitt condensed Bernstein–Niemytzki corkscrew** is the set $Y = H' \sqcup \{p^+, p^-\}$ obtained by replacing $p_0$ with two new points $p^+$ and $p^-$. A subset $U \subseteq Y$ is open if:
1. $U \cap H'$ is open in $H'$;
2. whenever $p^+ \in U$, there exists $\varepsilon \in (0, 1/2]$ such that $Q^+(\varepsilon) \subseteq U \cap H'$;
3. whenever $p^- \in U$, there exists $\varepsilon \in (0, 1/2]$ such that $Q^-(\varepsilon) \subseteq U \cap H'$.

This collection contains $\emptyset$ and $Y$, is closed under arbitrary unions, and is closed under finite intersections by taking the minimum of the parameters $\varepsilon$, so it defines a topology on $Y$. In this topology, $H'$ is an open subspace of $Y$.

## Description

The split-origin Hewitt condensed Bernstein–Niemytzki corkscrew is [Hausdorff](t2.md), [not Urysohn](urysohn.md), [strongly connected](strongly-connected.md), [locally path connected](locally-path-connected.md), and [countably metacompact](countably-metacompact.md). Since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), [functionally Hausdorff spaces are Urysohn](../../theorems/functionally-hausdorff-implies-urysohn.md), and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md), it is neither regular nor functionally Hausdorff.

Because [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), it is both injectively path connected and locally injectively path connected. Since [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md), it is not biconnected.
