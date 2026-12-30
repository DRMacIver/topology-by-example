---
name: A $k$-cover requiring continuum many members
status: lean
lean: TopologyByExample.BranchHedgehog.Binary.cover_size
---
## Statement

The [hedgehog with branch-dependent neighbourhoods](../index.md) has a
[$k$-cover](../../../properties/k-lindelof.md) such that every
$k$-subcover, a subfamily which is itself a $k$-cover, has cardinality
exactly $\mathfrak c$.

## Proof

Restrict the indexing tree to binary words and use Cantor
space $2^{\mathbb N}$ as the parameter space. For a branch
$r$ let $C_r$ consist of the root and the tips of the arms
indexed by words which first disagree with $r$ at the last
digit. Thus at length $n+1$ use the word beginning with the
first $n$ digits of $r$ and ending in $1-r(n)$.

These words are pairwise incomparable under extension.
Each arm coordinate and each branch coordinate therefore
sees at most one of their tips. The tips converge to the
root, so $C_r$ is compact.

For $h\in 2^{\mathbb N}$ take the sequence of tips indexed
by its prefixes. Each point has a neighbourhood
[eventually missed by this sequence](compact-character.md).
If $r\ne h$ agrees with $h$ on the first $n$ digits, let
$k\geq n$ be their first difference. The prefix of $h$ of
length $k+1$ is precisely a first departure from $r$, so
its tip lies in $C_r$.

The [escaping tails bound](../../../theorems/escaping-tails-large-k-cover.md)
now gives a $k$-cover requiring at least $\mathfrak c$
members. There are at most $\mathfrak c$ open sets by the
[countable network](../cosmic.md). $\blacksquare$
