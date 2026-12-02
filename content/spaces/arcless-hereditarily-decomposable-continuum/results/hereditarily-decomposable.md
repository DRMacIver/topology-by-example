---
name: Hereditary decomposability
status: lean
lean: TopologyByExample.SineInsertionConstruction.hereditarilyDecomposableSpace
---
## Statement

Every nondegenerate subcontinuum of $M$ is the union of two proper
subcontinua.

## Proof

Each simultaneous sine projection remains monotone on every subcontinuum.
To see this, let $C$ be a subcontinuum and fix a fibre. An unselected
fibre is a singleton. For a selected fibre, either $C$ lies inside it,
$C$ misses it, or $C$ crosses it. In the last case, forgetting all
other heights and applying the [crossing theorem](../../../theorems/sine-resolution-atomicity.md)
shows that $C$ contains the whole fibre. All these intersections are
connected.

Suppose $C\subseteq X_{n+1}$ is indecomposable. Its projected image is
[indecomposable](../../../theorems/compact-monotone-images-indecomposable.md).
If $X_n$ is hereditarily decomposable, this image is a singleton, so
$C$ lies in a fibre. Each fibre is an interval or a singleton.
A nondegenerate compact connected subset of an interval is an interval
and splits into two proper subintervals. Thus $C$ is a singleton.
Starting from $I$, every stage is hereditarily decomposable.

Hereditary decomposability now passes to the inverse limit by the
[theorem for bonding maps monotone on all subcontinua](../../../theorems/hereditary-monotone-inverse-limits.md).
$\blacksquare$
