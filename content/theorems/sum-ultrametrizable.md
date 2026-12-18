---
name: A disjoint sum is ultrametrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: ultrametrizable
status: lean
lean: TopologyByExample.SumExtendedTransfers.ultrametrizableSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [ultrametrizable](../properties/ultrametrizable.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are ultrametrizable.* Let $d_X$ and $d_Y$ be compatible ultrametrics on $X$ and $Y$. Define $d$ on $X \sqcup Y$ by $d(x, x') = \min(d_X(x, x'), 1)$ on $X$, $d(y, y') = \min(d_Y(y, y'), 1)$ on $Y$, and $d(x, y) = d(y, x) = 2$ for $x \in X$ and $y \in Y$. Positivity, symmetry, and definiteness hold on each summand and across summands. For the strong triangle inequality, $\min(\max(a, b), 1) = \max(\min(a, 1), \min(b, 1))$ gives it within each summand, and any triple crossing summands has at least one distance equal to $2$, which dominates every distance value. Balls of radius $\varepsilon \in (0, 1)$ lie inside a single summand and coincide with the balls of $d_X$ or $d_Y$, so $d$ induces the sum topology.

*If $X \sqcup Y$ is ultrametrizable.* Restricting a compatible ultrametric on $X \sqcup Y$ to either summand yields a compatible ultrametric on that summand. $\blacksquare$
