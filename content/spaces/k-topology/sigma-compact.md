---
value: true
status: lean
lean: TopologyByExample.KTopology.instSigmaCompactSpace
---
## Proof

Write $\mathbb{R}_K$ for the real line with the K-topology, and let
$\iota : \mathbb{R} \to \mathbb{R}_K$ be the identity map from the Euclidean
line. We show that $\iota$ is continuous at every $x \ne 0$, and deduce that the
sets
$$C_{m,n} = \{x : 1/(m + 1) \le |x| \le n\}, \qquad m, n \in \mathbb{N},$$
are compact in $\mathbb{R}_K$. Every $x \ne 0$ satisfies
$1/(m + 1) \le |x| \le n$ for some $m$ and $n$, so the countably many compact
sets $\{0\}$ and $C_{m,n}$ cover $\mathbb{R}_K$.

*Claim 1: $\iota$ is continuous at every $x \ne 0$.* Let $V$ be a neighbourhood
of $x$ in $\mathbb{R}_K$. It contains a set $U \setminus B$ that contains $x$,
with $U$ Euclidean open and $B \subseteq K$. We find a Euclidean open set $J$
with $x \in J \subseteq U \setminus B$. The set $K \cup \{0\}$ is closed in the
Euclidean topology, since it consists of the terms of the sequence $1/n$ and its
limit $0$.

- If $x \in K$, the other points of $K$ lie at distance at least some
  $\varepsilon > 0$ from $x$, so there is a Euclidean open interval
  $J \subseteq U$ around $x$ that meets $K$ only in $x$. Since $x \notin B$, the
  interval $J$ misses $B$, so $J \subseteq U \setminus B \subseteq V$.
- If $x \notin K$, then $x \notin K \cup \{0\}$, so
  $J = U \setminus (K \cup \{0\})$ is a Euclidean open set containing $x$, and
  $J \subseteq U \setminus B \subseteq V$.

In both cases $V$ contains the Euclidean neighbourhood $J$ of $x$, so $\iota$ is
continuous at $x$.

*Claim 2: each $C_{m,n}$ is compact in $\mathbb{R}_K$.* The set $C_{m,n}$ is
closed and bounded, hence compact in the Euclidean topology, and it does not
contain $0$. By Claim 1, $\iota$ is continuous at every point of $C_{m,n}$, so
its restriction to $C_{m,n}$ is a continuous surjection from $C_{m,n}$ with the
Euclidean subspace topology onto $C_{m,n}$ with the subspace topology of
$\mathbb{R}_K$. Since
[continuous images of compact spaces are compact](../../theorems/continuous-image-compact.md),
$C_{m,n}$ is compact in $\mathbb{R}_K$. $\blacksquare$

The K-topology is [Hausdorff](t2.md) and [second countable](second-countable.md)
but [not regular](regular.md), so it is not weakly locally compact, since
[weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md).
Hence it is not compact either, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).
