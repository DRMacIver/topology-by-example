---
property: cardinality-aleph-one
value: true
status: lean
lean: TopologyByExample.DiamondRows.Construction.cardinal
lean_proof: 'TopologyByExample.DiamondRows.Construction.cardinal C J'
---
There are at most $\aleph_1$ row labels. A countable Hausdorff
space is a D-space. Indeed, enumerate its points and select each
point not already covered by earlier selections. Every point
has a neighbourhood meeting only finitely many selected points,
since its first covering neighbourhood excludes all later ones.
This contradicts the [assignment](../results/assignment.md) if
the row space is countable. Hence $|X_C|=\aleph_1$.

The guesses include every subset of a fixed countably infinite set
of ordinals, by taking tag zero at a stage beyond that set. Thus
$\mathfrak c=\aleph_1$. Nonempty countable powers have the same size,
by the constant tuples and $\mathfrak c^{\aleph_0}=\mathfrak c$. $\blacksquare$
