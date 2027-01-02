---
name: 'An almost disjoint closed subbase gives a Noetherian space'
kind: general
concerns:
  properties: [noetherian]
status: lean
lean: TopologyByExample.ClosedBlocks.Presentation.noetherian
---
## Statement

If the complements of sets $B_i$ for $i\in I$ form an open subbase
of $X$ and $B_i\cap B_j$ is finite whenever $i\ne j$, then $X$ is
[Noetherian](../properties/noetherian.md).

## Proof

Use covers by open sets of $X$, since every relatively open set is
the trace of such a set.

*Subsets of a single block.* If an open set $U$ meets $B_i$, take
$x\in U\cap B_i$. Some finite union of blocks missing $x$ covers
$X\setminus U$. Each of these blocks meets $B_i$ in a finite set,
so $B_i\setminus U$ is finite. In an open cover of a nonempty
subset of $B_i$, one member meeting the subset therefore leaves
only finitely many points to cover.

*Arbitrary subsets.* Let $A\subseteq X$ be nonempty and take a
member of an open cover containing some $a\in A$. Its complement
is covered by finitely many blocks. The remaining part of $A$ in
each of these blocks has a finite subcover by the first step.
Together these finite families and the initial open set cover $A$.
The empty set is compact as well. $\blacksquare$
