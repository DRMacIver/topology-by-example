---
name: Proper subcontinua are arcs
status: lean
lean: TopologyByExample.DyadicSolenoid.proper_subcontinuum_is_arc
---
## Statement

Every proper nondegenerate *subcontinuum* (compact connected subset with at least two points)
of $\Sigma_2$ is homeomorphic to $I = [0, 1]$.

## Proof

Let $K \subsetneq \Sigma_2$ be a compact connected subset with at least two points, and set
$J_k = \pi_k(K) \subseteq \mathbb{T}$ for each $k \in \mathbb{N}$. Because $K$ is a proper
compact subset of the inverse limit $\Sigma_2$, the
[compact-subset criterion for inverse limits](../../../theorems/compact-subsets-inverse-limit-projections.md)
gives an index $n \in \mathbb{N}$ with $J_n \ne \mathbb{T}$. Every $J_m$ with $m \ge n$ is
also a proper subset of $\mathbb{T}$, since $q(J_{m+1}) = J_m$ and $q$ is surjective.

*Injectivity of $\pi_n$ on $K$.* For each $m \ge n$, choose $a_m \in \mathbb{T} \setminus J_m$
and let $\pm u_m \in \mathbb{T}$ be the two square roots of $a_m$. Then $J_{m+1}$ avoids both
$u_m$ and $-u_m$, so the continuous function $z \mapsto \operatorname{Im}(z/u_m)$ never
vanishes on the connected set $J_{m+1}$ and therefore has constant sign on $J_{m+1}$. In
particular, $J_{m+1}$ contains no antipodal pair $\{z, -z\}$, so the squaring map $q$ is
injective on $J_{m+1}$. By induction, if $x, y \in K$ satisfy $\pi_n(x) = \pi_n(y)$, then
$\pi_m(x) = \pi_m(y)$ for all $m \ge n$; meanwhile the compatibility equations
$z_k = z_{k+1}^2$ yield $\pi_k(x) = \pi_k(y)$ for all $k < n$. Hence $\pi_n$ is injective
on $K$.

*Embedding into $\mathbb{R}$.* Choose $a \in \mathbb{T} \setminus J_n$. For every $z \in J_n$,
we have $z / (-a) \in \mathbb{T} \setminus \{-1\}$, on which the principal argument
$\arg : \mathbb{T} \setminus \{-1\} \to (-\pi, \pi)$ is continuous and injective. Composing
$x \mapsto \pi_n(x)/(-a)$ with $\arg$ yields a continuous injection $K \to \mathbb{R}$. Since
$K$ is a nondegenerate compact connected Hausdorff space admitting a continuous injection into
$\mathbb{R}$, $K$ is
[homeomorphic to $I = [0, 1]$](../../../theorems/real-embedded-continuum-is-arc.md).
$\blacksquare$
