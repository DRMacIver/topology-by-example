---
name: 'Lindelöfness from countably many clopen singletons and countable dispersion'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, has-countable-dispersion-set, open-components, lindelof]
status: lean
lean: TopologyByExample.DispersionNetwork.lindelof_of_clopen
---
## Statement

Let $X$ be [locally Lindelöf](../properties/locally-lindelof.md) and
[para-Lindelöf](../properties/para-lindelof.md) with
[open components](../properties/open-components.md) and a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If at most countably many singletons are clopen, $X$ is
[Lindelöf](../properties/lindelof.md).

## Proof

There is a [clopen Lindelöf subspace with totally disconnected
complement](clopen-lindelof-dispersion.md). Each component meeting the
complement is contained in it, hence is a singleton. These singletons
are closed and, by hypothesis, open. Adding countably many points to
a Lindelöf subspace preserves Lindelöfness. $\blacksquare$
