---
name: Filtered partition of the interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilteredInterval.Space
  module: TopologyByExample.Spaces.FilteredInterval
forms:
  subject: the interval with a filtered partition
---
## Definition

Partition the unit interval $I$ into dense sets $D_{ij}$ indexed by
$(i,j)\in\mathbb N^2$. To obtain such a partition choose one fresh
point for each pair of an index and a nonempty member of a countable
base, then put all remaining points into $D_{00}$. Write $q(x)$ for
the index of the piece containing $x$.

A set $A\subseteq\mathbb N^2$ is *large* if for all sufficiently
large $i$ it contains $(i,j)$ for all sufficiently large $j$,
where the bound on $j$ may depend on $i$. For each large $A$ and
each ordinary open $V\subseteq I$, take
$$
V\cap q^{-1}(A)
$$
as a basic open set. Intersections of two large sets are large,
so these sets form a base.

## Description

Every basic open set with $V$ nonempty meets pieces in arbitrarily
late rows. This gives [H-closedness](h-closed.md) and rules out
[countable π-character](countable-pi-character.md).
Each compact subset meets only finitely many pieces, which gives
a [countable $k$-network](countable-k-network.md). Nevertheless
the space is [not selectively pseudocompact](selectively-pseudocompact.md).
