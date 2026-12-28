---
name: Sequential compactness when discrete subspaces are finite
kind: implication
hypotheses: [no-infinite-discrete-subspace, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.seqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space
with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Consider the range $Y$ of any sequence. If $Y$ is
[Noetherian](../properties/noetherian.md), it is compact. Its
singletons form a countable network, so it is
[sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).

Otherwise take strictly increasing open sets $U_n$ in $Y$ and
choose $y_n\in U_{n+1}\setminus U_n$. By the infinite Ramsey theorem,
pass to an infinite subsequence on which either
$y_j\in\overline{\{y_i\}}$ for every retained pair $i<j$, or this
never holds. In the latter case, deleting the closures of the
earlier retained singletons from $U_{j+1}$ isolates $y_j$ in the
subsequence. This would give an infinite discrete subspace.

In the former case, take one occurrence of each retained point in
the original sequence. By thinning again we can arrange that the
positions increase, since they are distinct. In this subsequence
every open set containing a term contains all earlier terms.
Countable compactness gives a cluster point in the ambient space.
Every open neighbourhood of that point contains arbitrarily late
terms and therefore all terms. Hence the subsequence converges.
$\blacksquare$
