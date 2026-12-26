---
name: A local criterion for meagreness
kind: general
status: lean
lean: TopologyByExample.isMeagre_of_locally
---
## Statement

Let $S$ be a subset of a space $X$. If every nonempty open set contains
a nonempty open set $U$ for which $S\cap U$ is meagre in $X$, then $S$ is
meagre in $X$.

A set is *nowhere dense* if its closure has empty interior. A *meagre* set
is a countable union of nowhere dense sets.

## Proof

By Zorn’s lemma choose a maximal disjoint family $\mathcal U$ of nonempty
open sets with $S\cap U$ meagre for each $U\in\mathcal U$. The union of a
chain of such families is again such a family. The union $V=\bigcup\mathcal U$
is dense, since otherwise the hypothesis supplies a further member inside
$X\setminus\overline V$.

Write each $S\cap U$ as a union of nowhere dense sets $N_{U,n}\subseteq U$
for $n\in\mathbb N$, using empty sets if necessary. For fixed $n$ the union
of the $N_{U,n}$ over $U\in\mathcal U$ is nowhere dense. Indeed, any nonempty
open set meets some $U$ in a nonempty open set. Inside this intersection
there is a nonempty open set avoiding $N_{U,n}$, and disjointness takes
care of all other members. These countably many unions cover $S\cap V$.
The remainder lies in the closed nowhere dense set $X\setminus V$.
$\blacksquare$
