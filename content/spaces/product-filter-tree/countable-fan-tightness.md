---
value: false
status: lean
lean: TopologyByExample.FilterTree.product_not_fan
---
The space is the
[filter tree](../../theorems/filter-tree-monotonically-normal.md) of the filter
$\{(\mathbb N\times\mathbb N)\setminus J:J\in I\}$, where $I$ is the ideal in the
[definition](index.md).
For $n\in\mathbb N$ let $A_n$ be the set of all $(a,b)$ with $a\ge n$. Its
complement has empty columns for $a\ge n$, so it belongs to $I$. Hence
$A_n$ is in the filter and meets every filter member.

Let $B_n\subseteq A_n$ be finite sets. Only the sets $B_n$ with $n\le a$
meet the column of $a$, so every column of $\bigcup_nB_n$ is finite and
$\bigcup_nB_n\in I$. Its complement is a filter member that it does not
meet. By the [selection test](../../theorems/filter-tree-fan-tightness.md)
the space does not have countable fan tightness. $\blacksquare$
