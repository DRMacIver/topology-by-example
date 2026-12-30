---
name: 'A filter tree is $k$-Menger exactly when every filter member has countable complement and no sequence of letters converges along the filter'
kind: general
concerns: {properties: [k-menger, lindelof, anticompact, strategically-k-rothberger]}
status: lean
lean: TopologyByExample.FilterTree.k_menger_iff
---
## Statement

For a filter $\mathcal F$ containing every singleton complement,
the [filter tree](filter-tree-monotonically-normal.md) is
[$k$-Menger](../properties/k-menger.md) if and only if each
filter member has countable complement and no sequence of letters
is eventually in each filter member.

## Proof

First, no cone is compact if the alphabet is nonempty. Starting at
the centre, repeatedly append one fixed letter. The cones of the
successive words are nested nonempty closed subsets of the original
cone with empty intersection, since words have finite length.

Suppose the tree is $k$-Menger. In particular it is Lindelöf,
so every filter member has countable complement by the
[Lindelöf test](filter-tree-lindelof.md). If a sequence of letters
were eventually in each filter member, the corresponding child
cones at the root would eventually lie inside every neighbourhood
of the root. The [compact tail theorem](k-menger-compact-tail.md)
would put some whole child cone in a compact set. That cone is
closed and hence compact, a contradiction.

Conversely, under the two stated conditions the tree is even
[strategically $k$-Rothberger](filter-tree-strategic-compact.md).
Playing a winning strategy against a given sequence of $k$-covers selects
one member of each so that the selected sets form a $k$-cover. $\blacksquare$
