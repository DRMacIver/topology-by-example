---
name: Completely linearly orderable spaces are linearly orderable
kind: implication
hypotheses: [complete-linearly-orderable]
conclusion: linearly-orderable
axioms: []
status: lean
lean: TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder
---
## Statement

Every [completely linearly orderable](../properties/complete-linearly-orderable.md)
space is [linearly orderable](../properties/linearly-orderable.md).

## Proof

If $<$ is a complete linear order whose order topology is the topology of $X$,
then $<$ is in particular a linear order whose order topology is the topology of
$X$. $\blacksquare$
