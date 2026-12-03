---
value: true
status: lean
lean: TopologyByExample.SpecialLuzinSpace.secondCategory
lean_proof: TopologyByExample.SpecialLuzinSpace.secondCategory required_pos_ch
---
Any subset $A \subseteq L$ that is nowhere dense in $L$ is also nowhere dense in $G = \mathbb{Z}^{\mathbb{N}}$: if a nonempty open set $V \subseteq G$ lay in the closure of $A$ in $G$, then $V$ would meet $A \subseteq L$, so $V \cap L$ would be a nonempty open subset of $L$ contained in the closure of $A$ in $L$, a contradiction. Consequently, every meagre subset of $L$ is meagre in $G$, and hence countable by the [Luzin property](results/construction.md). Since $L$ is uncountable, it cannot be meagre in itself, so $L$ is of second category. $\blacksquare$
