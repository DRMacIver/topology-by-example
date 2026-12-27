---
name: 'Intersection with analytic sets'
order: 2
status: lean
lean: TopologyByExample.JonesGraph.Hits.analytic
---
## Statement

If $S\subseteq\mathbb R^2$ meets every closed set with uncountable
first projection, it meets every analytic set with uncountable
first projection.

## Proof

Apply the [compact witness lemma](compact-witness.md) to the first
projection on the analytic set. The resulting compact subset is
closed in the plane and still has uncountable first projection. $\blacksquare$
