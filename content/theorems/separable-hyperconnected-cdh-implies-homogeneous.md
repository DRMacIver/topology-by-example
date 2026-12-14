---
name: Separable hyperconnected countable dense homogeneous spaces are homogeneous
kind: implication
hypotheses: [separable, hyperconnected, countable-dense-homogeneous]
conclusion: homogeneous
status: lean
lean: TopologyByExample.homogeneousSpace_of_separable_preirreducible_cdh
---
## Statement

Every [separable](../properties/separable.md), [hyperconnected](../properties/hyperconnected.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [homogeneous](../properties/homogeneous.md).

## Proof

Let $D$ be a countable dense subset of $X$. For any point $p \in X$ with homeomorphism orbit $O(p)$, the difference $D \setminus O(p)$ cannot be dense: otherwise countable dense homogeneity would provide a self-homeomorphism carrying $\{p\} \cup (D \setminus O(p))$ onto $D \setminus O(p)$, mapping $p$ into $D \setminus O(p)$ despite $O(p)$ being invariant under all self-homeomorphisms. Hence $U_p = X \setminus \overline{D \setminus O(p)}$ is a nonempty open set satisfying $U_p \cap D \subseteq O(p)$. Given any two points $x, y \in X$, hyperconnectedness guarantees that $U_x \cap U_y$ is nonempty and open, so density of $D$ yields a point $z \in U_x \cap U_y \cap D \subseteq O(x) \cap O(y)$, whence $O(x) = O(y)$. $\blacksquare$
