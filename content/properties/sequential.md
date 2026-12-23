---
name: Sequential
aliases: []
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

## Motivation

Sequential spaces are the spaces whose topology is completely determined by
their convergent sequences, and they coincide with the quotients of metrizable
spaces. They form a broader class than [Fréchet–Urysohn](../theorems/frechet-urysohn-implies-sequential.md)
(and hence [first countable](first-countable.md)) spaces: in a sequential space
a set's closure may require iterating sequential limits, as happens in the
[Arens space](../spaces/arens-space/index.md). Because sequentiality is
preserved by quotients, it is a natural setting for studying convergence in
spaces built by gluing, such as CW complexes.
