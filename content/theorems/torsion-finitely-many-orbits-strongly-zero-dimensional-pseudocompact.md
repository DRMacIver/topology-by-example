---
name: Pseudocompactness from clopen separation and finitely many orbits of periodic homeomorphisms
kind: implication
hypotheses: [torsion-homeomorphism-group, finitely-many-orbits, strongly-zero-dimensional]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ClopenPartitions.pseudocompact_of_torsion
---
## Statement

Suppose $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).
If its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [pseudocompact](../properties/pseudocompact.md).

## Proof

Every locally constant function on $X$
[takes only finitely many values on each orbit](torsion-homeomorphism-group-clopen-partition.md).
There are only finitely many orbits, so its whole image is finite.
In a strongly zero-dimensional space this
[implies pseudocompactness](strongly-zero-dimensional-clopen-partitions-pseudocompact.md).
$\blacksquare$
