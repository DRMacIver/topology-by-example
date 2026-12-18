---
name: A disjoint sum is ultraparacompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: ultraparacompact
status: lean
lean: TopologyByExample.SumExtendedTransfers.ultraparacompactSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [ultraparacompact](../properties/ultraparacompact.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are ultraparacompact.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, refine $\mathcal{U}|_X$ by a pairwise disjoint open cover $\mathcal{V}$ of $X$ and $\mathcal{U}|_Y$ by a pairwise disjoint open cover $\mathcal{W}$ of $Y$. Then $\mathcal{V} \cup \mathcal{W}$ is a pairwise disjoint open refinement of $\mathcal{U}$ covering $X \sqcup Y$.

*If $X \sqcup Y$ is ultraparacompact.* Given an open cover $\mathcal{U}$ of $X$, refine $\mathcal{U} \cup \{Y\}$ by a pairwise disjoint open cover of $X \sqcup Y$ and take the nonempty traces on $X$. This yields a pairwise disjoint open refinement of $\mathcal{U}$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
