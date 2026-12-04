---
name: Weakly locally compact Hausdorff biconnected spaces have at most one point
kind: implication
hypotheses: [weakly-locally-compact, t2, biconnected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[Hausdorff](../properties/t2.md) [biconnected](../properties/biconnected.md) space
has [at most one point](../properties/subsingleton.md).

## Proof

Suppose for contradiction that a weakly locally compact Hausdorff biconnected space
$X$ has two distinct points $x \neq y$. Choose a compact neighbourhood $K$ of $x$
that does not contain $y$, and let $U = \operatorname{int}(K)$ be its interior. By
the boundary-bumping argument in the one-point compactification $X^+$ (which is
compact Hausdorff and connected), the connected component $C_x$ of $x$ in $K$ meets
$K \setminus U$ and is therefore a nondegenerate compact connected subset of $X$.
Repeating the construction with a compact neighbourhood $L$ of $y$ disjoint from $K$
produces a second nondegenerate connected subset $C_y \subseteq L$ disjoint from
$C_x$, contradicting biconnectedness. $\blacksquare$
