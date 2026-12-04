---
name: Split-origin Hewitt condensed Bernstein TPD corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitOriginHewittBernsteinTPD.Space
  module: TopologyByExample.Spaces.SplitOriginHewittBernsteinTPD
forms:
  subject: the split-origin Hewitt condensed Bernstein TPD corkscrew
---
## Definition

Let $H$ be [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/index.md), with underlying set $\mathbb{R} \times \mathbb{Z} \times L$ and corkscrew maps $c_i : T \to H$ ($i \in \mathbb{R}$), where $L = (\mathbb{R} \times \{0\}) \cup (B \cap (\mathbb{R} \times (0, \infty)))$ carries the subspace topology from the [Niemytzki plane](../niemytzki-plane/index.md), $B$ is the [Bernstein connected set](../bernstein-connected-set/index.md), and $q_n : L \to T$ is the $n$-th level chart. Write $\varphi : L \to H$ for $y \mapsto c_0(q_0(y))$ and fix an interior point $b_0 = (x_0, y_0) \in B$ with $y_0 > 1$. Set $p_0 = \varphi(b_0) = (0, 0, b_0) \in H$, and let $H' = H \setminus \{p_0\}$ with the subspace topology from $H$.

For each $\varepsilon > 0$, define the open quadrant subsets of $H'$:
$$Q^+(\varepsilon) = \{\varphi(x, y) : (x, y) \in L,\; x_0 < x < x_0 + \varepsilon,\; y_0 < y < y_0 + \varepsilon\},$$
$$Q^-(\varepsilon) = \{\varphi(x, y) : (x, y) \in L,\; x_0 < x < x_0 + \varepsilon,\; y_0 - \varepsilon < y < y_0\}.$$
Both subsets avoid $p_0$ because $x > x_0$ throughout.

The **split-origin Hewitt condensed Bernstein TPD corkscrew** is the set $Y = H' \sqcup \{p^+, p^-\}$ obtained by replacing $p_0$ with two new points $p^+$ and $p^-$. A subset $U \subseteq Y$ is open if:
1. $U \cap H'$ is open in $H'$;
2. whenever $p^+ \in U$, there exists $\varepsilon \in (0, 1/2]$ such that $Q^+(\varepsilon) \subseteq U \cap H'$;
3. whenever $p^- \in U$, there exists $\varepsilon \in (0, 1/2]$ such that $Q^-(\varepsilon) \subseteq U \cap H'$.

This collection contains $\emptyset$ and $Y$, is closed under arbitrary unions, and is closed under finite intersections by taking the minimum of the parameters $\varepsilon$, so it defines a topology on $Y$. In this topology, $H'$ is an open subspace of $Y$.

## Description

The split-origin Hewitt condensed Bernstein TPD corkscrew is [Hausdorff](t2.md), [not Urysohn](urysohn.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), [totally path disconnected](totally-path-disconnected.md), and [countably metacompact](countably-metacompact.md). Since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), [functionally Hausdorff spaces are Urysohn](../../theorems/functionally-hausdorff-implies-urysohn.md), and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md), it is neither regular nor functionally Hausdorff.

Because [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), it is connected, and because [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md), it is not biconnected. Being nontrivial and totally path disconnected, it is not path connected (as [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and being connected and nontrivial, it is not locally path connected (as [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)).
