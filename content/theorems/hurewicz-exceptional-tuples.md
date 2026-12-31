---
name: 'Hurewicz selection off coordinate slices and diagonals'
kind: general
concerns:
  properties: [hurewicz, omega-hurewicz]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanTrace.hurewicz_power_subspace
---
## Statement

Let $X$ be a space. For each $m\geq 1$ suppose that for any sequence
$(\mathcal U_k)$ of open families in $X^m$ one can choose finite
$\mathcal F_k\subseteq\mathcal U_k$ and a countable $C\subseteq X$
such that every tuple
$$
x\in\bigcap_k\bigcup\mathcal U_k
$$
belongs to $\bigcup\mathcal F_k$ for all but finitely many $k$,
except possibly when two coordinates of $x$ agree or one belongs to $C$.

Then in every finite power the same conclusion holds without
exceptions. In particular every subspace of every finite power is
[Hurewicz](../properties/hurewicz.md).

## Proof

Induct on $m$. For the one-point space $X^0$ take a set containing
the point whenever one is available.

Call the families in
the sequence its rows. At the next step, keep the given finite selections. The exceptional
tuples lie in countably many slices $x_i=c$ with $c\in C$ and
diagonals $x_i=x_j$ with $i\ne j$. Each is the image of a continuous
map from the preceding power, inserting a fixed value or repeating
a coordinate. Pull the families back along each map and apply
induction. In row $k$ add to $\mathcal F_k$ the original sets
corresponding to the choices on the first $k$ of these maps.
Every exceptional tuple covered in each row is covered by these
enlargements from some row on.

For a subspace lift its open covers to open families in the full
power. Every point of the subspace lies in every row union, so the
selections satisfy the
[indexed form of the Hurewicz property](hurewicz-indexed-selections.md). $\blacksquare$
