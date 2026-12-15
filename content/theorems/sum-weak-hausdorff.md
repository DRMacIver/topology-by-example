---
name: A disjoint sum is weak Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weak-hausdorff
status: lean
lean: TopologyByExample.SatX2.weakHausdorff_sum_iff
---
## Statement

$X \sqcup Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) if and only if $X$ and $Y$ are both weak Hausdorff.

## Proof

*If $X$ and $Y$ are weak Hausdorff.* Let $K$ be compact Hausdorff and $g : K \to X \sqcup Y$ continuous. The sets $K_X = g^{-1}(X)$ and $K_Y = g^{-1}(Y)$ are complementary clopen subsets of $K$, hence compact Hausdorff, and $g$ restricts to continuous maps $g_X : K_X \to X$ and $g_Y : K_Y \to Y$. The image of $g$ is the union of the images of $g_X$ and $g_Y$ under the two inclusions. Each image is closed in its summand, because the summand is weak Hausdorff, and a closed subset of a summand is closed in the sum. So the image of $g$ is closed.

*If $X \sqcup Y$ is weak Hausdorff.* Let $g : K \to X$ be continuous with $K$ compact Hausdorff. The image of $g$ in $X \sqcup Y$ is closed, and the image of $g$ in $X$ is the preimage of that closed set under the inclusion, which is continuous. The argument for $Y$ is the same. $\blacksquare$
