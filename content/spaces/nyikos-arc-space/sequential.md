---
value: true
status: lean
lean: TopologyByExample.NyikosArcSpace.sequentialSpace
lean_proof: "TopologyByExample.NyikosArcSpace.sequentialSpace required_pos_diamond"
---
Let $A \subseteq A(X)$ be sequentially closed; we show $A^c$ is open. On the vertex subspace and on every open edge interior, sequential openness implies openness because both $X$ and $(0, 1)$ are first countable. If $v(x) \in A^c$ and $y \neq x$, a sequence in the edge $(x, y)$ tending to $v(x)$ must eventually lie in $A^c$, giving the required edge collar. Finally, if no open neighbourhood $U \ni x$ had all edges inside $U$ contained in $A^c$, picking points from $A$ along a countable neighbourhood base at $x$ would yield a sequence in $A$ converging to $v(x)$, contradicting sequential closedness. $\blacksquare$
