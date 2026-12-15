---
name: 'Locally orderable spaces have property $\alpha_1$'
kind: implication
hypotheses: [locally-orderable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.of_local_order
---
## Statement

Locally orderable spaces have property $\alpha_1$.

## Proof

Choose an orderable neighbourhood of the proposed limit. Intersecting each converging set with it
discards finitely many points from each. An [orderable space is a
GO-space](linearly-orderable-implies-go-space.md), so [the selection property holds
there](go-space-implies-alpha-1.md). The selected set converges in the whole space and omits only
finitely many points of each original set. $\blacksquare$
