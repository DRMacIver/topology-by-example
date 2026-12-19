---
name: Regular locally pseudometrizable spaces are completely regular
kind: implication
hypotheses: [regular, locally-pseudometrizable]
conclusion: completely-regular
status: lean
lean: TopologyByExample.OrbitRefinements.completelyRegular_of_local_pseudo
---
## Statement

Every [regular](../properties/regular.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

Every point has a pseudometrizable neighbourhood. This neighbourhood is
[perfectly normal](pseudometrizable-implies-perfectly-normal.md), hence
normal and [$R_0$](perfectly-normal-implies-r0.md), and therefore
[completely regular](normal-r0-implies-completely-regular.md).
In a regular space
[completely regular neighbourhoods suffice](complete-regularity-from-regularity-and-completely-regular-neighbourhoods.md).
$\blacksquare$
