---
name: 'Filter trees of cocountable sets without convergent sequences of letters are strategically $k$-Rothberger'
kind: general
concerns: {properties: [strategically-k-rothberger, anticompact, omega-rothberger]}
status: lean
lean: TopologyByExample.FilterTree.strategic_compact
---
## Statement

Suppose each member of $\mathcal F$ has countable complement
but no sequence of letters is eventually in each filter member.
Then the [filter tree](filter-tree-monotonically-normal.md)
is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

The filter contains every singleton complement, since otherwise
some letter belongs to all its members and the corresponding
constant sequence contradicts the hypothesis. Thus the
[anticompactness test](filter-tree-anticompact.md) applies. The
compact targets are precisely the finite subsets, so use the
[strategy for finite targets](filter-tree-strategic-omega.md). $\blacksquare$
