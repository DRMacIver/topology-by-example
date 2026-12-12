---
name: Cardinality
status: lean
lean: TopologyByExample.DispersionCardinality.nonUrysohnTree_card
order: 10
---
## Statement

The tree has cardinality $\aleph_1$.

## Proof

The ultrafilter plank is a subset of the product of $\omega_1+1$ with a countable set. Its half-corkscrew uses only countably many copies of this plank and one additional point, so there are at most $\aleph_1$ ordinary half-corkscrew points. Stage zero is countable. Every node is specified by a stage-zero ancestor and a finite list of ordinary points, giving at most $\aleph_1$ nodes.

Conversely, in the half-corkscrew attached at $a_0$, take the points of the first plank with coordinates $(\alpha,\infty)$ for $\alpha<\omega_1$. These are distinct ordinary points, so they give $\aleph_1$ distinct children.
