---
name: Local connectedness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.PrivateStar.locallyConnected_iff
---
## Statement

The [private star](../operators/private-star.md) is locally connected
if and only if $X$ is locally connected.

## Proof

Local connectedness passes to the open subspace $P(X)$, where
it is [equivalent to local connectedness of $X$](private-extension-locally-connected.md).
In the converse direction only the root remains. Its least neighbourhood
$R$ is connected, since any relatively open part of $R$ containing
$r$ is all of $R$. $\blacksquare$
