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

In every [compact](compact.md) [Hausdorff](t2.md) space and every [locally connected](locally-connected.md) space, quasicomponents coincide with connected components, so clopen separations detect all distinct components. Outside these classes the two notions can diverge, and having connected quasicomponents is the exact condition under which [total disconnectedness](totally-disconnected.md) strengthens to [total separatedness](totally-separated.md).
