---
name: Limit point compact R₁ spaces are collectionwise Hausdorff
kind: implication
hypotheses: [limit-point-compact, r1]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_of_limitPointCompact_of_r1Space
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md) [R₁](../properties/r1.md) space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $X$ be a limit point compact R₁ space and let $D \subseteq X$ be a closed discrete subset.

If $D$ were infinite, limit point compactness would give an accumulation point $x$ of $D$. Then $x \in \overline{D} = D$, while discreteness of $D$ provides an open neighbourhood $U$ of $x$ with $U \cap D = \{x\}$, contradicting that $x$ is an accumulation point of $D$. Hence $D$ is finite.

For any two distinct points $x, y \in D$, discreteness of $D$ provides an open neighbourhood $U$ of $y$ disjoint from $\{x\}$, so $x$ does not specialize to $y$ and $x, y$ are topologically distinguishable. Because $X$ is R₁, there exist disjoint open sets $A_{x,y}$ and $B_{x,y}$ with $x \in A_{x,y}$ and $y \in B_{x,y}$. As $D$ is finite, the finite intersections
$$
W_x = \bigcap_{y \in D \setminus \{x\}} \bigl(A_{x,y} \cap B_{y,x}\bigr) \qquad (x \in D)
$$
are open, contain $x$, and are pairwise disjoint since $W_x \subseteq A_{x,y}$ and $W_y \subseteq B_{x,y}$ for $x \neq y$. $\blacksquare$
