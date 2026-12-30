---
name: 'Rothberger selection off coordinate slices and diagonals'
kind: general
concerns:
  properties: [rothberger, omega-rothberger]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanTrace.rothberger_power_subspace
---
## Statement

Suppose that for every $m\geq1$ and $T\subseteq X^m$, given any
sequence of nonempty families of open subsets of $X^m$ covering $T$,
one may choose one set from each family so as to cover all points
of $T$ except possibly tuples with a repeated coordinate or a
coordinate in some countable $C\subseteq X$. The set $C$ may depend
on the sequence and on $T$.

Then every subspace of every finite power of $X$ is
[Rothberger](../properties/rothberger.md).

## Proof

Call the families in the sequence its rows. Induct on $m$. In the
one-point power $X^0$ choose a set containing the point from the first
row, if there is one, and make arbitrary choices elsewhere.

For $m\ge1$ use one infinite block of rows for the given selection. The
exceptional tuples lie on countably many slices $x_i=c$, with
$c\in C$, and diagonals $x_i=x_j$, with $i\ne j$.

Each of these sets is the image of $X^{m-1}$ by a continuous map
inserting a fixed value or repeating an entry. Allocate a separate
infinite block of the remaining rows to each such map. Pull back
the families on its block and use the induction hypothesis on the
inverse image of $T$. The corresponding original sets cover the
part of $T$ on that slice or diagonal. Make arbitrary choices on any
unused rows.

Every open cover of a subspace can be lifted to an open family in
the ambient power covering that subspace. Applying the conclusion
to the lifted families gives the required selections. $\blacksquare$
