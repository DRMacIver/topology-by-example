---
name: Torsion-free homology under local Hausdorffness and countable dispersion
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_homology_torsionFree
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Apply the torsion assertion of the
[homology theorem](locally-hausdorff-dispersion-homology.md). $\blacksquare$
