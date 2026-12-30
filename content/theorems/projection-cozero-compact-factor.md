---
name: Projections along compact factors preserve cozero sets
kind: general
concerns: {properties: [cozero-complemented, compact]}
status: lean
lean: TopologyByExample.StarUltrafilters.project_cozero
---
## Statement

If $Y$ is a nonempty compact space, the first projection of a
cozero set in $K\times Y$ is cozero in $K$.

## Proof

Write the cozero set as $\{(k,y):g(k,y)\ne 0\}$ for a continuous
real function $g$. The function $k\mapsto\max_{y\in Y}|g(k,y)|$
is continuous by compactness. Indeed, the condition that the maximum
exceeds $r$ is open by fixing a witness $y$. The condition that it is
less than $r$ is open by the tube lemma. This maximum is nonzero
exactly on the projection. $\blacksquare$
