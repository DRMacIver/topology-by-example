---
property: locally-injectively-path-connected
value: true
status: lean
lean: TopologyByExample.CofiniteLineSums.locally
lean_proof: "TopologyByExample.CofiniteLineSums.locally (D := D)"
---
At an ordinary point use open intervals inside its line. Each of $p,q$ has a neighbourhood basis avoiding the other, since singletons are [closed](t1.md). The open space obtained by deleting the other point is the cofinite-point extension of the sum of lines. The sum is Hausdorff, locally injectively path connected and has no isolated points, so the [local extension theorem](../../../theorems/cofinite-point-locally-injectively-path-connected.md) applies. $\blacksquare$
