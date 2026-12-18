---
name: A disjoint sum is semimetrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: semimetrizable
status: lean
lean: TopologyByExample.SumExtendedTransfers.semimetrizable_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [semimetrizable](../properties/semimetrizable.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are semimetrizable.* Both summands are $T_1$, so $X \sqcup Y$ is $T_1$. Take symmetric local neighbourhood bases $(B_n(x))$ in $X$ and $(C_n(y))$ in $Y$ (with $x' \in B_n(x) \iff x \in B_n(x')$). Defining $D_n(x) = B_n(x)$ for $x \in X$ and $D_n(y) = C_n(y)$ for $y \in Y$ yields a symmetric local neighbourhood base at every point of $X \sqcup Y$, so $X \sqcup Y$ is semimetrizable.

*If $X \sqcup Y$ is semimetrizable.* Both summands are $T_1$ subspaces, and restricting a symmetric local neighbourhood base $(D_n(z))$ of $X \sqcup Y$ to $X$ gives a symmetric local neighbourhood base at each point of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
