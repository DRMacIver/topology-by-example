---
name: Pairwise disjoint refinements of a sequence of Cantor copies
kind: general
concerns:
  properties: [contains-cantor-set]
status: lean
lean: TopologyByExample.disjoint_cantor_refinement
---
## Statement

Let $(C_i)_{i\in\mathbb N}$ be a sequence of subspaces of $X$
homeomorphic to [Cantor space](../spaces/cantor-set/index.md),
and let $D\subseteq X$ be countable. There are pairwise disjoint
Cantor copies $K_i\subseteq C_i\setminus D$. No separation axiom
on $X$ is needed.

## Proof

For each $i,j$ mark a countable dense subset of $C_i\cap C_j$,
which is second countable. Write $M$ for the union of all the
marked sets.

If $K$ is relatively closed in $C_i$ and misses $M$, then
$K\cap C_j$ is nowhere dense in $C_j$ for every $j$. Indeed, it is
closed in $C_i\cap C_j$ and misses a dense set there. If its closure
in $C_j$ contained a nonempty relatively open set, that open set
would meet $K\cap C_j$ and hence have nonempty trace on $C_i\cap C_j$.
The entire trace would lie in $K$, contradicting the choice of marks.

Choose $K_i$ successively, each relatively closed in $C_i$ and
missing $M\cup D$ and the earlier choices. At step $i$ the excluded
set in $C_i$ is meagre by the preceding paragraph, since a countable
set in Cantor space is meagre too. The remaining residual subset
[contains a closed Cantor copy](cantor-in-residual-sets.md).
$\blacksquare$
