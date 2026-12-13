---
name: An order without a greatest element in which countable sets are bounded above
kind: general
concerns:
  properties: [weakly-lindelof, linearly-orderable]
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.not_of_bounded
---
## Statement

Let $X$ be a nonempty linearly ordered set without a greatest element,
with its order topology. If every countable subset of $X$ is bounded
above, $X$ is not [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

The open initial rays $(-\infty,x)$ cover $X$. The endpoints of any
countable selection have an upper bound $b$ in $X$, so the union of
the selected rays misses the nonempty open ray $(b,\infty)$. $\blacksquare$
