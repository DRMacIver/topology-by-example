---
name: Sequential
aliases: []
role: secondary
cross_ids:
  pi-base: P000079
lean: SequentialSpace X
lean_invariant: TopologyByExample.Homeomorph.sequentialSpace_iff
forms:
  adjective: sequential
  predicate: is sequential
  negation: is not sequential
  plural: are sequential
  plural_negation: are not sequential
---
## Definition

A subset $A \subseteq X$ is *sequentially closed* if it contains every limit of
every convergent sequence of points of $A$. A space $X$ is **sequential** if
every sequentially closed subset of $X$ is closed.

A subset $U \subseteq X$ is *sequentially open* if every sequence in $X$
converging to a point of $U$ is eventually in $U$. Equivalently, $X$ is
sequential if every sequentially open subset of $X$ is open, because a subset
$U$ is sequentially open if and only if $X \setminus U$ is sequentially closed:
if a sequence in $X$ converges to $p \in U$ without being eventually in $U$,
it has a subsequence in $X \setminus U$ converging to $p$, and conversely a
sequence in $X \setminus U$ converging to $p \in U$ is never in $U$.
