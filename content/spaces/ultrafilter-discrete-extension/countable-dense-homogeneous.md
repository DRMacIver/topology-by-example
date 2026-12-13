---
value: true
status: lean
lean: TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
---
## Proof

Let $D_1, D_2 \subseteq X$ be countable dense subsets. Every dense subset meets $\mathbb{N}$ in a member of $F$ (otherwise its complement in $\mathbb{N}$ would be a nonempty open set disjoint from it), so $A = D_1 \cap D_2 \cap \mathbb{N} \in F$ is infinite. Splitting $A$ into two disjoint infinite sets $A_0 \sqcup A_1$, whichever piece belongs to $F$ yields an $F$-large subset $B \subseteq A$ whose relative complement $C = A \setminus B$ is infinite. Then $D_1 \setminus B$ and $D_2 \setminus B$ are both countably infinite, while $X \setminus D_1$ and $X \setminus D_2$ both have cardinality $\aleph_1$. Combining the identity on $B$ with bijections $D_1 \setminus B \to D_2 \setminus B$ and $X \setminus D_1 \to X \setminus D_2$ produces a bijection of $X$ fixing $B \in F$ pointwise (hence a homeomorphism) and mapping $D_1$ onto $D_2$. $\blacksquare$
