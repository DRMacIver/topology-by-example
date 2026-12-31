---
name: 'A closed discrete subspace test for realcompactness of normal nodec spaces'
kind: general
concerns:
  properties: [normal, nodec, t1, below-measurable, realcompact]
status: lean
lean: TopologyByExample.NodecSpace.realcompact_of_closed_discrete
---
## Statement

Let $X$ be [normal](../properties/normal.md),
[nodec](../properties/nodec.md) and [$T_1$](../properties/t1.md).
If each closed discrete subspace has cardinality
[below every measurable cardinal](../properties/below-measurable.md),
then $X$ is [realcompact](../properties/realcompact.md).

## Proof

The space is [completely regular](normal-r0-implies-completely-regular.md),
[countably paracompact](normal-nodec-implies-countably-paracompact.md)
and therefore [countably metacompact](countably-paracompact-implies-countably-metacompact.md).
Take an ultrafilter $p$ along which every continuous real-valued function
has a finite limit. By the [real ultrafilter criterion](real-ultrafilter-criterion.md)
it suffices to prove that $p$ converges.

Every countable open cover has [a member in $p$](real-convergent-countably-metacompact-open-cover.md).
The cardinality hypothesis gives [a countable open cover outside each
nonconvergent ultrafilter](countably-paracompact-nodec-ultrafilter-cover.md).
Hence $p$ converges. $\blacksquare$
