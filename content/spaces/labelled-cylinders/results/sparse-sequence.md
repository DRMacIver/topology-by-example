---
name: Choosing sparse sequences
order: 6
status: lean
lean: TopologyByExample.LabelledCylinders.Row.exists_sparse
---
## Statement

If a set of words meets uncountably many first-letter cylinders $D_a$,
it contains a sparse sequence.

## Proof

Choose words one by one from the given set. After choosing a word $d$,
forbid its first letter for every future choice. Also forbid the first
letters of all centres of every row $s$ whose label appears anywhere
in $d$. Since $d$ has countably many letters and the labels are distinct,
this excludes only countably many first letters. There is always a
word left to choose.

The chosen words have distinct first letters. For each row $s$, once
a word contains $\ell_s$, no later word can start with the first letter
of a centre of $s$. Thus at most one word satisfies both conditions
in the definition of sparseness. $\blacksquare$
