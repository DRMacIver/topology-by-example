---
name: 'Point-countable bases'
order: 12
status: lean
lean: TopologyByExample.TransversalFans.Data.pointCountable_iff
---
## Statement

The fan has a *point-countable basis*, meaning that each
point belongs to at most countably many basis elements,
if and only if some cutoff $f$ makes every $R_f(n,A)$ countable.

## Proof

*Sufficiency.* Take all $U(x,k)$ with $k\ge f(x)$,
together with the node singletons. These form a basis since
the permitted cutoffs at each tip are unbounded. Each tip
belongs to at most countably many members. A node $(n,A)$
belongs only to its singleton and the sets for $x\in R_f(n,A)$
with $f(x)\le k\le n$.

*Necessity.* The members of a point-countable basis contained
in members of a given open cover form a point-countable open
refinement. Apply the [countable cutoff criterion](countable-cuts.md). $\blacksquare$
