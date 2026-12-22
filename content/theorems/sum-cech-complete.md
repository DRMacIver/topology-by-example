---
name: A disjoint sum is Čech-complete iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: cech-complete
status: lean
lean: TopologyByExample.SumExtendedTransfers.cechCompleteSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [Čech-complete](../properties/cech-complete.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are Čech-complete.* Both summands are Tychonoff, so $X \sqcup Y$ is Tychonoff. Take complete sequences of open covers $(\mathcal{U}_n)$ of $X$ and $(\mathcal{V}_n)$ of $Y$, and form the open covers $\mathcal{W}_n = \mathcal{U}_n \cup \mathcal{V}_n$ of $X \sqcup Y$. Every ultrafilter $\mathcal{F}$ on $X \sqcup Y$ contains either $X$ or $Y$; if $X \in \mathcal{F}$ and $\mathcal{F}$ meets each $\mathcal{W}_n$ in a member of $\mathcal{F}$, that member must come from $\mathcal{U}_n$, so the trace of $\mathcal{F}$ on $X$ converges to a point of $X$, and hence $\mathcal{F}$ converges in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles $Y \in \mathcal{F}$.

*If $X \sqcup Y$ is Čech-complete.* Each summand is a subspace of a Tychonoff space, hence Tychonoff. Restricting a complete sequence of open covers of $X \sqcup Y$ to $X$ yields a sequence of open covers of $X$: any ultrafilter on $X$ containing a member of each restricted cover pushes forward to an ultrafilter on $X \sqcup Y$ that converges to a point of $X \sqcup Y$, which must lie in the clopen set $X$ and therefore limits the original ultrafilter in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
