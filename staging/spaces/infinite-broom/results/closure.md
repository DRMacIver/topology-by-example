---
name: The closure of the infinite broom is the closed infinite broom
status: lean
lean: TopologyByExample.Broom.closure_infiniteBroom
order: 1
---
## Statement

The closure of $B$ in the plane is the
[closed infinite broom](../../closed-infinite-broom/index.md)
$$C = \bigcup_{n \in \mathbb{N}} L_n \cup \bigl([0, 1] \times \{0\}\bigr).$$

## Proof

The set $C$ is [compact](../../closed-infinite-broom/compact.md), hence closed in the plane, and it
contains $B$; so $\overline{B} \subseteq C$. Conversely, each bristle lies in $B$, and each point
$(x, 0)$ with $0 \le x \le 1$ is the limit of the points $(x, x/(n + 1))$ of the bristles $L_n$, so
it lies in $\overline{B}$. Hence $C \subseteq \overline{B}$. $\blacksquare$
