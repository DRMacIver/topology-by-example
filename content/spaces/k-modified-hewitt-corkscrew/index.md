---
name: K-modified Hewitt condensed Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KModifiedHewittCorkscrew.Space
  module: TopologyByExample.Spaces.KModifiedHewittCorkscrew
forms:
  subject: the K-modified Hewitt condensed Bernstein–Niemytzki corkscrew
---
## Definition

Let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), constructed from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ with ends $a^-, a^+$ and level charts $q_n : N \to T$. Take the set of ordinary points $X = \mathbb{R} \times \mathbb{Z} \times N$, fix the distinguished point $p_0 = (0, 0, (0, 2)) \in X$, and let
$$A = \left\{\left(0, 0, \left(\frac{1}{n + 2}, 2\right)\right) : n \in \mathbb{N}\right\} \subseteq X.$$
Because $X \setminus A$ has cardinality $\mathfrak{c}$ (for instance, $\{1\} \times \{0\} \times L \subseteq X \setminus A$ where $L$ is the $x$-axis of $N$), fix a bijection $\Gamma : \mathbb{R} \to (X \setminus A) \times (X \setminus A)$.

For each $i \in \mathbb{R}$, define $c_i : T \to X$ by sending each ordinary point $(k, y)$ to $(i, k, y)$ and sending $a^+, a^-$ to the first and second coordinates of $\Gamma(i)$ respectively (so no end of any copy is attached to a point of $A$). Let $\tau_0$ be the final topology on $X$ induced by $\{c_i : i \in \mathbb{R}\}$, so $U$ is $\tau_0$-open if and only if $c_i^{-1}(U)$ is open in $T$ for every $i \in \mathbb{R}$.

The **K-modified Hewitt condensed Bernstein–Niemytzki corkscrew** is the set $X$ equipped with the finer topology $\tau_K$ whose open sets are all sets of the form $V \cup (W \setminus A)$, where $V$ and $W$ are $\tau_0$-open. This family contains $\emptyset$ and $X$, is closed under arbitrary unions, and is closed under finite intersections via
$$(V_1 \cup (W_1 \setminus A)) \cap (V_2 \cup (W_2 \setminus A)) = (V_1 \cap V_2) \cup \bigl(((V_1 \cap W_2) \cup (W_1 \cap V_2) \cup (W_1 \cap W_2)) \setminus A\bigr),$$
so $\tau_K$ is a topology on $X$. Write $\varphi : N \to X$ for $y \mapsto c_0(q_0(y))$.

## Description

The K-modified Hewitt condensed Bernstein–Niemytzki corkscrew is [Urysohn](urysohn.md), [not regular](regular.md), [strongly connected](strongly-connected.md), [locally path connected](locally-path-connected.md), and [countably metacompact](countably-metacompact.md). Since [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md), [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), [Hausdorff path connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), and [Hausdorff locally path connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md), it is Hausdorff, injectively path connected, and locally injectively path connected.

Being nontrivial and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), and being nontrivial and injectively path connected, it is not biconnected (since [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)).
