---
name: "A σ-locally finite clopen base gives ultranormality"
kind: general
concerns: {properties: [ultranormal, sigma-locally-finite-base]}
status: lean
lean: TopologyByExample.UltranormalSpace.of_clopen_basis
---
## Statement

If $X$ has a
[σ-locally finite base](../properties/sigma-locally-finite-base.md)
of clopen sets, then $X$ is [ultranormal](../properties/ultranormal.md).

## Proof

For an open set $U$, take the union of all basic sets contained
in $U$ from each locally finite family. Each union is open, and
is closed by local finiteness. These countably many clopen sets
cover $U$, so the [clopen union criterion](countable-clopen-unions-ultranormal.md)
applies. $\blacksquare$
