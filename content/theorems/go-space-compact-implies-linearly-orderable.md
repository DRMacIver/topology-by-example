---
name: 'Compact GO-spaces are linearly orderable'
kind: implication
hypotheses: [go-space, compact]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.orderable_of_compact
cross_ids:
  pi-base: [T000125]
---
## Statement

Every compact GO-space is linearly orderable.

## Proof

The strict rays are open. Indeed, at a point below $a$ choose a
convex neighbourhood missing $a$, using $T_1$. It lies entirely below
$a$. The same argument works above $a$.

Thus the identity map from the given topology to the order topology
is continuous. It is a bijection from a compact space to a Hausdorff
space and hence a homeomorphism.
$\blacksquare$
