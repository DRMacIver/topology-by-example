---
name: Shrinking neighbourhoods up to a Noetherian subspace
kind: general
concerns:
  properties: [hereditarily-paracompact, noetherian]
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.shrink
---
## Statement

Let $x\in U$ with $U$ open in a
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space $X$. There is an open neighbourhood $V$ of $x$ such that
$\overline V\setminus U$ is [Noetherian](../properties/noetherian.md).

## Proof

Let $T$ be the union of $U$ and all sets $X\setminus\overline W$ where
$W$ is an open neighbourhood of $x$. In the paracompact space $T$ these
sets cover the closed subspace $T\setminus U$. Take a locally finite
open refinement covering $T\setminus U$, by adding $U$ to the cover
and then discarding any members of the refinement contained in $U$.

The closure in $T$ of the union of the remaining members equals the
union of their closures, by local finiteness. Each of those closures
misses $x$. The complement in $T$ of this closed union is therefore an
open neighbourhood $V$ of $x$ in $X$, since $T$ is open. Each point
of $T\setminus U$ lies in an open set disjoint from $V$, so
$\overline V\setminus U$ lies outside $T$. Its points cannot be separated
from $x$ by disjoint open neighbourhoods, so this subspace is
[Noetherian](hereditarily-paracompact-contact.md). $\blacksquare$
