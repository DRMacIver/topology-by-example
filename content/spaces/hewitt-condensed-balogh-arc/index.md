---
name: Hewitt condensation of the complete arc space over Balogh’s Dowker space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Balogh.HewittArcs
  module: TopologyByExample.Spaces.BaloghCondensations
forms:
  subject: the Hewitt condensation of the complete arc space over Balogh’s Dowker space
---
## Definition

Let $B$ be the [complete arc space over Balogh’s Dowker space](../balogh-arc-space/index.md), and let $T$ be the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md), built from integer-indexed copies of the [Niemytzki plane](../niemytzki-plane/index.md) $N$ together with two ideal ends $a^-$ and $a^+$. The $x$-axis is partitioned into the two disjoint sets $H$ and $K$ chosen in the definition of that corkscrew. The copies $2m$ and $2m+1$ are glued along $H$, and the copies $2m-1$ and $2m$ along $K$. Write $q_n:N\to T$ for the inclusion of the $n$-th copy, and call the points of $T\setminus\{a^-,a^+\}$ its *ordinary points*.

Every ordinary point of $T$ is of the form $q_n(y)$ with $n\in\mathbb Z$ and $y\in N$, and $y$ is determined by the point. We denote the point by $(k,y)$, where $k=\lfloor n/2\rfloor$ if $y\in H$, $k=\lfloor (n+1)/2\rfloor$ if $y\in K$, and $k=n$ otherwise. Since $q_{2m}$ and $q_{2m+1}$ agree on $H$, and $q_{2m-1}$ and $q_{2m}$ agree on $K$, the number $k$ is well defined. So the ordinary points correspond bijectively to $\mathbb Z\times N$.

Let $\Lambda = B \sqcup \mathbb{R}$, and define the underlying set
$$
X = B \sqcup (\Lambda \times \mathbb{Z} \times N).
$$
Write $\iota : B \to X$ for the inclusion of the first summand. Because $|N| = \mathfrak{c}$, $|\mathbb{Z}| = \aleph_0$, and $|\Lambda| \ge \mathfrak{c}$, both $X$ and $X \times X$ have cardinality $|\Lambda|$; fix a bijection $\Gamma : \Lambda \to X \times X$.

For each $i \in \Lambda$, define $c_i : T \to X$ by sending each ordinary point $(k, y)$ of $T$ to $(i, k, y) \in \Lambda \times \mathbb{Z} \times N$, sending $a^+$ to the first coordinate of $\Gamma(i)$, and sending $a^-$ to the second coordinate of $\Gamma(i)$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_i : i \in \Lambda\}$, so that $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_i^{-1}(U)$ is open in $T$ for every $i \in \Lambda$.

## Description

The space is [Hausdorff](t2.md) and [regular](regular.md), hence [Urysohn](../../theorems/t0-regular-implies-urysohn.md). It is [strongly connected](strongly-connected.md), and so it is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). It is [locally path connected](locally-path-connected.md), and as a [connected](../../theorems/strongly-connected-implies-connected.md) space it is therefore [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).

The space is [not countably metacompact](countably-metacompact.md), since it contains the space $B$ as a closed subspace. It is [meagre](second-category.md). It [does not satisfy the countable chain condition](countable-chain-condition.md) and does [not have countable tightness](countable-tightness.md). Its [cardinality is $\mathfrak c$](cardinality-c.md).
