---
name: A disjoint sum is semi-Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: semi-hausdorff
status: lean
lean: TopologyByExample.SumExtendedTransfers.semiHausdorffSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [semi-Hausdorff](../properties/semi-hausdorff.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are semi-Hausdorff.* Because $X$ and $Y$ are clopen in $X \sqcup Y$, a subset $W \subseteq X \sqcup Y$ is regular open in $X \sqcup Y$ if and only if $W \cap X$ is regular open in $X$ and $W \cap Y$ is regular open in $Y$. Two points in different summands are separated by the clopen, hence regular open, summand $X$ or $Y$. Two distinct points in $X$ are separated by a regular open subset $U \subseteq X$, which is regular open in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points in $Y$.

*If $X \sqcup Y$ is semi-Hausdorff.* Distinct points $x, x' \in X$ are separated by a regular open subset $W$ of $X \sqcup Y$, whose trace $W \cap X$ is regular open in $X$ and separates $x$ from $x'$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
