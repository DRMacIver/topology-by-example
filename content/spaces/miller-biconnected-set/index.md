---
name: Miller's biconnected set
aliases: []
cross_ids:
  steen-seebach: [131]
  pi-base: S000128
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.MillerBiconnectedSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.MillerBiconnectedSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.MillerBiconnectedSet
  module: TopologyByExample.Spaces.MillerBiconnectedSet
references:
  - {source: pi-base, locator: S000128}
  - {source: steen-seebach-2e, locator: "Example 131, pp. 148–150"}
forms:
  subject: Miller's biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Embed the [bucket-handle continuum](../bucket-handle/index.md) as a compact planar indecomposable continuum $K \subseteq \mathbb{R}^2$ whose intersection with $[0, 1] \times [-1, 1]$ is the literal vertical Cantor strip $C \times [-1, 1]$, where $C \subseteq [0, 1]$ is the middle-thirds Cantor set, joined above $y = 1$ by concentric polygonal arches centred at $x = 1/2$ and below $y = -1$ by polygonal arches in the disjoint intervals $[\frac{2}{3} \cdot 3^{-n}, 3^{-n}]$ together with a vertical segment at $x = 0$.

Fix a countable dense subset $\Delta_0 \subseteq K$. Call a closed connected subset $B \subseteq \mathbb{R}^2$ a *good separator* if $B$ is disjoint from $\Delta_0$ and $B \cap K$ separates $K$, meaning $K \setminus B$ is the union of two disjoint nonempty open subsets of $K$. Call a subset $\delta \subseteq \Delta_0$ a *good trace* if there exist $x \in C$ and real numbers $l < x < r$ and $-1 \le c < d \le 1$ such that every point of $K \cap ((l, r) \times (c, d))$ lies in the closure $\overline{\delta}$ in $K$. Because $\mathbb{R}^2$ is second countable and $\Delta_0$ is countable, there are at most $\mathfrak{c}$ good separators and at most $2^{\aleph_0} = \mathfrak{c}$ good traces. Under the continuum hypothesis $\mathfrak{c} = \aleph_1$, so we may enumerate all good separators as $(B_\alpha)_{\alpha < \omega_1}$ and all good traces as $(\delta_\alpha)_{\alpha < \omega_1}$.

A *local curve* for a subset $\delta \subseteq \Delta_0$ is a simple closed curve $J \subseteq \mathbb{R}^2$ formed by the graphs of two continuous functions $f < g$ on a closed interval $[a, b]$ with $a, b \notin C$, $C \cap [a, b] \ne \emptyset$, and $J \subseteq \mathbb{R} \times (-1, 1)$, closed by the vertical segments at $x = a$ and $x = b$, such that the sets $\{x \in C \cap [a, b] : (x, f(x)) \in \delta\}$ and $\{x \in C \cap [a, b] : (x, g(x)) \in \delta\}$ are dense in $C \cap [a, b]$. Every local curve separates $K$.

By transfinite recursion on $\alpha < \omega_1$, choose a point $p_\alpha \in B_\alpha \cap K$ and a local curve $J_\alpha$ for $\delta_\alpha$ such that:
1. $p_\alpha$ lies outside $J_\beta$ and outside the composant of $p_\beta$ in $K$ for every $\beta < \alpha$;
2. $J_\alpha$ is disjoint from $\{p_\beta : \beta \le \alpha\} \cup (\Delta_0 \setminus \delta_\alpha)$.

At each stage $\alpha < \omega_1$, the earlier objects form a countable family, so a Baire category argument on $C$ and on the composants of $K$ supplies $p_\alpha$, and uniform approximation of continuous graphs over a Cantor window avoiding a countable set supplies $J_\alpha$. **Miller's biconnected set** is
$$M = \Delta_0 \cup \{p_\alpha : \alpha < \omega_1\},$$
equipped with the subspace topology inherited from $K$ (equivalently, from $\mathbb{R}^2$).

## Description

Under the [continuum hypothesis](../../axioms/ch.md), Miller's biconnected set is a nontrivial planar subspace that is [metrizable](metrizable.md), [second countable](second-countable.md), and [biconnected](biconnected.md), yet [has no dispersion point](has-dispersion-point.md) and is [not completely metrizable](completely-metrizable.md).

Because it is metrizable, it is Hausdorff, [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md), and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md) (via [perfectly normal spaces are countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md)). Being biconnected and Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md) and [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md). Because it is nontrivial, biconnected, and Hausdorff, it is not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), not path connected, and not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)).
