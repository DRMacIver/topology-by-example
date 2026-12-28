---
name: σ-discreteness of strongly star-Lindelöf submaximal spaces
kind: implication
hypotheses: [submaximal, strongly-star-lindelof]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_stronglyStarLindelof
---
## Statement

Every [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
[submaximal](../properties/submaximal.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Let $D$ be the set of nonisolated points. In every nonempty open set
there is either an isolated point or a
[nonempty open subset that is meagre](submaximal-strong-star-nowhere-dense-cover.md).
In either case some nonempty open subset meets $D$ in a meagre set.
By the [local criterion](local-criterion-for-meagreness.md), $D$ itself
is meagre.

Each nowhere dense set is [discrete](nodec-iff-nowhere-dense-discrete.md)
by the [nodec property](submaximal-implies-nodec.md). Thus we can cover
$D$ by countably many discrete sets. Add the set of all isolated points
to cover the whole space. $\blacksquare$
