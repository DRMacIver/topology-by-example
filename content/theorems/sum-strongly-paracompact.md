---
name: A disjoint sum is strongly paracompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strongly-paracompact
status: lean
lean: TopologyByExample.SumExtendedTransfers.stronglyParacompactSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [strongly paracompact](../properties/strongly-paracompact.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are strongly paracompact.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, take star-finite open refinements $\mathcal{V}$ of $\mathcal{U}|_X$ in $X$ and $\mathcal{W}$ of $\mathcal{U}|_Y$ in $Y$. Since members of $\mathcal{V}$ are disjoint from members of $\mathcal{W}$, the union $\mathcal{V} \cup \mathcal{W}$ is a star-finite open refinement of $\mathcal{U}$ in $X \sqcup Y$.

*If $X \sqcup Y$ is strongly paracompact.* Given an open cover $\mathcal{U}$ of $X$, take a star-finite open refinement $\mathcal{R}$ of $\mathcal{U} \cup \{Y\}$ in $X \sqcup Y$ and restrict to the nonempty traces on $X$. Each trace $R \cap X$ meets only traces of members of $\mathcal{R}$ that already meet $R$, so the restricted refinement is star-finite in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
