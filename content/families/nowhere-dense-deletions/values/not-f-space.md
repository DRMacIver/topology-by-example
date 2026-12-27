---
property: f-space
value: false
when: [nonempty, crowded, metrizable]
status: lean
lean: TopologyByExample.ThinDeletion.no_f
---
Suppose $X_\kappa$ is an F-space. Since $X$ is
[perfectly normal](../../../theorems/metrizable-implies-perfectly-normal.md),
the refinement is [cozero-complemented](cozero-complemented.md)
and thus
[basically disconnected](../../../theorems/f-space-cozero-complemented-implies-basically-disconnected.md).
Each original open set is a cozero set and remains so. Its
closure is [unchanged](../results/alpha-class.md) and is
therefore clopen in $X_\kappa$. That closure is also clopen
in $X$ by [regular open invariance](../results/regular-open.md).

Thus $X$ is extremally disconnected. As it is Hausdorff,
it is [sequentially discrete](../../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md)
and hence [discrete](../../../theorems/sequential-sequentially-discrete-implies-discrete.md)
by metrizability, contradicting crowdedness and nonemptiness. $\blacksquare$
