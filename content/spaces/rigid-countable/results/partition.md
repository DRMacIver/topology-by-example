---
name: 'Countable dense pieces with no common open subspaces'
order: 10
status: lean
lean: TopologyByExample.RigidTraces.distinct
---
## Statement

The [ambient refinement](../../rigid-traces/index.md) is partitioned
into $\mathfrak c$ countable dense subspaces such that no two
distinct parts have homeomorphic nonempty open pieces. The eventually
zero sequences form one part.

## Proof

Partition the branches by eventual equality. At a fixed index $n$,
there are countably many changes before $n$, so each class is
countable. It is dense in ordinary Baire space since every finite
prefix can be prescribed. It remains dense in the refinement since
every nonempty trace contains a nonempty ordinary open set.

There are at most $\mathfrak c$ classes. For the reverse bound fix
a pairing function on the natural numbers. Send each branch $a$
to the class of the sequence taking the value $a(i)$ in position
$\langle i,j\rangle$. If two branches disagree at $i$, the
resulting sequences differ at infinitely many positions and lie in
distinct classes.

Distinct classes are disjoint and dense, so their symmetric
difference is dense. Apply the
[open piece test](../../../theorems/rigid-traces-open-pieces.md). $\blacksquare$
