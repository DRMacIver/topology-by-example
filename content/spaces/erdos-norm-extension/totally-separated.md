---
value: false
status: lean
lean: TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
---
Let $U$ be a clopen subset of $Y$ with $p \in U$. Choose an open subset $O$ of $\mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ such that $U = O \cap Y$. The map $a \mapsto (a, 1)$ from $C^{\mathbb{N}}$ to $\mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ is continuous and sends the zero sequence $0$ to $p \in O$. Since $C \subseteq \mathbb{R}$ is countable and therefore zero-dimensional, the product $C^{\mathbb{N}}$ is zero-dimensional, so there is a clopen neighbourhood $V$ of $0$ in $C^{\mathbb{N}}$ such that $V \times \{1\} \subseteq O$.

Put
$$W = \{x \in E_d : (x_n)_{n \in \mathbb{N}} \in V,\; \lVert x \rVert < 1,\; g(x) \notin U\}.$$
Because the coordinate map $E_d \to C^{\mathbb{N}}$, the norm $\lVert \cdot \rVert$, and $g : E_d \to Y$ are continuous, $W$ is open in $E_d$. If $x \in E_d$ satisfies $(x_n)_{n \in \mathbb{N}} \in V$ and $\lVert x \rVert = 1$, then $g(x) = ((x_n)_{n \in \mathbb{N}}, 1) \in (V \times \{1\}) \cap Y \subseteq O \cap Y = U$. Hence replacing $\lVert x \rVert < 1$ by $\lVert x \rVert \le 1$ leaves $W$ unchanged, showing that $W$ is also closed in $E_d$.

Moreover, $W$ is norm-bounded (by $1$). If $g(0) \notin U$, then $0 \in W$ (as $0 \in V$ and $\lVert 0 \rVert = 0 < 1$), so $W$ is a nonempty bounded clopen subset of $E_d$, contradicting the [bounded-clopen obstruction in $E_d$](../complete-erdos-space/results/clopen-unbounded.md). Thus every clopen subset of $Y$ containing $p$ also contains $g(0)$. Taking complements, $g(0)$ and $p$ belong to the same clopen subsets of $Y$. Since $g(0) = (0, 0) \ne (0, 1) = p$, the space $Y$ is not totally separated. $\blacksquare$
