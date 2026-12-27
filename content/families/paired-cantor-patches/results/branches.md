---
name: 'Two sequences with matching label limits'
order: 6
status: lean
lean: TopologyByExample.TwinPatches.Branch.exists_branch
---
## Statement

At a fresh target code $a$, choose one sequence of children
$y_{bn}$ for each twin $(a,b)$, with mutually disjoint clopen
blocks $V_{bn}$ containing their codes. The blocks omit $a$ and
eventually lie in every neighbourhood of $a$. The $n$th child
on either side comes from a row of index at least $n$, and the
two label sequences converge to one common limit.
If all labels are the zero sequence, the row indices can be $2n+b$.

## Proof

Choose the [annuli](annuli.md) and one corresponding entry
of each row. Pass to an increasing subsequence along which the
binary labels converge, using compact metrizability of $C$.
For constant zero labels keep the entire sequence. Take the terms
in even and odd positions for the two twins, retaining the annuli
of those entries. The original row index is always at least the
position in the subsequence. $\blacksquare$
