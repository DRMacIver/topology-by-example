---
name: A disjoint sum is subparacompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: subparacompact
status: lean
lean: TopologyByExample.SumExtendedTransfers.subparacompactSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [subparacompact](../properties/subparacompact.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are subparacompact.* Given an open cover $\mathcal{U}$ of $X \sqcup Y$, take sequences $(\mathcal{V}_n)$ of open refinements of $\mathcal{U}|_X$ in $X$ and $(\mathcal{W}_n)$ of $\mathcal{U}|_Y$ in $Y$ witnessing subparacompactness. Setting $\mathcal{R}_n = \mathcal{V}_n \cup \mathcal{W}_n$ gives a sequence of open refinements of $\mathcal{U}$ in $X \sqcup Y$; at any point $x \in X$, the index $n$ with $\operatorname{ord}(x, \mathcal{V}_n) = 1$ also has $\operatorname{ord}(x, \mathcal{R}_n) = 1$, and likewise for $y \in Y$.

*If $X \sqcup Y$ is subparacompact.* Given an open cover $\mathcal{U}$ of $X$, apply subparacompactness of $X \sqcup Y$ to $\mathcal{U} \cup \{Y\}$ and restrict each refinement $\mathcal{R}_n$ to its traces on $X$ meeting $X$. The order at any $x \in X$ does not increase, yielding a sequence of open refinements witnessing subparacompactness of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
