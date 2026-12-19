---
name: Hereditarily Lindelöf coherent core-compact d-spaces are locally compact
kind: implication
hypotheses: [hereditarily-lindelof, coherent, d-space, core-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LindelofCoherentCore.locallyCompact_of_dSpace
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
[coherent](../properties/coherent.md), [core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) is [locally compact](../properties/locally-compact.md).

## Proof

First, every sequence has a subsequence converging to all its own
cluster points at once. Use the [maximality argument for sequential
compactness](compact-hereditarily-lindelof-implies-sequentially-compact.md).
Choose an infinite subsequence for which no further thinning enlarges
the open set of points having a neighbourhood visited only finitely
often. This choice uses hereditary Lindelöfness alone. If a cluster
point of the chosen subsequence has a neighbourhood missing infinitely
many of its terms, keeping just these terms strictly enlarges the open
set, a contradiction.

Given $x$ in an open set $U$, choose an open $V$ with $x\in V\ll U$.
Let $\mathcal B$ consist of the open sets $O$ with $V\ll O$ and put
$K=\bigcap\mathcal B$. Thus $V\subseteq K\subseteq U$. For each
$O\in\mathcal B$, interpolation gives $V\ll W\ll O$, so $K\subseteq W$.
Every sequence in $K$ has a cluster point in $O$. Otherwise the open
neighbourhoods meeting only finitely many terms would cover $O$, and
finitely many would cover $W$.

If $K$ is not compact, its Lindelöf property gives a countable open
cover with no finite subcover. Choosing terms outside successive
initial segments gives a sequence with no cluster point in $K$. Thin
it as above and write $S$ for its range and $D$ for its cluster set.
Then $D$ is closed, misses $K$ and meets each $O\in\mathcal B$.

As in the [countable case](countable-coherent-core-compact-d-space-implies-locally-compact.md),
$D$ is directed in the specialisation order. For $p,q\in D$ the
sequence converges to both points. Thus $S\cup\{p\}$ and $S\cup\{q\}$
are compact. Their saturations are compact, so by coherence their
intersection is compact and contains a cluster point of the sequence.
This point is outside $K$, hence outside the saturation of $S$ since
$K$ is saturated. It must therefore lie above both $p$ and $q$.

The $d$-space property now gives a supremum of $D$ in its closure,
which is $D$ itself. Every $O\in\mathcal B$ meets $D$ and is upward
closed, so this supremum belongs to $K$, a contradiction. Thus $K$
is a compact neighbourhood of $x$ contained in $U$. $\blacksquare$
