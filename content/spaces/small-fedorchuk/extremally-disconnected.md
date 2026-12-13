---
value: false
status: lean
lean: TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_extremallyDisconnected
lean_proof: "TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_extremallyDisconnected required_pos_diamond"
---
Because the space is infinite and zero-dimensional, it contains a countably infinite pairwise disjoint family $(U_n)_{n\in\mathbb{N}}$ of nonempty clopen sets. Fix a pairwise almost-disjoint family $\{A_\alpha : \alpha \in \mathcal{A}\}$ of infinite subsets of $\mathbb{N}$ of cardinality $\mathfrak{c}$, and set $V_\alpha = \bigcup_{n\in A_\alpha} U_n$. If the space were extremally disconnected, each closure $\overline{V_\alpha}$ would be clopen, and for $\alpha \neq \beta$ the finite intersection $A_\alpha \cap A_\beta$ implies that $\overline{V_\alpha} \cap \overline{V_\beta}$ is contained in the finite union $\bigcup_{n\in A_\alpha\cap A_\beta} U_n$. By countable compactness, each $V_\alpha$ has a cluster point $x_\alpha \notin \bigcup_{n\in\mathbb{N}} U_n$, and the open sets $\overline{V_\alpha} \setminus \bigcup_{n\in\mathbb{N}} U_n$ would witness that $\{x_\alpha : \alpha \in \mathcal{A}\}$ is an uncountable discrete subspace, contradicting hereditary separability. $\blacksquare$
