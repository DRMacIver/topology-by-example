---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerScottArens.not_regularSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerScottArens.not_regularSpace required_pos_ch
---
## Proof

Suppose for contradiction that $X$ is regular. Because regularity is hereditary (by [every subspace of a regular space is regular](../../theorems/subspace-regular.md)), the closed subspace $D$ (Scott's modified Arens square) would be regular. Since $D$ is countable and Hausdorff, it is Lindelöf; a regular Lindelöf space is paracompact (by [regular Lindelöf spaces are paracompact](../../theorems/regular-lindelof-implies-paracompact.md)), hence normal, completely regular, and functionally Hausdorff. This contradicts that [Scott's modified Arens square](../scott-arens-square/index.md) is not functionally Hausdorff. $\blacksquare$
