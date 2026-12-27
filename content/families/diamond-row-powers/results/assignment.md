---
name: 'A clopen assignment without a closed discrete kernel'
order: 5
status: lean
lean: TopologyByExample.DiamondRows.Construction.not_vanDouwenDSpace
---
## Statement

The [row space](../index.md) $X_C$ is not a
[D-space](../../../properties/van-douwen-d-space.md).

## Proof

Choose one representative label $i$ for each distinct row $x_i$.
Assign to this point the set $U_i=\{y:y(i)=0\}$, which contains it
because its support lies below $i$. Suppose a closed discrete set
of rows has representative labels $I$. It is countable by
[hereditary Lindelöfness](../values/hereditarily-lindelof.md).

Only finitely many tuples of any registered test meet $I$. Otherwise
some fixed position gives infinitely many distinct labels in $I$.
Their rows are distinct and converge to a point of $X_C$ by the
choice of the test. This contradicts closedness and discreteness.

There is a stage above $I$ at which the guess is $(0,I)$. The
[extension argument](construction.md) thus allows a block whose first
row has ones on all of $I$, so the construction takes such a block.
This row belongs to none of the $U_i$ with $i\in I$. $\blacksquare$
