---
name: Hereditarily Lindelöf sequentially discrete spaces are anticompact
kind: implication
hypotheses: [sequentially-discrete, hereditarily-lindelof]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [anticompact](../properties/anticompact.md).

## Proof

A compact subspace $K$ is again hereditarily Lindelöf and sequentially discrete. If $K$ were infinite, Zorn's lemma would give a minimal infinite closed subset $F$ of $K$: the intersection of a chain of infinite closed sets is, by the Lindelöf property of the complement, the intersection of countably many of them, and a decreasing sequence of infinite closed subsets of a compact sequentially discrete space has infinite intersection. But every point of $F$ has an open neighbourhood missing infinitely many points of $F$, since otherwise a sequence of distinct points of $F$ would converge to it; removing that neighbourhood from $F$ leaves a smaller infinite closed set, contradicting minimality. $\blacksquare$
