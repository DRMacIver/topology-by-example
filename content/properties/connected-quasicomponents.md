---
name: Connected quasicomponents
aliases: []
role: secondary
cross_ids:
  pi-base: P000247
lean: TopologyByExample.ConnectedQuasicomponents X
lean_invariant: TopologyByExample.ConnectedQuasicomponents.invariant
forms:
  noun: connected quasicomponents
  predicate: has connected quasicomponents
  negation: does not have connected quasicomponents
  plural: have connected quasicomponents
  plural_negation: do not have connected quasicomponents
---
## Definition

The *quasicomponent* of a point $x$ is the intersection of all clopen sets containing $x$. A space has **connected quasicomponents** if each quasicomponent is connected.

The connected component of $x$ lies in every clopen neighbourhood of $x$, so it lies in the quasicomponent. The latter is connected exactly when the two sets agree. Equivalently, given any point $y$ outside the component of $x$, some clopen set contains $x$ and misses $y$.

## Motivation

The quasicomponent of a point is the intersection of the clopen sets containing it. It contains the component, and may be larger. When quasicomponents are connected the two agree, so that clopen sets suffice to tell components apart. This holds in every [compact Hausdorff](../theorems/compact-t2-implies-connected-quasicomponents.md) space and in every [space with open components](../theorems/open-components-implies-connected-quasicomponents.md), in particular every [locally connected](locally-connected.md) one. A [totally disconnected space with connected quasicomponents is totally separated](../theorems/totally-disconnected-connected-quasicomponents-implies-totally-separated.md).
