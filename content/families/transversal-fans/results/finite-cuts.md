---
name: 'A finite cutoff criterion'
order: 10
status: lean
lean: TopologyByExample.TransversalFans.Data.metacompact_iff
---
## Statement

The fan is [metacompact](../../../properties/metacompact.md)
if and only if some cutoff $f$ makes $R_f(n,A)$ finite for
every node $(n,A)$.

## Proof

*Sufficiency.* Use [increasing cutoffs](refine-cover.md)
to refine a given open cover. Each tip belongs to one chosen set.
At each node there are only finitely many incident tip
neighbourhoods and the node singleton.

*Necessity.* Take a point-finite open refinement of the cover
by all $U(x,0)$ and node singletons. In the resulting
[cutoff](refinement.md) each tip retained at a given node
accounts for a distinct refining set through that node. $\blacksquare$
