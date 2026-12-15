---
name: 'Every space embeddable in the real line is a GO-space'
kind: implication
hypotheses: [embeddable-in-real-line]
conclusion: go-space
status: lean
lean: TopologyByExample.go_of_real_embedding
---
## Statement

Every space embeddable in the real line is a GO-space.

## Proof

Pull back the usual order along the embedding. Intersections of intervals with the image give
convex neighbourhood bases in this order. The subspace is $T_1$. $\blacksquare$
