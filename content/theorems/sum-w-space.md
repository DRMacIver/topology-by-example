---
name: A disjoint sum is a W-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.wSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [W-space](../properties/w-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are W-spaces.* For $x \in X$, take a winning strategy for the first player at $x$ in $X$. On $X \sqcup Y$, play the same open neighbourhoods inside the clopen summand $X$, projecting any earlier plays to $X$ by sending $Y$ to $x$. Since every legal move by the second player lies in $X$, the sequence of plays lies in $X$ and converges to $x$ in $X$, hence in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is a W-space.* Every subspace of a W-space is a W-space, so both $X$ and $Y$ are W-spaces. $\blacksquare$
