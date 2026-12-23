---
name: Tychonoff corkscrew dispersion tree over Balogh’s Dowker space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Balogh.CorkscrewTree
  module: TopologyByExample.Spaces.BaloghCondensations
forms:
  subject: the Tychonoff corkscrew dispersion tree over Balogh’s Dowker space
---
## Definition

Let $D$ be [Balogh’s Dowker space](../balogh-dowker/index.md), and let $T$ be the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md) with ideal ends $a^-$ and $a^+$ and ordinary points $\mathbb{Z} \times P$, where $P$ is the [deleted Tychonoff plank](../deleted-tychonoff-plank/index.md). The corkscrew consists of copies of $P$ indexed by $\mathbb Z$ and the two ends. Let $H$ be the top edge and $K$ the right edge of $P$. The copies $2m$ and $2m+1$ are glued along $H$, and the copies $2m-1$ and $2m$ along $K$. Write $q_n:P\to T$ for the inclusion of the $n$-th copy.

Every ordinary point of $T$ is of the form $q_n(y)$ with $n\in\mathbb Z$ and $y\in P$, and $y$ is determined by the point. We denote the point by $(k,y)$, where $k=\lfloor n/2\rfloor$ if $y\in H$, $k=\lfloor (n+1)/2\rfloor$ if $y\in K$, and $k=n$ otherwise. Since $q_{2m}$ and $q_{2m+1}$ agree on $H$, and $q_{2m-1}$ and $q_{2m}$ agree on $K$, the number $k$ is well defined. So the ordinary points correspond bijectively to $\mathbb Z\times P$.

Define the set of *nodes* $N$ recursively in stages: stage $0$ consists of a copy of $D$, and for each already-constructed node $w \in N$ and each ordinary point $(k, y) \in \mathbb{Z} \times P$, we adjoin a fresh child node $(w, k, y)$ at the next stage. Every node $w \in N$ has a well-defined finite *depth* $d(w) \in \mathbb{N}$ (with $d(b) = 0$ for $b \in D$ and $d(w, k, y) = d(w) + 1$) and a unique stage-$0$ ancestor $\rho(w) \in D$.

The underlying set of the **Tychonoff corkscrew dispersion tree over Balogh’s Dowker space** is $X = \{a\} \sqcup N$, where $a$ is a single additional point called the *apex*. Write $\iota : D \to X$ for the inclusion of stage $0$, and for each node $w \in N$ define the *corkscrew map* $c_w : T \to X$ by $c_w(a^-) = w$, $c_w(a^+) = a$, and $c_w(k, y) = (w, k, y)$ for $(k, y) \in \mathbb{Z} \times P$. Equip $X$ with the final topology induced by $\iota$ and the family $\{c_w : w \in N\}$: a subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $D$ and $c_w^{-1}(U)$ is open in $T$ for every $w \in N$. Equivalently, a subset $F \subseteq X$ is closed if and only if $\iota^{-1}(F)$ is closed in $D$ and $c_w^{-1}(F)$ is closed in $T$ for every $w \in N$.

## Description

The space is [regular](regular.md) and [T₁](t1.md), hence [Urysohn](../../theorems/t0-regular-implies-urysohn.md). It is [strongly connected](strongly-connected.md), and so it is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). The apex is a [dispersion point](has-dispersion-point.md). So the space is [biconnected](../../theorems/dispersion-point-implies-biconnected.md) and [totally path disconnected](../../theorems/t1-dispersion-point-implies-totally-path-disconnected.md).

The space is [not countably metacompact](countably-metacompact.md), since it contains Balogh’s Dowker space as a closed subspace. It is [meagre](second-category.md). It [does not satisfy the countable chain condition](countable-chain-condition.md) and does [not have countable tightness](countable-tightness.md). Its [cardinality is $\mathfrak c$](cardinality-c.md).
