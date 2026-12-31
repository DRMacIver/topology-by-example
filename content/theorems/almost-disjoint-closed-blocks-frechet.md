---
name: 'A Fréchet–Urysohn criterion for almost disjoint closed blocks'
kind: general
concerns:
  properties: [frechet-urysohn, t1]
status: lean
lean: TopologyByExample.ClosedBlocks.Presentation.frechet_iff
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space and $(B_i)_{i\in I}$ a
family of subsets of $X$, called *blocks*, whose complements form a
subbase for the topology. Suppose $B_i\cap B_j$ is finite whenever
$i\ne j$.
Suppose there is a point $o$ lying on no infinite block.
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
if and only if it satisfies the following condition.

* Whenever a set $A$ meets infinitely many blocks in infinite sets,
  it has an infinite subset $T$ meeting every block in a finite set.

## Proof

Say that a set converges to $x$ if every neighbourhood of $x$ contains
all but finitely many of its points. This holds exactly when the set
meets every block missing $x$ in a finite set. Indeed the complement of
such a block is a neighbourhood of $x$, and every neighbourhood of $x$
contains the complement of a finite union of these blocks.

Suppose first that $X$ is Fréchet–Urysohn, and let $A$ meet infinitely many
blocks in infinite sets. Every neighbourhood of $o$ meets
$A\setminus\{o\}$. Given finitely many blocks to avoid, choose a
different block meeting $A$ infinitely and delete its finite
intersections with the given blocks. Take a sequence from
$A\setminus\{o\}$ converging to $o$. Its range is infinite by $T_1$,
and it meets each block finitely since every infinite block misses $o$.

Conversely let $x\in\overline A\setminus A$. If any block through $x$
meets $A$ infinitely, choose an injective sequence in that intersection.
It converges to $x$ by almost disjointness. Otherwise all the blocks
meeting $A$ infinitely miss $x$. If there are infinitely many, the
stated condition gives an infinite subset of $A$ meeting every block
finitely. If there are only finitely many, remove those blocks from
$A$. The remainder is infinite, since otherwise $A$ would lie in a
closed set missing $x$. In both cases an injective sequence in the
resulting set converges to $x$. This direction does not require $o$.
$\blacksquare$
