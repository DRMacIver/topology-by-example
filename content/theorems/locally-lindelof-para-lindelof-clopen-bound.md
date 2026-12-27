---
name: 'An exponential lower bound on the clopen algebra'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, lindelof, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.two_pow_lindelofDegree_le_clopenCount
---
## Statement

Suppose $X$ is [locally Lindelöf](../properties/locally-lindelof.md)
and [para-Lindelöf](../properties/para-lindelof.md). If the Lindelöf
degree $L(X)$ is uncountable, then $X$ has at least $2^{L(X)}$
clopen sets.

## Proof

There is a [discrete quotient](locally-lindelof-para-lindelof-discrete-quotient.md)
of cardinality $L(X)$, so the
[discrete quotient bound](discrete-quotient-clopen-bound.md) applies. $\blacksquare$
