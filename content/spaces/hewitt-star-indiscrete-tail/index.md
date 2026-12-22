---
name: Hewitt star indiscrete tail
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittStarIndiscreteTail
  module: TopologyByExample.Spaces.HewittStarIndiscreteTail
forms:
  subject: the Hewitt star indiscrete tail
---
## Definition

Let $I = [0, 1]$ be the [unit interval](../unit-interval/index.md), and let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), constructed from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ with ideal ends $a^-, a^+$ and level charts $\chi_k : N \to T$. Put $J = I \sqcup \mathbb{R}$, and define
$$H = I \sqcup (J \times \mathbb{Z} \times N).$$
Let $A = H \setminus \{0, 1\}$. Because $|N| = \mathfrak{c}$ and $|J| = \mathfrak{c}$, the sets $J$ and $A$ have the same cardinality; fix a bijection $\Gamma : J \to A$ and write $x_i = \Gamma(i)$.

For each $i \in J$, define $c_i : T \to H$ by sending each ordinary point $(k, y) \in T$ to $(i, k, y)$, sending $a^+$ to $x_i$, and sending $a^-$ to $1$. Let $\iota : I \hookrightarrow H$ be the inclusion of $I$. Equip $H$ with the final topology induced by $\iota$ together with $\{c_i : i \in J\}$: a subset $U \subseteq H$ is open if and only if $\iota^{-1}(U)$ is open in $I$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in J$. Notably, no corkscrew end is attached to $\iota(0)$.

Now form the disjoint union $X = H \sqcup \{\omega\}$ by adjoining one extra point $\omega$, and define the surjection $p : X \to H$ by $p(x) = x$ for $x \in H$ and $p(\omega) = \iota(0)$. The **Hewitt star indiscrete tail** is the set $X$ equipped with the initial topology induced by $p$: a subset $U \subseteq X$ is open if and only if $U = p^{-1}(V)$ for some open set $V \subseteq H$. Thus $\iota(0)$ and $\omega$ form an inseparable pair above $\iota(0) \in H$, while every other point of $H$ has a single preimage under $p$.

## Description

The Hewitt star indiscrete tail is [regular](regular.md), [not completely regular](completely-regular.md), [strongly connected](strongly-connected.md), [not injectively path connected](injectively-path-connected.md), [locally path connected](locally-path-connected.md), and [countably metacompact](countably-metacompact.md).

Since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), [locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), and [connected locally path-connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), it is connected, locally connected, and path connected. Being regular, path connected, and not injectively path connected, it is not locally injectively path connected (since [regular path-connected locally injectively path connected spaces are injectively path connected](../../theorems/regular-path-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)), hence not Hausdorff (since [Hausdorff locally path-connected spaces are locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md)), and hence not T₀ (since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md)).

Because it is regular, it is semiregular (since [regular spaces are semiregular](../../theorems/regular-implies-semiregular.md)) and R₀ (since [regular spaces are R₀](../../theorems/regular-implies-r0.md)). Because it is R₀ and not completely regular, it is neither normal (since [normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md)) nor zero-dimensional (since [zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md)), and fails all stronger separation axioms. Being not T₀ and not completely normal, it is not biconnected (since [biconnected non-T₀ spaces are completely normal](../../theorems/biconnected-not-t0-implies-completely-normal.md)) and not scattered (since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)); being nontrivial and path connected, it is not totally path disconnected (since [path-connected totally path-disconnected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)).
