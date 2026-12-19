---
name: A countable family of functions separating compact sets from closed sets
kind: general
concerns: {properties: [normal, t2, second-countable, compact]}
status: lean
lean: TopologyByExample.DendriteTheory.exists_compact_bumps
---
## Statement

Let $X$ be [second countable](../properties/second-countable.md),
[normal](../properties/normal.md) and [Hausdorff](../properties/t2.md).
There is a sequence of continuous functions $g_n:X\to[0,1]$ such that
for every compact $K$ contained in an open $U$ some $g_n$ is zero
on $K$ and one on $X\setminus U$.

## Proof

Close a countable base under finite unions, including the empty union.
For each pair $A,B$ of this countable family with
$\overline A\subseteq B$ take a Urysohn function vanishing on
$\overline A$ and equal to one off $B$. Enumerate these functions,
repeating if needed.

Given $K,U$, use compactness to choose $B$ in the family with
$K\subseteq B\subseteq U$. By normality choose an open neighbourhood
of $K$ whose closure lies in $B$. Cover $K$ again by a finite union
$A$ of basic sets inside that neighbourhood. The function chosen for
$A,B$ does the job. $\blacksquare$
