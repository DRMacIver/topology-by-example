---
name: Fixed points from failure of pseudonormality in dimension one
kind: implication
hypotheses: [artinian, countably-compact, coherent, countable-homeomorphism-group,
  abelian-homeomorphism-group, connected, dim-at-most-one, ~compact, ~has-isolated-point,
  ~pseudonormal]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_not_pseudonormal
---
## Statement

Suppose $X$ is a connected [Artinian](../properties/artinian.md) space
of [dimension at most one](../properties/dim-at-most-one.md), with a
countable abelian homeomorphism group and no isolated points.
Assume it is [coherent](../properties/coherent.md) and
[countably compact](../properties/countably-compact.md) but noncompact.
If $X$ fails [pseudonormality](../properties/pseudonormal.md), it has
the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

A fixed-point-free homeomorphism would force every compact closed set
to be empty by the [exchanged pair theorem](artinian-exchanged-pair.md).
But a failure of pseudonormality requires a nonempty countable closed
set. Such a set is countably compact as a closed subspace and Lindelöf
by countability, hence compact. $\blacksquare$
