---
name: Local simple connectivity in path connected Toronto spaces
kind: implication
hypotheses: [toronto, path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.TorontoSpace.localSimple_of_pathPreconnected_semiSimple
---
## Statement

A [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) that is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

If $X$ is finite, it is [Alexandrov](finite-implies-alexandrov.md).
The same holds for an infinite space failing T₁. Indeed, failure of
T₀ gives the [indiscrete topology](infinite-toronto-not-t0-implies-indiscrete.md),
and the [T₀ case](t0-toronto-not-t1-implies-alexandrov.md) follows
from the order classification. Every Alexandrov space is
[locally contractible](alexandrov-implies-locally-contractible.md),
hence [locally simply connected](locally-contractible-implies-locally-simply-connected.md).

Now suppose $X$ is infinite and T₁. It is
[simply connected](infinite-toronto-semilocal-criterion.md). There
are no isolated points by connectedness, so each nonempty open set
has [complement smaller than $X$](toronto-small-closed.md). It is
therefore homeomorphic to $X$ and simply connected. $\blacksquare$
