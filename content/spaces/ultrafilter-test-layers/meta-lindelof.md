---
value: true
status: lean
lean: TopologyByExample.TestLayerColumns.metaLindelof
---
For $q\in Q$ put $t_q=\{(i,c):q\in A_{i,c}\}$. Every finite
subset of $t_q$ occurs in a single matching test, since the
corresponding sets in the ultrafilter $q$ have nonempty intersection.
Thus $t_q$ itself is a matching test. Indeed, a disagreement in one
column would already occur on two entries. Failure of both order
conditions would be witnessed by two pairs of labels, hence by at
most four entries.

Fix the constant zero colouring $c$. The sets
$$
W_i=A_{i,c}\cup B_i
$$
are open since $p(B_i)=K_i\subseteq A_{i,c}$. A point of $B$ belongs
to exactly one $W_i$. At $q\in Q$ all the labels $i$ with $q\in W_i$
belong to $L(t_q)$, which is
[countable for every matching test](../../theorems/row-colour-coverings.md).

Given an open cover, keep finitely many of its members covering the
[compact upper layer](compact-open-basis.md). For each $i$ take
finitely many members covering $B_i$, which is a copy of the closed
subspace $K_i$ of $Q$. Intersect these members with $W_i$.
The resulting family is a point-countable open refinement.
$\blacksquare$
