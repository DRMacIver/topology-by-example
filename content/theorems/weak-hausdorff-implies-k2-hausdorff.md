---
name: A space that is weak Hausdorff is $k_2$-Hausdorff
kind: implication
hypotheses:
- weak-hausdorff
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.f15_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f15_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is weak Hausdorff](../properties/weak-hausdorff.md), then $X$ [is $k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

Let $f,g : K\to X$ be continuous with $K$ compact Hausdorff.
Suppose $f(z)\ne g(z)$. Since [weak Hausdorff spaces are T₁](weak-hausdorff-implies-t1.md),
the fibre $f^{-1}(\{g(z)\})$ is closed in $K$ and misses $z$.
By [normality of compact Hausdorff spaces](compact-t2-implies-normal.md)
there is a closed neighbourhood $C$ of $z$ disjoint from this fibre.

The subspace $C$ is compact Hausdorff, so $f(C)$ is closed in $X$ by
the weak Hausdorff property. Hence
$\operatorname{int}_K C\cap g^{-1}(X\setminus f(C))$ is an open
neighbourhood of $z$ on which $f$ and $g$ differ everywhere. Their
coincidence set is therefore closed in $K$. $\blacksquare$
