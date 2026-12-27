---
property: cardinality-aleph-one
value: true
status: lean
lean: TopologyByExample.DelayedRows.Construction.cardinal
lean_proof: 'TopologyByExample.DelayedRows.Construction.cardinal C J'
---
The labels give at most $\aleph_1$ distinct rows. There must be
uncountably many, since every countable $T_1$ space is a D-space.
Indeed, enumerate
the points of any countable $T_1$ space, selecting each point
outside the previously selected neighbourhoods. The selected set
is closed discrete, since each point has a neighbourhood meeting
only finitely many selections. This contradicts the
[assignment obstruction](../results/assignment.md) for the rows.

The schedule lists every subset of a fixed countably infinite set
of ordinals, so $\mathfrak c=\aleph_1$. The power has at least
$\aleph_1$ constant tuples and at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ points. $\blacksquare$
