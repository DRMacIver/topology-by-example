---
name: 'An assignment without a closed discrete kernel'
order: 4
status: lean
lean: TopologyByExample.DelayedRows.Construction.not_vanDouwenDSpace
---
## Statement

The [delayed row space](../index.md) $X_C$ fails the
[D-property](../../../properties/van-douwen-d-space.md).

## Proof

Give each distinct row a single representative label $i$.
Its support is below $i$, so we can assign it the clopen
neighbourhood $\{y:y(i)=0\}$. Suppose a closed discrete subset
has representative labels $I$. The set $I$ is countable by
[hereditary Lindelöfness](../values/hereditarily-lindelof.md).

In each registered test only finitely many tuples can meet $I$.
Otherwise infinitely many of their entries in one position would
be distinct labels from $I$. The corresponding rows are distinct
and converge to a row of $X_C$ by the registration rule.
A closed discrete set cannot contain such a sequence.

Take a stage above $I$ scheduled for $(0,I)$. The
[extension argument](construction.md) shows that the support
request is possible. The first row of that block has value one
throughout $I$ and misses every assigned neighbourhood of
the chosen set. $\blacksquare$
