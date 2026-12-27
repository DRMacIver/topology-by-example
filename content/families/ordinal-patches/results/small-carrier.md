---
name: 'Size tests on the carrier'
order: 12
when: [carrier]
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.small_tests
---
## Statement

Let $A$ be a closed carrier. Each of the following properties
of $X(K)$ is equivalent to countability of $A$.

* Metrizability.
* Having a $G_\delta$-diagonal.
* Metacompactness.
* Being a [$G_\delta$ space](../../../properties/gdelta-space.md).

Also $X(K)$ is discrete if and only if $A$ is finite.

## Proof

*From countability.* The [clopen summand](carrier.md) on $A$
is [second countable](../../../theorems/countable-first-countable-implies-second-countable.md)
and regular Hausdorff, hence
[metrizable](../../../theorems/regular-t2-second-countable-implies-metrizable.md).
So is its [sum](../../../operators/sum.md) with a discrete space.
Metrizability gives a
[$G_\delta$-diagonal](../../../theorems/submetrizable-implies-gdelta-diagonal.md)
by [submetrizability](../../../theorems/metrizable-implies-submetrizable.md),
[metacompactness](../../../theorems/paracompact-implies-metacompact.md)
by [paracompactness](../../../theorems/metrizable-implies-paracompact.md),
and the [$G_\delta$ property](../../../theorems/perfectly-normal-implies-gdelta-space.md)
by [perfect normality](../../../theorems/metrizable-implies-perfectly-normal.md).

*To countability.* A $G_\delta$-diagonal restricts to one
on $A$. Since $A$ is [countably compact](carrier.md), it
would be [compact](../../../theorems/countably-compact-gdelta-diagonal-implies-compact.md)
and hence [countable](compact-subsets.md). This also handles
metrizability. Metacompactness passes to the
[closed subspace](../../../theorems/closed-subspace-metacompact.md)
$A$, which is [completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
and [pseudocompact](../../../theorems/countably-compact-implies-pseudocompact.md),
so again [compact](../../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md).
The $G_\delta$ property passes to $A$ by restriction and gives it
[countable spread](../../../theorems/countable-extent-t1-gdelta-space-implies-countable-spread.md)
since a [countably compact space](../../../theorems/countably-compact-implies-limit-point-compact.md)
has [countable extent](../../../theorems/limit-point-compact-implies-countable-extent.md).
The [subspace tests](subspaces.md) now give countability.

*From finiteness to discreteness.* A finite Hausdorff summand
is discrete, as is the other summand.

*From discreteness to finiteness.* The countably compact summand
$A$ cannot contain an infinite subset with no accumulation point. $\blacksquare$
