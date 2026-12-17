---
name: Tilted Knaster–Kuratowski bouquet
arity: 1
lean: TopologyByExample.TiltedKnasterBouquet {arg1}
notation: 'B_K^{\mathbb{Q}}({arg1})'
phrase: the tilted Knaster–Kuratowski bouquet over {arg1}
---
## Definition

Let $B_K(X)$ be the [Knaster–Kuratowski bouquet](knaster-bouquet.md) over a space $X$,
with common apex $a$, embedded base $X$, and open petals $\{x\} \times P$ where
$P = K \setminus \{p, b\}$. Define the continuous height function $h : B_K(X) \to [0, \infty)$ by
setting $h(a) = 0$, $h(x) = 0$ for every $x \in X$, and
$h(x, z) = \min(d(z, p), d(z, b))$ for $(x, z) \in \{x\} \times P$.

The **tilted Knaster–Kuratowski bouquet** $B_K^{\mathbb{Q}}(X)$ is the subspace of
$B_K(X) \times \mathbb{R}$ consisting of all pairs $(y, q \cdot h(y))$ where
$y \in B_K(X)$ and $q \in \mathbb{Q} \cap [0, 1]$. Each rational slope $q \in \mathbb{Q} \cap [0, 1]$
embeds a closed sheet homeomorphic to $B_K(X)$, and all sheets coincide along the spine
$\{a\} \cup X$.
