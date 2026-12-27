---
name: 'Splitting every vertex into two'
order: 24
status: lean
lean: TopologyByExample.MooreGraphs.Data.split_separated_iff
---
## Statement

Take two copies $V_L,V_R$ of $V$. Replace each edge $(x,y,i,j)$
by $(x_L,y_R,i,j)$, keeping its two levels. In this *split graph*
some cutoff separates all vertices if and only if some cutoff
separates all vertices in the original graph.

## Proof

*Sufficiency.* Use the original cutoff on both copies.

*Necessity.* Assign to each $x$ the larger of the two cutoffs
at $x_L$ and $x_R$. An edge reaching the new cutoffs at both
ends would also reach the old cutoffs in the split graph. $\blacksquare$
