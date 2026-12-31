---
value: true
status: lean
lean: TopologyByExample.SigmaPseudoArc.omegaBounded
---
Let $S \subseteq \Sigma(\mathbb{R}, P)$ be countable. The union $J = \bigcup_{x \in S} \operatorname{supp}(x)$ is a countable subset of $\mathbb{R}$, so $S$ is contained in the face $K_J = \{x \in \Sigma(\mathbb{R}, P) : \operatorname{supp}(x) \subseteq J\}$. Because $K_J$ is homeomorphic to the product $P^J$ of copies of the [compact](../pseudo-arc/compact.md) space $P$, it is compact by Tychonoff's theorem, and hence closed in the [Hausdorff](t2.md) space $\Sigma(\mathbb{R}, P)$. Therefore $\overline{S}$ is a closed subset of $K_J$, and so is compact. $\blacksquare$
