---
name: A disjoint sum has open components iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: open-components
status: lean
lean: TopologyByExample.SumExtendedTransfers.openComponents_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [open components](../properties/open-components.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have open components.* Every point $x \in X$ has a connected neighbourhood in $X$, which remains a connected neighbourhood in $X \sqcup Y$ because $X$ is open in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ has open components.* Let $x \in X$, and let $N$ be a connected neighbourhood of $x$ in $X \sqcup Y$. Because $X$ and $Y$ are disjoint open sets covering $N$ and $x \in N \cap X$, connectedness forces $N \subseteq X$. Thus $N$ is a connected neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
