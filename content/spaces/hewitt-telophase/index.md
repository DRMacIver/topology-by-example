---
name: Hewitt star condensation over the telophase space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittTelophase
  module: TopologyByExample.Spaces.HewittTelophase
forms:
  subject: the Hewitt star condensation over the telophase space
---
## Definition

Let $B = \{0_0, 0_1\} \sqcup (0, 1]$ be a model of the [telophase space](../telophase/index.md) with two origins $0_0, 0_1$ and projection $\pi : B \to [0, 1]$ sending $0_0, 0_1 \mapsto 0$ and $t \mapsto t$ for $t \in (0, 1]$. A subset $U \subseteq B$ is open if and only if:

1. for each $b \in \{0, 1\}$ with $0_b \in U$, there is $\varepsilon > 0$ such that every $y \in B \setminus \{0_{1-b}\}$ with $\pi(y) < \varepsilon$ lies in $U$; and
2. for every $t \in (0, 1] \cap U$, there is $\varepsilon > 0$ such that $(t - \varepsilon, t + \varepsilon) \cap (0, 1] \subseteq U$.

Fix the anchor point $z_0 = 1 \in (0, 1] \subseteq B$.

Let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), constructed from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ with ideal ends $a^-, a^+$ and level charts $\chi_k : N \to T$. Put $J = B \sqcup \mathbb{R}$, and define the underlying set
$$X = B \sqcup (J \times \mathbb{Z} \times N).$$
Let $A = X \setminus \{0_0, 0_1, z_0\}$. Because $|N| = \mathfrak{c}$ and $|J| = \mathfrak{c}$, the sets $J$ and $A$ have the same cardinality; fix a bijection $\Gamma : J \to A$ and write $x_i = \Gamma(i)$.

For each $i \in J$, define $c_i : T \to X$ by sending each ordinary point $(k, y) \in T$ to $(i, k, y)$, sending $a^+$ to $x_i$, and sending $a^-$ to $z_0$. Let $\iota : B \hookrightarrow X$ be the inclusion of $B$. The **Hewitt star condensation over the telophase space** is the set $X$ equipped with the final topology induced by $\iota$ together with $\{c_i : i \in J\}$: a subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in J$. Notably, no corkscrew end is attached to either origin $\iota(0_0)$ or $\iota(0_1)$.

## Description

The Hewitt star condensation over the telophase space is [T₁](t1.md), [strongly connected](strongly-connected.md), [not injectively path connected](injectively-path-connected.md), [locally injectively path connected](locally-injectively-path-connected.md), and [countably metacompact](countably-metacompact.md). Since [T₁ spaces are T₀](../../theorems/t1-implies-t0.md), [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [locally injectively path connected spaces are locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md), [locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), and [connected locally path-connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), it is T₀, connected, path connected, locally path connected, and locally connected.

Because it is connected, locally injectively path connected, and not injectively path connected, it is not Hausdorff (since [connected locally injectively path connected Hausdorff spaces are injectively path connected](../../theorems/connected-locally-injectively-path-connected-hausdorff-implies-injectively-path-connected.md)); being T₁ and not Hausdorff, it is not regular (since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md)), and hence fails all stronger separation axioms. Being nontrivial, path connected, and locally injectively path connected, it is neither biconnected (since [biconnected locally injectively path connected spaces are discrete](../../theorems/biconnected-locally-injectively-path-connected-implies-discrete.md)), nor scattered (since [locally injectively path connected scattered spaces are discrete](../../theorems/locally-injectively-path-connected-scattered-implies-discrete.md)), nor totally path disconnected (since [path-connected totally path-disconnected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)).
