---
name: Limits of injective sequences
order: 1
status: lean
lean: TopologyByExample.CappedTrees.converges
---
## Statement

Every injective sequence in $X$ converges to a point of $X$.

## Proof

Let $s$ be injective. Each $U(s_j,0)$ is
[countable](../locally-countable.md), so enumerate the union of
these sets as $e_0,e_1,\ldots$. For each $j$ choose $a_j$ so that
$U(s_j,a_j)$ misses all of $e_0,\ldots,e_{j-1}$ apart from the
leaves and $s_j$ itself. This is possible since $s_j$ was retained
and the sets at $s_j$ are decreasing.

Every tree other than a leaf occurs in at most finitely many of
the chosen sets. A tree outside the enumeration occurs in none.
After $e_i$ appears on the list, the only way it can occur in a
later chosen set, if it is not a leaf, is as $s_j$ itself. This
happens at most once.

Consequently $[s,a]$ is retained. Every basic neighbourhood of
this cap contains a tail of $s$, as required. $\blacksquare$
