---
property: alpha-4
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.Relabel.ranked_no_alpha
lean_proof: 'TopologyByExample.IdealPoint.System.Relabel.ranked_no_alpha h_ranked'
when: [ranked]
---
In row $n$, take infinitely many distinct labels with support
$E_n=\{t_i:i<n\}$, using the [marked labels](../results/marks.md)
and varying the ranks. The rows are disjoint. Each row converges to
$p$, since a sparse piece containing even one of its members can be
tested at that member. All the codes in the row coincide, so the
piece contains only finitely many.

Any choice of one label from each of infinitely many rows is small.
Indeed, each admitted support omits a mark $t_i$, while all but
finitely many chosen supports contain it. This gives sparsity at
every admitted label, so we can take the chosen labels as the support
of a label of higher rank. A set converging to $p$ can therefore
meet only finitely many rows. $\blacksquare$
