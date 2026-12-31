---
name: Basically disconnected spaces with countably many clopen sets have open components
kind: implication
hypotheses: [countably-many-clopen-sets, basically-disconnected]
conclusion: open-components
status: lean
lean: TopologyByExample.CountablyManyClopenSets.openComponents
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
has [open components](../properties/open-components.md).

## Proof

There are [only finitely many clopen sets](countable-clopens-basically-disconnected-finite-clopens.md).
For $x\in X$ let $Q$ be the intersection of all clopen neighbourhoods
of $x$. It is clopen and contains the component of $x$, since
[no clopen set can split a connected set](preconnected-subset-clopen.md).

If $Q$ were the disjoint union of two nonempty relatively open sets,
both would be clopen in $Q$ and hence in $X$. The one containing $x$
would be a clopen neighbourhood missing part of $Q$, a contradiction.
Thus $Q$ is connected and equals the component of $x$. $\blacksquare$
