---
name: Boolean functions on the unit interval
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.bool_interval
order: 1
---
## Statement

The [clopen image](../../../theorems/pointwise-function-space-clopen-image.md)
of the [unit interval](../../unit-interval/index.md) is a singleton.
The [pointwise function space](../../../operators/pointwise-function-space.md)
$C_p([0,1],2)$ consists of the two constant functions and is
homeomorphic to the discrete two-point space.

## Proof

The interval is connected. Thus every clopen subset is either empty
or the whole interval, so every clopen coordinate is constant. All
points of the interval have the same clopen image.

The continuous Boolean functions are precisely the indicators of
these two clopen sets. [Evaluation](../../../theorems/pointwise-function-space-connected-constant.md)
at zero is the required homeomorphism. $\blacksquare$
