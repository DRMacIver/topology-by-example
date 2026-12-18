---
name: A disjoint sum is locally Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-hausdorff
status: lean
lean: TopologyByExample.SumExtendedTransfers.locallyHausdorffSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [locally Hausdorff](../properties/locally-hausdorff.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are locally Hausdorff.* A Hausdorff neighbourhood of $x$ in $X$ embeds openly into $X \sqcup Y$, giving a Hausdorff neighbourhood of $x$ in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is locally Hausdorff.* Intersecting a Hausdorff neighbourhood of $x \in X$ in $X \sqcup Y$ with $X$ yields a Hausdorff neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
