---
property: fixed-point-property
value: true
when: [complete]
status: lean
lean: TopologyByExample.WordSum.fixedPointProperty
---
Continuous maps $X\to X$ are the [monotone
maps](../../../theorems/alexandrov-chain-linear-order.md). We show that every nonempty subset $S$
of $X$ has a least upper bound. Since $X$ also has a least element, a monotone map $f$ then has a
fixed point: the set of $x$ with $x\le f(x)$ is nonempty, and its least upper bound is fixed by
$f$.

Let $J$ be the set of blocks that meet $S$ or precede a block that meets $S$. If $J$ has a last
block and $S$ is bounded above within it, then the points of $S$ in this block have a greatest
element, which is the greatest element of $S$. This applies in particular if the last block of $J$
has a greatest element. If the first block outside $J$ exists and has a least element $m$, and $S$
is not of the kind just treated, then $m$ is the least upper bound of $S$.

It remains to see that $J$ has a last block with a greatest element, or that there is a first block
outside $J$ and it has a least element. If $J$ contains every block, its last block is the last
block of $X$. If $J$ ends at a block with an immediate successor, use the condition on consecutive
blocks. Otherwise $J$ ends at one of the following places.

* After all blocks of $A$ and $N$, with $N$ nonempty. Then $Z$ is empty, and the first block
  outside $J$ is the first letter of $B$.
* After all blocks of $A$, with $Z$ nonempty. Then $N$ is empty, and the last block of $J$ is the
  last letter of $A$.
* After all blocks given by $Z$, with $Z$ nonempty. The first block outside $J$ is the first letter
  of $B$.

In each case the block named has the endpoint required. $\blacksquare$
