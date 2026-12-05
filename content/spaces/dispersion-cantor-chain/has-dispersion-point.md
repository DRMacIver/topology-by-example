---
value: true
status: lean
lean: TopologyByExample.DispersionCantorChain.hasDispersionPoint
---
## Proof

Because $X$ is [strongly connected](strongly-connected.md), it is connected. We show that $X \setminus \{p\}$ is totally disconnected, so $p$ is a dispersion point.

Let $S \subseteq X \setminus \{p\}$ be connected; we show that $S$ has at most one point. For every open subset $W \subseteq C$, the cylinder $\{\ell_{m, c} : m \in \mathbb{N},\, c \in W\}$ is open in $X$. In particular, for each $k \in \mathbb{N}$ and $a \in \{0, 1\}$, the sets $U_{k, a} = \{\ell_{m, c} : m \in \mathbb{N},\, c(k) = a\}$ are disjoint open subsets of $X$ whose union covers $S$. Connectedness of $S$ therefore forces all points of $S$ to share a single Cantor coordinate $c_0 \in C$, so $S \subseteq \{\ell_{m, c_0} : m \in \mathbb{N}\}$.

Suppose $S$ is nonempty and choose $\ell_{m_0, c_0} \in S$. We exhibit an open subset $U \subseteq X$ with $U \cap S = \{\ell_{m_0, c_0}\}$:

- If $m_0 = 2k$ is even, take $U = E_k$.
- If $m_0 = 2k + 1$ is odd, take $U = \{\ell_{2k+1, c} : c \in C\} \cup \{\ell_{2k, c}, \ell_{2k+2, c} : c \in C \setminus \{c_0\}\}$, which is open in $X$ and meets $\{\ell_{m, c_0} : m \in \mathbb{N}\}$ only at $\ell_{2k+1, c_0}$.

Because $X$ is [T₁](t1.md), the singleton $\{\ell_{m_0, c_0}\}$ is closed as well as open in $S$. Connectedness of $S$ therefore forces $S = \{\ell_{m_0, c_0}\}$. Hence every connected subset of $X \setminus \{p\}$ has at most one point, so $p$ is a dispersion point of $X$. $\blacksquare$
