---
name: A maximal family containing the prescribed rows
order: 1
status: lean
lean: TopologyByExample.LabelledCylinders.exists_family
---
## Statement

There is a maximal family of admissible rows with disjoint tails for
each pair of distinct rows, containing the two classes prescribed in
the [definition](../index.md).

## Proof

A row splitting at $0$ is admissible. All but at most one cell avoid
$D_o$, so their heights are zero. Admissibility is part of the
requirement for the second class.

*Two rows splitting at $0$.* Let $r,s$ be distinct prescribed rows
with constant lengths $m,l$ respectively. If $m=l$ their labels conflict
at that position, so their cells are disjoint. Suppose $m>l$.
If a cell of $r$ meets a cell of $s$, its centre has the same first
letter as the centre of that cell of $s$, and has letter $\ell_s$
at position $l$. Sparseness allows this for only finitely many
centres of $r$. Removing these by taking a tail suffices. The case
$m<l$ follows by interchanging the rows.

*Two rows splitting at $1$.* Compare any cells of distinct prescribed
rows. If their lengths agree, the labels conflict. Otherwise the label
at the earlier position conflicts with the letter $b$ in the longer
prefix, since only a row splitting at $0$ has label $b$.

*One of each.* All cells of the row splitting at $1$ have the same
first letter. A tail of the row splitting at $0$ avoids that letter.

Thus the prescribed rows already have the required properties.
The union of a chain of families with these properties still has them,
as any two of its rows occur together in one family of the chain.
Zorn's lemma gives the required maximal family. $\blacksquare$
