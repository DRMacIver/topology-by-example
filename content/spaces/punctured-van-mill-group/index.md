---
name: Punctured van Mill group
aliases: []
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.VanMill.Punctured
  module: TopologyByExample.Spaces.VanMill.Bundle01
forms:
  subject: the punctured van Mill group
references:
- {source: van-mill-1983-translations, locator: "Theorem 6.1"}
---
## Definition

Let $H$ be [van Mill’s Boolean group](../van-mill-boolean-group/index.md)
with identity $0$. Give $P=H\setminus\{0\}$ the subspace topology.
Deleting any other point gives a homeomorphic space, by translation.

## Description

The puncture is [rigid](rigid.md), although adding back the missing point
restores [unique homogeneity](../van-mill-boolean-group/uniquely-homogeneous.md).
It remains [connected](connected.md), [locally connected](locally-connected.md)
and [Baire](baire.md). Its
[continuous self-maps](results/self-maps.md) are the identity
and the constant maps.
