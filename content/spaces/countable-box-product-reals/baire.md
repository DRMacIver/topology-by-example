---
value: true
status: lean
lean: TopologyByExample.BoxRealPower.baire
---
## Proof

Let $(G_n)_{n \in \mathbb{N}}$ be a sequence of dense open sets in the box topology on $X$, and let
$W \subseteq X$ be a nonempty open set in the box topology. Every nonempty open set in the box
topology contains a basic open box $\prod_{k \in \mathbb{N}} U_k$, and hence contains a closed box
$C = \prod_{k \in \mathbb{N}} [a_k, b_k]$ with $a_k < b_k$ for every $k \in \mathbb{N}$; its open
core $C^\circ = \prod_{k \in \mathbb{N}} (a_k, b_k)$ is nonempty and open in the box topology.

Choose such a closed box $C_0 \subseteq W$. Recursively, given $C_n$, since $G_n$ is dense and open
in the box topology, $G_n \cap C_n^\circ$ is nonempty and open in the box topology, so we may choose
a closed box $C_{n+1} = \prod_{k \in \mathbb{N}} [a_{n+1, k}, b_{n+1, k}]$ with
$a_{n+1, k} < b_{n+1, k}$ such that $C_{n+1} \subseteq G_n \cap C_n^\circ$.

In the ordinary product topology on $\mathbb{R}^{\mathbb{N}}$, each $C_n$ is nonempty, closed, and
compact (by Tychonoff's theorem), and $C_{n+1} \subseteq C_n$ for every $n \in \mathbb{N}$. Hence
$\bigcap_{n \in \mathbb{N}} C_n$ is nonempty. Any point in this intersection lies in $W$ and in
every $G_n$, so $\bigcap_{n \in \mathbb{N}} G_n$ is dense in the box topology. $\blacksquare$
