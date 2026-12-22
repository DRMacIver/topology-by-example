---
name: A covering dichotomy for a completely normal space with a moving pair of components
kind: implication
hypotheses: [alexandrov, completely-normal, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property, ~lindelof]
conclusion: countably-compact
status: lean
lean: TopologyByExample.PointStabilizers.countablyCompact_of_moving
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[Alexandrov space](../properties/alexandrov.md) with a point of
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and a fixed-point-free homeomorphism. If $X$ is not Lindelöf then
it is countably compact.

## Proof

An Alexandrov space is locally path connected. By the
[component bound](trivial-stabilizer-fixed-point-free-components.md),
one component $C$ and a homeomorphic image of $C$ cover $X$.
Thus $C$ cannot be Lindelöf. As a component of a normal P-space,
$C$ is [ultraconnected](normal-p-space-ultraconnected-components.md).
It inherits complete normality, so the
[covering dichotomy](completely-normal-ultraconnected-cover-dichotomy.md)
makes $C$ countably compact. A finite union of countably compact
subspaces is countably compact. $\blacksquare$
