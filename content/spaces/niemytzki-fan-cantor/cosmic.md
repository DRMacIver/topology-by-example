---
value: false
status: lean
lean: TopologyByExample.NiemytzkiFanCantor.not_countableNetwork
lean_proof: "fun h => TopologyByExample.NiemytzkiFanCantor.not_countableNetwork h.2"
---
For each $c \in C$, the tangent-disc neighbourhood $U_c = X \cap (\{(c, 0)\} \cup D(c, 1))$ (where $D(c, 1)$ is the open disc of radius $1$ tangent to the $x$-axis at $(c, 0)$) is open in $X$ and meets the axis $C \times \{0\}$ only at $(c, 0)$. Any network $\mathcal{N}$ for $X$ must contain a set $A_c \in \mathcal{N}$ with $(c, 0) \in A_c \subseteq U_c$, and the assignment $c \mapsto A_c$ is injective. Since $C$ is uncountable, $X$ has no countable network, and hence is not cosmic. $\blacksquare$