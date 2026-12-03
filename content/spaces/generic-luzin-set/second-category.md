---
value: true
status: lean
lean: TopologyByExample.GenericLuzinSpace.secondCategory
lean_proof: TopologyByExample.GenericLuzinSpace.secondCategory required_pos_ch
---
Because $H$ contains $\mathbb{Q}$, it is dense in $\mathbb{R}$. Consequently, every set $A \subseteq H$ that is nowhere dense in $H$ is also nowhere dense in $\mathbb{R}$: if a nonempty open subset $U \subseteq \mathbb{R}$ were contained in the closure of $A$ in $\mathbb{R}$, then $U \cap H$ would be a nonempty open subset of $H$ contained in the closure of $A$ in $H$, a contradiction. Therefore every meagre subset of $H$ is meagre in $\mathbb{R}$, and hence countable by the [Luzin property](results/construction.md). Since $H$ is [uncountable](results/construction.md), it is not meagre in itself and is therefore of second category. $\blacksquare$
