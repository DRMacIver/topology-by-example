---
property: alpha-1
when: [cofinal-if-small]
value: true
status: lean
lean: TopologyByExample.Alpha.PolarGap.one_of_small
lean_proof: TopologyByExample.Alpha.PolarGap.one_of_small G h_cofinal_if_small
---
If $\mathfrak t>\aleph_1$ the [general result](../results/large.md)
applies. Otherwise the [lower bound $\mathfrak t\ge\aleph_1$](../../../theorems/tower-number-uncountable.md)
gives $\mathfrak t=\aleph_1$, so the two sides satisfy the cofinality condition.

Let $S_n$ be countably infinite sets converging to the same point.
The limit is $p$ or $q$. We may remove $p,q$ from each $S_n$ since
only finitely many points of each set are lost.

At $p$ the sets [belong to $I$](../results/polars.md), so by
[cofinality](../index.md) choose $\alpha_n$ with
$S_n\subseteq^* B_{\alpha_n}$. Take a
[countable ordinal bound](../../../spaces/omega-one/results/countable-sets-bounded.md)
$\beta$ of the $\alpha_n$. Then $(\bigcup_n S_n)\cap B_\beta$
almost contains each $S_n$ and belongs to $I$.

At $q$ the sets belong to $J$. Since every $B_\alpha\in I$,
each $S_n$ belongs to $\mathcal B^\perp$. Thus
$S_n\subseteq^* A_{\alpha_n}$ for some $\alpha_n$.
For a common bound $\beta$ the set $(\bigcup_n S_n)\cap A_\beta$
almost contains each $S_n$ and belongs to $J$.
Both choices give the required
[convergence](../results/polars.md). $\blacksquare$
