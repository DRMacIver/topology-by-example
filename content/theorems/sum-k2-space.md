---
name: A disjoint sum is a k₂-space iff both summands are
kind: transfer
lean_universe: shared
operator: sum
rule: iff-all
property: k2-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.compactlyGeneratedSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [$k_2$-space](../properties/k2-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $k_2$-spaces.* Let $A \subseteq X \sqcup Y$ have closed preimage under every continuous map from a compact Hausdorff space into $X \sqcup Y$. Composing maps into $X$ with the inclusion $X \hookrightarrow X \sqcup Y$ shows that $A \cap X$ has closed preimage under every continuous map from a compact Hausdorff space into $X$, so $A \cap X$ is closed in $X$. Likewise $A \cap Y$ is closed in $Y$, so $A$ is closed in $X \sqcup Y$.

*If $X \sqcup Y$ is a $k_2$-space.* Let $A \subseteq X$ have closed preimage under every continuous map from a compact Hausdorff space into $X$. For any compact Hausdorff space $K$ and continuous $f : K \to X \sqcup Y$, the preimage $K_1 = f^{-1}(X)$ is closed in $K$, hence compact Hausdorff, and $f|_{K_1} : K_1 \to X$ is continuous, so $f^{-1}(A) = (f|_{K_1})^{-1}(A)$ is closed in $K_1$ and therefore in $K$. Hence $A$ is closed in $X \sqcup Y$ and thus in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
