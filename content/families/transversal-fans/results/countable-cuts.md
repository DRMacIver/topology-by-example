---
name: 'A countable cutoff criterion'
order: 11
status: lean
lean: TopologyByExample.TransversalFans.Data.metaLindelof_iff
---
## Statement

The fan is [meta-Lindelöf](../../../properties/meta-lindelof.md)
if and only if some cutoff $f$ makes $R_f(n,A)$ countable for
every node.

## Proof

*Sufficiency.* [Increase the cutoffs](refine-cover.md)
to refine an arbitrary open cover. Each node belongs to its
singleton and at most countably many tip neighbourhoods.
Each tip belongs to exactly one set.

*Necessity.* Take a point-countable open refinement of the
cover by all $U(x,0)$ and node singletons. The
[cutoff from this refinement](refinement.md) leaves only
countably many tips at each node since they correspond to
distinct members through that node. $\blacksquare$
