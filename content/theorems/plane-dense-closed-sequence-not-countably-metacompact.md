---
name: Dense closed sequences obstruct countable metacompactness in plane topologies
kind: general
status: lean
lean: TopologyByExample.not_countablyMetacompactSpace_of_plane_dense_closed_sets
concerns:
  properties: [countably-metacompact]
---
## Statement

Let $X$ be a space and let $e : \mathbb{R}^2 \to X$ be continuous along every
horizontal and vertical line (with the Euclidean topology on $\mathbb{R}$).
Suppose $(F_n)_{n \in \mathbb{N}}$ is a decreasing sequence of closed subsets of
$X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, and each preimage
$e^{-1}(F_n)$ is dense in $\mathbb{R}^2$ with its Euclidean topology. Then $X$
is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

Suppose for contradiction that $X$ is countably metacompact. By the
[decreasing closed sets characterisation of countable metacompactness](countably-metacompact-decreasing-closed-sets.md),
there exist open sets $G_n \supseteq F_n$ in $X$ with
$\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. Their complements
$X \setminus G_n$ then form a countable closed cover of $X$.

Since $e$ is continuous on every horizontal and vertical line,
[some preimage $e^{-1}(X \setminus G_n)$ contains a nonempty open rectangle $U \times V$](coordinate-lines-closed-cover-rectangle.md)
in the Euclidean plane. Because $e^{-1}(F_n)$ is dense in $\mathbb{R}^2$, it
meets $U \times V$ at some point $z$. Then $e(z) \in F_n \subseteq G_n$ and also
$e(z) \in X \setminus G_n$, a contradiction. $\blacksquare$
