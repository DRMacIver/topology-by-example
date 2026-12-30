---
name: A finite row complement topology has a countable dispersion set exactly when finitely many rows cover all but countably many points
kind: general
concerns:
  properties: [has-countable-dispersion-set, totally-disconnected, discrete, hyperconnected]
status: lean
lean: TopologyByExample.FiniteRows.Rows.dispersion_iff
---
## Statement

A space with the [topology of finite row complements](finite-row-complements.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
if and only if finitely many rows cover all but countably many points.

## Proof

A subspace meeting only finitely many rows is discrete, as all its
subsets are closed in the whole space. A subspace meeting infinitely
many rows is [hyperconnected](../properties/hyperconnected.md).
Indeed any two nonempty relatively open sets both contain the trace
of every row outside a finite family. Some such trace is nonempty.
The subspace therefore has more than one point and is connected.

Thus a deletion leaves a totally disconnected space exactly when the
remaining points belong to finitely many rows. Applying this to countable deleted
sets gives the criterion. $\blacksquare$
