---
name: A disjoint sum is a k₃-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k3-space
status: lean
lean: TopologyByExample.CompactTests.kThree_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a
[$k_3$-space](../properties/k3-space.md) if and only if both summands are.

## Proof

*From the summands to the sum.* Suppose both summands are $k_3$-spaces. Let $A$ be a subset of the
sum whose intersection with each compact Hausdorff subspace is closed in that
subspace. Each compact Hausdorff subspace of $X$ is also one of the sum, so
$A \cap X$ is closed in $X$. The same holds for $Y$, giving closedness of $A$.

*From the sum to each summand.* Suppose the sum is a $k_3$-space. Let $B \subseteq X$ meet every
compact Hausdorff subspace of $X$ in a relatively closed set. For each compact
Hausdorff subspace $K$ of the sum, $K \cap X$ is closed in $K$, hence compact
Hausdorff. Thus $B \cap K$ is closed in $K \cap X$ and therefore in $K$.
It follows that $B$ is closed in the sum and hence in $X$. Exchanging the
roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
