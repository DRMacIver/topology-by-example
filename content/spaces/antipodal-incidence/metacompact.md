---
value: true
status: lean
lean: TopologyByExample.AntipodalIncidence.metacompact
---
The [regular](../antipodal-sequences/regular.md),
[second countable](../antipodal-sequences/second-countable.md)
[Hausdorff](../antipodal-sequences/t2.md) space $X$ is
[metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md)
and hence [paracompact](../../theorems/metrizable-implies-paracompact.md).
Refine the traces of an open cover on
$X$ by a locally finite open cover of $X$. Extend each refining set
by adjoining all edges with their $X$-endpoint in it, then intersect
with a member of the original cover whose trace contains that set.

For each marker, take the marker together with all edges incident
to it and intersect with a cover member containing the marker.
Cover the remaining edges by singletons. The refinement is point
finite at every endpoint. An edge can occur only through one of
its three endpoints or in its own singleton. $\blacksquare$
