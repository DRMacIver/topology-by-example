---
value: false
status: lean
lean: TopologyByExample.HilbertCountableComplement.not_embeddedArcConnected
---
Since the space is [nondegenerate](nondegenerate.md), if it were connected by embedded arcs there would exist an embedding $p : I \to \ell^2$. Since $I$ is Hausdorff, there exist disjoint open subsets $u, v \subseteq I$ with $0 \in u$ and $1 \in v$. As $p$ is an embedding, $u = p^{-1}(U)$ and $v = p^{-1}(V)$ for open sets $U, V$ of the space. Both $U$ and $V$ are nonempty, so their complements are countable. Because $u \cap v = \emptyset$, the image $p(I)$ is disjoint from $U \cap V$, hence $p(I) \subseteq (\ell^2 \setminus U) \cup (\ell^2 \setminus V)$ is countable. Since $p$ is injective, $I$ would be countable, a contradiction. $\blacksquare$
