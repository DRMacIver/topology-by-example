---
name: K-modified Hewitt condensed Bernstein TPD corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KModifiedHewittBernsteinTPD.Space
  module: TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
forms:
  subject: the K-modified Hewitt condensed Bernstein TPD corkscrew
---
## Definition

Let $B \subseteq \mathbb{R}^2$ be the [Bernstein connected set](../bernstein-connected-set/index.md), let $L = (\mathbb{R} \times \{0\}) \cup (B \cap (\mathbb{R} \times (0, \infty)))$ with the subspace topology from the [Niemytzki plane](../niemytzki-plane/index.md), and let $T$ be the Bernstein TPD corkscrew with ends $a^-, a^+$ and level charts $q_n : L \to T$ as in [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/index.md). Take the set of ordinary points $X = \mathbb{R} \times \mathbb{Z} \times L$.

Fix a point $b_0 = (x_0, y_0) \in B$ with $y_0 > 1$, and set $p_0 = (0, 0, b_0) \in X$. For each $n \in \mathbb{N}$, the open annulus
$$A_n = \left\{q \in \mathbb{R}^2 : \frac{1}{n + 3} < d_\infty(q, b_0) < \frac{1}{n + 2}\right\}$$
is nonempty and open, so by density of $B$ we may choose a point $b_n \in A_n \cap B$. Because $y_0 > 1$ and $1/(n + 2) \le 1/2$, every $b_n$ lies in the open upper half-plane, hence in $L$, and the annuli $A_n$ are pairwise disjoint with $b_n \to b_0$ as $n \to \infty$. Let
$$A = \{(0, 0, b_n) : n \in \mathbb{N}\} \subseteq X.$$
Because $X \setminus A$ has cardinality $\mathfrak{c}$, fix a bijection $\Gamma : \mathbb{R} \to (X \setminus A) \times (X \setminus A)$.

For each $i \in \mathbb{R}$, define $c_i : T \to X$ by sending each ordinary point $(k, y)$ to $(i, k, y)$ and sending $a^+, a^-$ to the first and second coordinates of $\Gamma(i)$ respectively (so no end of any copy is attached to a point of $A$). Let $\tau_0$ be the final topology on $X$ induced by $\{c_i : i \in \mathbb{R}\}$, so $U$ is $\tau_0$-open if and only if $c_i^{-1}(U)$ is open in $T$ for every $i \in \mathbb{R}$.

The **K-modified Hewitt condensed Bernstein TPD corkscrew** is the set $X$ equipped with the finer topology $\tau_K$ whose open sets are all sets of the form $V \cup (W \setminus A)$, where $V$ and $W$ are $\tau_0$-open. This family contains $\emptyset$ and $X$, is closed under arbitrary unions, and is closed under finite intersections via
$$(V_1 \cup (W_1 \setminus A)) \cap (V_2 \cup (W_2 \setminus A)) = (V_1 \cap V_2) \cup \bigl(((V_1 \cap W_2) \cup (W_1 \cap V_2) \cup (W_1 \cap W_2)) \setminus A\bigr),$$
so $\tau_K$ is a topology on $X$. Write $\varphi : L \to X$ for $y \mapsto c_0(q_0(y))$.

## Description

The K-modified Hewitt condensed Bernstein TPD corkscrew is [Urysohn](urysohn.md), [not regular](regular.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), [totally path disconnected](totally-path-disconnected.md), and [countably metacompact](countably-metacompact.md). Since [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md) and [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), it is Hausdorff and connected.

Being nontrivial and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), and being nontrivial, Hausdorff, and locally connected, it is not biconnected (since [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)). Being nontrivial and totally path disconnected, it is not path connected (as [totally path disconnected path connected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)), and being connected and nontrivial, it is not locally path connected (as [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)).
