---
value: false
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.not_countableChainCondition
---
We construct uncountably many pairwise disjoint nonempty open subsets of $X$. In the Tychonoff corkscrew $T$, fix an isolated ordinary point $p$ in the quadrant $P_0$ lying off the glued edges (for instance, the point $(0, 0)$ of $P_0$). Because $T$ is Hausdorff and $\{p\}$ is closed, we can choose disjoint open neighbourhoods $A_-$ of $a^-$ and $A_+$ of $a^+$ in $T$ that both exclude $p$.

For each $i < \omega_1$, form a set $O_i \subseteq X$ by [expanding through attached ends](results/neighbourhoods.md) with the single nonempty seed $S_i = \{p\}$ in copy $T_i$ (and $S_j = \emptyset$ for $j \ne i$), using the same open end neighbourhoods $A_-$ and $A_+$ in every copy $T_j$. Since every seed and every end neighbourhood is open, each $O_i$ is open in $X$, and it is nonempty because $q_i(p) \in O_i$.

To see that the sets $O_i$ are pairwise disjoint, notice that every point $z \in O_i$ is reached in finitely many steps from the seed $q_i(p)$: either $z = q_i(p)$ (in which case $z$ has representative $p$ in its copy), or $z$ is an ordinary point of some copy $T_j$ belonging to $A_-$ or $A_+$ whose corresponding attached point $q_j(a^-)$ or $q_j(a^+)$ was reached at an earlier step. Because $A_-$ and $A_+$ are disjoint and neither contains $p$, these two cases are mutually exclusive and, in the second case, the triggering end $e \in \{a^-, a^+\}$ (and hence the preceding point $q_j(e)$) is uniquely determined by $z$. Therefore, if $z \in O_i \cap O_{i'}$, induction on the number of steps needed to reach $z$ in $O_i$ shows that the seed points coincide: $q_i(p) = q_{i'}(p)$, whence $i = i'$. $\blacksquare$
