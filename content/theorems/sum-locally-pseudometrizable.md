---
name: A disjoint sum is locally pseudometrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-pseudometrizable
status: lean
lean: TopologyByExample.SumExtendedTransfers.locallyPseudoMetrizableSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [locally pseudometrizable](../properties/locally-pseudometrizable.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are locally pseudometrizable.* A pseudometrizable neighbourhood of $x$ in $X$ remains a pseudometrizable neighbourhood of $x$ in $X \sqcup Y$ because $X$ is open in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is locally pseudometrizable.* Intersecting a pseudometrizable neighbourhood of $x \in X$ in $X \sqcup Y$ with $X$ yields a pseudometrizable neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
