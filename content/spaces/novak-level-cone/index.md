---
name: Cone over Novák's ultrafilters with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakCones.NovakCone
  module: TopologyByExample.Spaces.NovakCones
forms:
  subject: the cone over Novák's ultrafilters with levels
---
## Definition

Let $E$ be the space of [Novák's ultrafilters with levels](../novak-level-space/index.md). The space is the cone
$$
C=(E\times[0,1])/(E\times\{1\})
$$
with the [quotient topology](../../glossary/quotient-topology.md). Write $[x,t]$ for the class of $(x,t)$. The point $[x,1]$ does not depend on $x$ and is called the *apex*.

For an open set $U\subseteq E$ and an open set $J\subseteq[0,1)$ the set $\{[x,t]:x\in U,\ t\in J\}$ is open in $C$, because its preimage is $U\times J$. The *height* $h([x,t])=t$ is a continuous map $C\to[0,1]$.

## Description

The cone is [path connected](path-connected.md), [Hausdorff](t2.md) and [countably compact](countably-compact.md), and it is [not a Baire space](baire.md). Since [countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md), it is not [regular](../../properties/regular.md).
