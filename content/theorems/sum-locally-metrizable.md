---
name: A disjoint sum is locally metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-metrizable
status: lean
lean: TopologyByExample.SumExtendedTransfers.locallyMetrizableSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [locally metrizable](../properties/locally-metrizable.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are locally metrizable.* A metrizable neighbourhood of $x$ in $X$ remains a metrizable neighbourhood of $x$ in $X \sqcup Y$ because $X$ is open in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is locally metrizable.* Intersecting a metrizable neighbourhood of $x \in X$ in $X \sqcup Y$ with $X$ yields a metrizable neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
