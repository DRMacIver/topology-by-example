---
name: A disjoint sum is submetacompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.SumExtendedTransfers.submetacompactSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [submetacompact](../properties/submetacompact.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are submetacompact.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, take sequences $(\mathcal{V}_n)$ and $(\mathcal{W}_n)$ of open refinements of $\mathcal{U}|_X$ and $\mathcal{U}|_Y$ witnessing submetacompactness in $X$ and $Y$. Setting $\mathcal{R}_n = \mathcal{V}_n \cup \mathcal{W}_n$ gives a sequence of open refinements of $\mathcal{U}$ in $X \sqcup Y$; every point in $X$ belongs to finitely many members of $\mathcal{V}_n$ (hence of $\mathcal{R}_n$) for some $n$, and likewise for every point in $Y$.

*If $X \sqcup Y$ is submetacompact.* Given an open cover $\mathcal{U}$ of $X$, apply submetacompactness of $X \sqcup Y$ to $\mathcal{U} \cup \{Y\}$ and take the traces on $X$ of members meeting $X$. At every $x \in X$, an index $n$ with finitely many members containing $x$ in $X \sqcup Y$ gives finitely many restricted members containing $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
