---
name: Hewitt star condensation over the doubled-sequence circle
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittStarDoubledCircle
  module: TopologyByExample.Spaces.HewittStarDoubledCircle
forms:
  subject: the Hewitt star condensation over the doubled-sequence circle
---
## Definition

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../circle/index.md), and for each $n \in \mathbb{N}$ put $q_n = e^{i/(n+4)} \in S^1$, so $(q_n)$ is a sequence of distinct points in the open right semicircle $\{z \in S^1 : \operatorname{Re} z > 0\}$ converging to $1$. Form the *doubled-sequence circle* $B$ as the disjoint union of $S^1$ with a countable set $\{t_n : n \in \mathbb{N}\}$ of twin points, writing $\pi : B \to S^1$ for the projection $\pi(z) = z$ ($z \in S^1$) and $\pi(t_n) = q_n$. A subset $U \subseteq B$ is open if and only if:

1. for every $z \in S^1 \cap U$, there is $\varepsilon > 0$ such that every $y \in B$ with $|\pi(y) - z| < \varepsilon$ belongs to $U$, except possibly $y = t_n$ when $z = q_n$; and
2. for every $n \in \mathbb{N}$ with $t_n \in U$, there is $\varepsilon > 0$ such that every $y \in B \setminus \{q_n\}$ with $|\pi(y) - q_n| < \varepsilon$ belongs to $U$.

This family contains $\emptyset$ and $B$, is closed under arbitrary unions, and is closed under finite intersections (taking the minimum of the radii $\varepsilon$), so it is a topology on $B$. Both $\pi : B \to S^1$ and the inclusion $S^1 \hookrightarrow B$ are continuous. Fix the anchor point $z_0 = -1 \in S^1 \subseteq B$.

Let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), built from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ with ideal ends $a^-, a^+$ and level charts $\chi_k : N \to T$. Put $J = B \sqcup \mathbb{R}$, and define the underlying set
$$X = B \sqcup (J \times \mathbb{Z} \times N).$$
Because $|N| = \mathfrak{c}$ and $|J| \ge \mathfrak{c}$, the set $X \setminus \{z_0\}$ has the same cardinality as $J$, and therefore so does $\{0, 1, 2\} \times (X \setminus \{z_0\})$. Fix a bijection $\Gamma : J \to \{0, 1, 2\} \times (X \setminus \{z_0\})$, and write $\Gamma(i) = (m_i, x_i)$.

For each $i \in J$, define $c_i : T \to X$ by sending each ordinary point $(k, y) \in T$ to $(i, k, y)$, sending $a^+$ to $x_i$, and sending $a^-$ to $z_0$. Let $\iota : B \hookrightarrow X$ be the inclusion of $B$. The **Hewitt star condensation over the doubled-sequence circle** is the set $X$ equipped with the final topology induced by $\iota$ together with $\{c_i : i \in J\}$: a subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in J$.

## Description

The Hewitt star condensation over the doubled-sequence circle is [T₁](t1.md), [not Hausdorff](t2.md), [strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), [locally path connected](locally-path-connected.md), [not locally injectively path connected](locally-injectively-path-connected.md), and [countably metacompact](countably-metacompact.md). Since [T₁ spaces are T₀](../../theorems/t1-implies-t0.md), [injectively path connected spaces are path connected](../../theorems/injectively-path-connected-implies-path-connected.md), [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), and [locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), it is T₀, connected, path connected, and locally connected.

Because it is T₁ and not Hausdorff, it is not regular (since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md)), and hence fails all stronger separation axioms. Being nontrivial and injectively path connected, it is neither biconnected (since [nontrivial injectively path connected spaces are not biconnected](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)), nor scattered (since [nontrivial injectively path connected spaces are not scattered](../../theorems/injectively-path-connected-scattered-implies-subsingleton.md)), nor totally path disconnected (since [path-connected totally path-disconnected spaces have at most one point](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md)).
