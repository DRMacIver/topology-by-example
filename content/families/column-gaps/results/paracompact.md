---
name: A test for countable paracompactness
order: 8
status: lean
lean: TopologyByExample.ColumnGap.Data.countablyParacompactSpace_iff
---
## Statement

The space $Y$ is [countably paracompact](../../../properties/countably-paracompact.md)
if and only if its layer increments admit a common cutoff.

## Proof

*From a common cutoff to countable paracompactness.* The
[clopen decomposition in the pseudonormality test](cutoff.md) gives
countable paracompactness of $Y$.

*From countable paracompactness to a common cutoff.* Since $Y$ is
regular, countable paracompactness implies
[pseudonormality](../../../theorems/regular-countably-paracompact-implies-pseudonormal.md).
The [same test](cutoff.md) then gives a common cutoff. $\blacksquare$
