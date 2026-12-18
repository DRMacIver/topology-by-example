---
name: A disjoint sum is para-Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: para-lindelof
status: lean
lean: TopologyByExample.SumExtendedTransfers.paraLindelofSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [para-Lindelöf](../properties/para-lindelof.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are para-Lindelöf.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, take locally countable open refinements $\mathcal{V}$ of $\mathcal{U}|_X$ in $X$ and $\mathcal{W}$ of $\mathcal{U}|_Y$ in $Y$. Their union $\mathcal{V} \cup \mathcal{W}$ is an open refinement of $\mathcal{U}$, and any neighbourhood in $X$ meeting countably many members of $\mathcal{V}$ is a neighbourhood in $X \sqcup Y$ meeting no member of $\mathcal{W}$, and symmetrically for $Y$.

*If $X \sqcup Y$ is para-Lindelöf.* Given an open cover $\mathcal{U}$ of $X$, take a locally countable open refinement of $\mathcal{U} \cup \{Y\}$ in $X \sqcup Y$ and restrict to its nonempty traces on $X$. Intersecting the witnessing neighbourhoods with $X$ shows that the restricted refinement is locally countable in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
