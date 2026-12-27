---
name: 'The local characterisation of Volterra spaces'
kind: general
concerns:
  properties: [volterra, weakly-volterra]
status: lean
lean: TopologyByExample.VolterraSpace.iff_weakly_open
---
## Statement

A space is [Volterra](../properties/volterra.md) if and only if each
nonempty open subspace is [weakly Volterra](../properties/weakly-volterra.md).

## Proof

Suppose $X$ is Volterra and $U$ is nonempty and open. By
[open heredity](open-subspace-volterra.md), $U$ is Volterra, hence
[weakly Volterra](volterra-nonempty-implies-weakly-volterra.md).

Conversely take dense $G_\delta$ sets $A,B$ in $X$. In each nonempty
open subspace $U$ they induce dense $G_\delta$ sets $A\cap U,B\cap U$.
The weak Volterra property of $U$ makes these meet. Thus $A\cap B$
meets every such $U$. $\blacksquare$
