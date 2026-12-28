---
name: Convergent selections from a countably pracompact space with a countable network
kind: implication
hypotheses: [countably-pracompact, countable-network]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountablyPracompactSpace.selectivelySequential_of_network
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
space with a [countable network](../properties/countable-network.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Choose points of a dense set witnessing countable pracompactness from
the given sequence of nonempty open sets.
[Thin the sequence along the network](countably-pracompact-lindelof-sigma-imply-weakly-compact-bounded.md)
using singletons as the compact cover. The resulting subsequence has a
cluster point $x$, and every open set containing the compact set $\{x\}$
contains all but finitely many terms of the subsequence. Thus it
converges to $x$. $\blacksquare$
