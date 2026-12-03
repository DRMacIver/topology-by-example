---
name: Proper subcontinua are arcs
status: lean
lean: TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
---
## Statement

Every proper nondegenerate subcontinuum (compact connected subset with at least two points) of $B$ is homeomorphic to $I = [0, 1]$.

## Proof

Let $K \subsetneq B$ be a proper nondegenerate subcontinuum, and set $J_n = \pi_n(K) \subseteq I$ for each $n \in \mathbb{N}$. Each $J_n$ is connected and satisfies $T(J_{n+1}) = J_n$.

Suppose first that $1/2 \in J_m$ for arbitrarily large $m$. For any $n \in \mathbb{N}$, choose $m \ge n + 1$ with $1/2 \in J_m$, and then $k \ge m + 1$ with $1/2 \in J_k$. Then $1 = T(1/2) \in J_{m-1}$. Moreover $k - (m - 1) \ge 2$, and since $T^2(1/2) = T(1) = 0$ and $T(0) = 0$, we also have $0 = T^{k - (m - 1)}(1/2) \in J_{m-1}$. Connectedness of $J_{m-1}$ therefore gives $J_{m-1} = I$. Because $J_r = I$ for arbitrarily large $r$ (and hence for all $r$, as $T$ is surjective), the [coordinate-image criterion for compact subsets of an inverse limit](../../../theorems/compact-subsets-inverse-limit-projections.md) forces $K = B$, contradicting $K \subsetneq B$.

Consequently, there exists $N \in \mathbb{N}$ such that $1/2 \notin J_m$ for every $m > N$. Each connected set $J_m$ ($m > N$) therefore lies entirely in $[0, 1/2)$ or entirely in $(1/2, 1]$, on each of which $T$ is injective. If two points $x, y \in K$ satisfy $\pi_N(x) = \pi_N(y)$, induction on $m \ge N$ using the injectivity of $T$ on $J_{m+1}$ shows that $x_m = y_m$ for all $m \ge N$, and the bonding equations $x_r = T(x_{r+1})$ then give $x_r = y_r$ for all $r < N$ as well.

Thus $\pi_N : K \to I \subseteq \mathbb{R}$ is a continuous injection from $K$ into $\mathbb{R}$, so the [nondegenerate continuum $K$ is homeomorphic to $[0, 1]$](../../../theorems/real-embedded-continuum-is-arc.md). $\blacksquare$
