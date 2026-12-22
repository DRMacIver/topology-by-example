---
name: Hewitt star indiscrete loop
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittStarIndiscreteLoop
  module: TopologyByExample.Spaces.HewittStarIndiscreteLoop
forms:
  subject: the Hewitt star indiscrete loop
---
## Definition

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../circle/index.md), with distinguished points $1$ and $-1$. Let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), constructed from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ with ideal ends $a^-, a^+$ and level charts $\chi_k : N \to T$. Put $J = S^1 \sqcup \mathbb{R}$, and define
$$H = S^1 \sqcup (J \times \mathbb{Z} \times N).$$
Let $A = H \setminus \{1, -1\}$. Because $|N| = \mathfrak{c}$ and $|J| = \mathfrak{c}$, the sets $J$ and $\{0, 1, 2\} \times A$ have the same cardinality; fix a bijection $\Gamma : J \to \{0, 1, 2\} \times A$ and write $\Gamma(i) = (m_i, x_i)$.

For each $i \in J$, define $c_i : T \to H$ by sending each ordinary point $(k, y) \in T$ to $(i, k, y)$, sending $a^+$ to $x_i$, and sending $a^-$ to $-1$. Let $\iota : S^1 \hookrightarrow H$ be the inclusion of $S^1$. Equip $H$ with the final topology induced by $\iota$ together with $\{c_i : i \in J\}$: a subset $U \subseteq H$ is open if and only if $\iota^{-1}(U)$ is open in $S^1$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in J$. Notably, no corkscrew end is attached to $\iota(1)$.

Now form the disjoint union $X = H \sqcup \{\omega\}$ by adjoining one extra point $\omega$, and define the surjection $p : X \to H$ by $p(x) = x$ for $x \in H$ and $p(\omega) = \iota(1)$. The **Hewitt star indiscrete loop** is the set $X$ equipped with the initial topology induced by $p$: a subset $U \subseteq X$ is open if and only if $U = p^{-1}(V)$ for some open set $V \subseteq H$. Thus $\iota(1)$ and $\omega$ form an inseparable pair above $\iota(1) \in H$, while every other point of $H$ has a single preimage under $p$.

## Description

The Hewitt star indiscrete loop is [regular](regular.md), [strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), [locally path connected](locally-path-connected.md), [not locally injectively path connected](locally-injectively-path-connected.md), and [countably metacompact](countably-metacompact.md).

Because it is locally path connected and not locally injectively path connected, it is not Hausdorff (since [Hausdorff locally path-connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)); being regular and not Hausdorff, it is not T₀ (since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md)). Because it is regular, it is semiregular (since [regular spaces are semiregular](../../theorems/regular-implies-semiregular.md)) and R₀ (since [regular spaces are R₀](../../theorems/regular-implies-r0.md)). Because it is injectively path connected and not locally injectively path connected, it is not indiscrete (since [indiscrete injectively path connected spaces are locally injectively path connected](../../theorems/indiscrete-injectively-path-connected-implies-locally-injectively-path-connected.md)); being strongly connected and not indiscrete, it is not completely regular (since [strongly connected completely regular spaces are indiscrete](../../theorems/strongly-connected-completely-regular-implies-indiscrete.md)), and hence neither normal (since [normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md)) nor zero-dimensional (since [zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md)). Since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [injectively path connected spaces are path connected](../../theorems/injectively-path-connected-implies-path-connected.md), and [locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), it is connected, path connected, and locally connected. Being nontrivial and injectively path connected, it is neither biconnected (since [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)), nor scattered (since [nontrivial injectively path connected spaces are not scattered](../../theorems/injectively-path-connected-scattered-implies-subsingleton.md)), nor totally path disconnected (since [path-connected totally path-disconnected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)).
