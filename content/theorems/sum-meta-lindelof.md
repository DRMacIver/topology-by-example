---
name: A disjoint sum is meta-Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: meta-lindelof
status: lean
lean: TopologyByExample.SumExtendedTransfers.metaLindelofSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [meta-Lindelöf](../properties/meta-lindelof.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are meta-Lindelöf.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, take point-countable open refinements $\mathcal{V}$ of $\mathcal{U}|_X$ in $X$ and $\mathcal{W}$ of $\mathcal{U}|_Y$ in $Y$. Their union $\mathcal{V} \cup \mathcal{W}$ is a point-countable open refinement of $\mathcal{U}$ in $X \sqcup Y$.

*If $X \sqcup Y$ is meta-Lindelöf.* Given an open cover $\mathcal{U}$ of $X$, take a point-countable open refinement of $\mathcal{U} \cup \{Y\}$ in $X \sqcup Y$ and restrict to its nonempty traces on $X$. This produces a point-countable open refinement of $\mathcal{U}$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
