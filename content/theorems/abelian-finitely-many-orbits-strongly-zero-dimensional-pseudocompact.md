---
name: Pseudocompactness from clopen separation and finitely many commuting orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, strongly-zero-dimensional]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.AbelianClopens.pseudocompact
---
## Statement

Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $X$ is abelian and has [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md),
then $X$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

There are finitely many quasicomponents by the
[two-quasicomponent bound](abelian-orbit-quasicomponents.md).
Fibres of a continuous real function are zero sets. Any two distinct
nonempty fibres can therefore be separated by a clopen set. The
function is constant on each quasicomponent, so it has finite image
and is bounded. $\blacksquare$
