---
name: 'Permuting an isolated sequence'
kind: general
concerns:
  properties: [t2, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.IsolatedSequences.permute
---
## Statement

Suppose $(a_n)$ is a convergent sequence of distinct isolated
points of a Hausdorff space $X$. Every permutation of the terms,
extended by the identity elsewhere, is a homeomorphism of $X$.

## Proof

Permuting the terms leaves the limit unchanged since the set of
indices outside each neighbourhood of the limit remains finite.
Apply the [continuity criterion](isolated-sequences-continuity.md)
with both sequences equal to $(a_n)$, first to the permutation
and then to its inverse. $\blacksquare$
