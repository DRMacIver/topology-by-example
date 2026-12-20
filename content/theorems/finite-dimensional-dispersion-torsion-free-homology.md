---
name: Torsion-free homology under finite dimension, symmetric specialisation and countable dispersion
kind: implication
hypotheses: [finite-dimensional, r0, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.MonotoneLight.dimension_homology_torsionFree
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Apply the torsion assertion of the
[homology theorem](finite-dimensional-dispersion-homology.md). $\blacksquare$
