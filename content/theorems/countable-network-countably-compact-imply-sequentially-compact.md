---
name: Countably compact spaces with countable networks are sequentially compact
kind: implication
hypotheses: [countable-network, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CountableNetwork.seqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space
with a [countable network](../properties/countable-network.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Given any sequence, [thin it along the network](countably-pracompact-lindelof-sigma-imply-weakly-compact-bounded.md).
By countable compactness the resulting subsequence has a cluster point
$x$. For every network member $N$ containing $x$, the subsequence cannot
eventually avoid an open set containing $N$. Thus every such open set
contains all but finitely many terms. Since each open neighbourhood
of $x$ contains a network member containing $x$, the subsequence
converges to $x$. $\blacksquare$
