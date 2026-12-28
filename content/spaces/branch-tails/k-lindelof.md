---
value: false
status: lean
lean: TopologyByExample.BranchTails.not_kLindelof
---
Take all the proper open sets $X\setminus C_b$. Every compact set
has [bounded heights in each row](has-compact-set-of-countable-character.md).
Choose $b(n)$ recursively above the bound in row
$b\mathbin{\upharpoonright} n$. The compact set then misses $C_b$,
so these open sets form a $k$-cover.

Given a countable nonempty subfamily, list the corresponding
branches as $b_n$, allowing repetitions. Pick a point of $C_{b_n}$
in the row of length $n$ along $b_n$ for each $n$. The chosen
points lie in distinct rows and thus form a
[compact set](no-infinite-discrete-subspace.md). No member of the
subfamily contains this set. $\blacksquare$
