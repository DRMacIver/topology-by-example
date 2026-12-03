---
name: Retained stages are dense in a split inverse limit
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.dense_retainedStage_union
---
## Statement

Let $(X_n)_{n \in \mathbb{N}}$ be a sequence of nonempty spaces with continuous
bonding maps $f_n : X_{n+1} \to X_n$ and continuous sections
$s_n : X_n \to X_{n+1}$ satisfying $f_n \circ s_n = \mathrm{id}_{X_n}$ for all
$n \in \mathbb{N}$. Let
$$
L = \Bigl\{(x_k)_{k \in \mathbb{N}} \in \prod_{k \in \mathbb{N}} X_k : f_k(x_{k+1}) = x_k \text{ for all } k \in \mathbb{N}\Bigr\}
$$
be the inverse limit, with the subspace topology from $\prod_{k \in \mathbb{N}} X_k$.
For each $n \in \mathbb{N}$, define the retained-stage embedding
$\iota_n : X_n \to L$ by applying successive sections $s_j$ in coordinates
$k > n$ and successive bonding maps $f_j$ in coordinates $k < n$, with $n$-th
coordinate the identity on $X_n$. Then $\bigcup_{n \in \mathbb{N}} \iota_n(X_n)$
is dense in $L$.

## Proof

Let $x = (x_k)_{k \in \mathbb{N}} \in L$. For each $n \in \mathbb{N}$, the
point $\iota_n(x_n)$ belongs to $\bigcup_{m \in \mathbb{N}} \iota_m(X_m)$.
For any fixed coordinate $i \in \mathbb{N}$ and any $n \ge i$, the $i$-th
coordinate of $\iota_n(x_n)$ is
$$
(f_i \circ \dots \circ f_{n-1})(x_n) = x_i
$$
by repeated application of the bonding equations $f_k(x_{k+1}) = x_k$. Thus
each coordinate of $\iota_n(x_n)$ is eventually constant and equal to $x_i$, so
$\iota_n(x_n) \to x$ in the product topology on $\prod_{k \in \mathbb{N}} X_k$
and hence in $L$. Therefore $\bigcup_{n \in \mathbb{N}} \iota_n(X_n)$ is dense
in $L$. $\blacksquare$
