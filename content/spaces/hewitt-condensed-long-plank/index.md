---
name: Hewitt's condensed connected long-plank corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HewittCondensedLongPlank.Space
  module: TopologyByExample.Spaces.HewittCondensedLongPlank
forms:
  subject: Hewitt's condensed connected long-plank corkscrew
---
## Definition

Let $L$ be the [long ray](../long-ray/index.md), let $L^* = L \cup \{\infty\}$ be the [closed long ray](../closed-long-ray/index.md), and let $I = [0, 1]$ with the Euclidean topology. The *deleted long plank* is the open subspace
$$P = (L^* \times I) \setminus \{(\infty, 1)\}$$
with its closed disjoint top and right edges $H = L \times \{1\}$ and $K = \{\infty\} \times [0, 1)$.

Form the *connected long-plank corkscrew* $T$ by taking integer-indexed copies $P_n$ ($n \in \mathbb{Z}$) of $P$ together with two ideal ends $a^-$ and $a^+$, where $P_n$ and $P_{n+1}$ are glued along $H$ when $n$ is even and along $K$ when $n$ is odd. Explicitly, each non-ideal point is represented by a normalised level $k \in \mathbb{Z}$ and a coordinate $p \in P$, where the $n$-th level chart $q_n : P \to T$ sends $p$ to $(\lfloor n / 2 \rfloor, p)$ for $p \in H$, to $(\lfloor (n + 1) / 2 \rfloor, p)$ for $p \in K$, and to $(n, p)$ otherwise. A subset $U \subseteq T$ is open if and only if $q_n^{-1}(U)$ is open in $P$ for every $n \in \mathbb{Z}$, $a^- \in U$ implies $q_n(P) \subseteq U$ for all sufficiently small $n \in \mathbb{Z}$, and $a^+ \in U$ implies $q_n(P) \subseteq U$ for all sufficiently large $n \in \mathbb{Z}$. Call $T \setminus \{a^-, a^+\}$ the set of *ordinary points* of $T$.

Take a copy $T_i$ of $T$ for each $i \in \mathbb{R}$, and let $X$ be the disjoint union of the ordinary points of all copies $T_i$, identified with $\mathbb{R} \times \mathbb{Z} \times P$. Since $|L| = \mathfrak{c}$ and $|I| = \mathfrak{c}$, we have $|P| = \mathfrak{c}$ and therefore $|X| = |X \times X| = \mathfrak{c} = |\mathbb{R}|$; fix a bijection $\Gamma : \mathbb{R} \to X \times X$.

For each $i \in \mathbb{R}$, define $c_i : T \to X$ by sending each ordinary point $(k, p)$ to $(i, k, p)$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Give $X$ the final topology induced by $\{c_i : i \in \mathbb{R}\}$, so that $U \subseteq X$ is open if and only if $c_i^{-1}(U)$ is open in $T$ for every $i \in \mathbb{R}$.

## Description

Hewitt's condensed connected long-plank corkscrew is [Hausdorff](t2.md), [regular](regular.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), and [countably metacompact](countably-metacompact.md), while it is [not path connected](path-connected.md) and [not totally path disconnected](totally-path-disconnected.md). Because it is [not a subsingleton](subsingleton.md) and strongly connected, it is not functionally Hausdorff (since [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)), hence not completely regular (as [completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [Hausdorff spaces are T₁](../../theorems/t2-implies-t1.md)).

Since [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md) and [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md), the failure of path connectedness implies that $X$ is neither locally path connected, nor injectively path connected (since [injectively path connected spaces are path connected](../../theorems/injectively-path-connected-implies-path-connected.md)), nor locally injectively path connected (since [locally injectively path connected spaces are locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)). Because $X$ is Hausdorff, locally connected, and not a subsingleton, it is not biconnected (since [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)), and hence has no dispersion point (as [spaces with a dispersion point are biconnected](../../theorems/dispersion-point-implies-biconnected.md)).
