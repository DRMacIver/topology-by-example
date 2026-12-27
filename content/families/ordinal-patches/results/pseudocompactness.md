---
name: 'Pseudocompactness forces the ordinary topology'
order: 10
status: lean
lean: TopologyByExample.OrdinalPatches.System.compactness_tests
---
## Statement

The following are equivalent for $X(K)$.

* The topology equals the ordinary topology of $\Omega$.
* The space is [$\omega$-bounded](../../../properties/omega-bounded.md).
* The space is countably compact.
* The space is pseudocompact.

## Proof

*From the ordinary topology.* The ordinal space is
[$\omega$-bounded](../../../spaces/omega-one/omega-bounded.md).
This [implies countable compactness](../../../theorems/omega-bounded-implies-countably-compact.md),
which [implies pseudocompactness](../../../theorems/countably-compact-implies-pseudocompact.md).

*From pseudocompactness.* Each $[0,\alpha]$ is clopen in both
topologies. It is pseudocompact in the finer topology since
a continuous real function on it extends by zero off it.
The interval is [countable](../../../spaces/omega-one/results/initial-segments-countable.md)
and [zero-dimensional](../values/zero-dimensional.md), so it is
[completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
and Lindelöf. Thus it is
[paracompact](../../../theorems/regular-lindelof-implies-paracompact.md),
hence [metacompact](../../../theorems/paracompact-implies-metacompact.md)
and therefore
[compact](../../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md).
The continuous identity from this compact interval onto the
ordinary Hausdorff interval is a homeomorphism. These open
intervals cover the space, proving agreement everywhere. $\blacksquare$
