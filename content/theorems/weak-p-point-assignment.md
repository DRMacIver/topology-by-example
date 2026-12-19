---
name: Distinct weak P-points with prescribed supports
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.choose_weak
---
## Statement

Let $(D_i)_{i\in I}$ be any indexed family of infinite subsets
of $X$, with $|I|\le 2^{\mathfrak c}$. There are distinct
[weak $P$-points](weak-p-point-projection.md) $p_i$ in the remainder of the discrete set $X$ with
$D_i\in p_i$ for every $i$. The sets $D_i$ may repeat.

## Proof

Well-order $I$ in the initial ordinal of its cardinality. At each
stage there are [at least $2^{\mathfrak c}$ candidates](weak-p-point-support.md)
and fewer than $2^{\mathfrak c}$ have already been used. $\blacksquare$
