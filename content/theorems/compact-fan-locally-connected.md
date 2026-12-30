---
name: 'Local connectedness of a compact fan passes to its base'
kind: general
concerns:
  properties: [locally-connected]
status: lean
lean: TopologyByExample.MediumCluster5MainClosures.not_locallyConnectedSpace_onePoint_prod_Ioc
---
## Statement

If the [compact fan](compact-fan-quotient.md) over $X$ is
[locally connected](../properties/locally-connected.md), then so is $X$.

## Proof

Take $x\in X$ and an open neighbourhood $U$ of $x$. Since the cylinder
is open in the fan, $U\times(0,1]$ contains a connected open
neighbourhood of $(x,1)$. Its projection onto $X$ is a connected open
neighbourhood of $x$ contained in $U$. $\blacksquare$
