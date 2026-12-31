---
property: alpha-2
when: [partitions]
value: true
status: lean
lean: TopologyByExample.Alpha.PolarGap.two_of_partitions
lean_proof: TopologyByExample.Alpha.PolarGap.two_of_partitions G h_partitions
---
If $\mathfrak t>\aleph_1$ then [the space has $\alpha_1$](../results/large.md).
Almost containing an infinite set suffices to meet it infinitely.
The [tower number is uncountable](../../../theorems/tower-number-uncountable.md),
so it remains to consider $\mathfrak t=\aleph_1$. In this case
[the partition captures every infinite subset of $\mathbb N$](../../two-sided-gaps/results/existence.md).

Let $S_n$ be countably infinite sets converging to one point.
That point must be $p$ or $q$. We may remove $p,q$ from each set.

*At $p$.* Each $S_n$ [belongs to $I$](../results/polars.md), hence
meets each $A_\alpha$ only finitely. By capture some $B_{\alpha_n}$
meets it infinitely. Choose a
[countable ordinal bound](../../../spaces/omega-one/results/countable-sets-bounded.md)
$\beta$ of all $\alpha_n$. Since $B_{\alpha_n}\subseteq^* B_\beta$,
the set $(\bigcup_n S_n)\cap B_\beta$ meets each $S_n$ infinitely.
It belongs to $I$ and hence converges to $p$.

*At $q$.* Each $S_n$ belongs to $J$ and cannot belong to $I$,
since every member of $J$ meets every member of $I$ only finitely.
Thus some $A_{\alpha_n}$ meets $S_n$ infinitely.
For a common bound $\beta$ the set $(\bigcup_n S_n)\cap A_\beta$
meets each $S_n$ infinitely and belongs to $J$, so it converges to $q$.
$\blacksquare$
