---
value: true
status: lean
lean: TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
---
## Proof

Because $Y$ is an open subspace of $X$ and [$Y$ is locally connected](../hewitt-condensed-bernstein-cone/locally-connected.md), every point of $Y$ has a neighbourhood basis of connected open sets in $X$.

Now let $W$ be an open neighbourhood of $\infty$ in $X$. We show that $W$ itself is path connected, hence connected. Given any point $a \in W \cap Y$, the set $U = W \cap Y$ is an open neighbourhood of $a$ in $Y$, and some corkscrew copy $c_i : T \to Y$ attaches its upper end $a^+$ to $a$. Restricting to $c_i^{-1}(U)$ in the corkscrew-ray construction gives an injective continuous path from $a$ to $\infty$ whose image lies inside $U \cup \{\infty\} = W$. Thus every point of $W$ joins to $\infty$ by a path inside $W$, so $W$ is connected. Therefore $X$ is locally connected. $\blacksquare$
