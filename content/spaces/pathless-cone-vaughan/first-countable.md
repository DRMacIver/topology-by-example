---
value: true
status: lean
lean: TopologyByExample.PathlessConeVaughan.firstCountableTopology
---
The cylinder $V \times (K \setminus \{0_K\})$ is an open subspace of $C_K(V)$ carrying the product topology of two first countable spaces ([Vaughan's space](../vaughan-space/first-countable.md) and the open subspace $K \setminus \{0_K\}$ of the [first countable](../lexicographic-hilbert-cube/first-countable.md) lexicographic Hilbert cube), so every point of the cylinder has a countable neighbourhood base.

At the apex $v$, define for each $n \in \mathbb{N}$ the point $c_n \in K$ equal to $1$ in coordinate $n$ and $0$ in all other coordinates. Then $0_K < c_n$, and for any $t \in K$ with $0_K < t$, letting $k$ be the least coordinate where $t_k > 0$ gives $c_{k + 1} < t$. Thus the strips $\{w \in C_K(V) : h(w) < c_n\}$ ($n \in \mathbb{N}$) form a countable neighbourhood base at $v$. $\blacksquare$
