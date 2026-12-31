---
name: 'Building the matrix through the countable ordinals'
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.exists_chart
order: 5
---
## Statement

Under [diamond](../../../axioms/diamond.md) there is a
[matrix](../index.md) with [guessed tables](prediction.md)
satisfying the following conditions. At each $\alpha<\omega_1$
consider the matrix first on the old rows and columns, then with
row $\alpha$ and columns $(\alpha,j)$ for $j\in\mathbb N$ added.
Evaluate codes in the current cube. Write $\chi_j$ for the new
coordinate $(\alpha,j)$.

Before and after each stage there is a countable list of recorded
sequences of cylinders on the current columns. The following
requirements hold by the end of the stage.

1. If every $C_\alpha(n,E)$ for finite old $E$ is old and contains
   $K_E$, the list includes $(C_\alpha(n,E_n))_n$ for some finite
   old row sets $E_n$.
2. Each unit vector $u_n$ maps under the new row to the value of an
   old code. If every $T_\alpha(n,D)$ for finite old $D$ is old and
   its value vanishes on $D$, the code for each $u_n$ can be taken
   to be $T_\alpha(n,D_n)$ for some finite old column set $D_n$.
3. Suppose all the codes $T_\alpha(n,\varnothing)$ are old. Either
   their values lie in a single block, or the list includes the
   sequence of cylinders $(\{\chi_j=0\})_j$ and for each $i$ some
   term $w_i$ of the sequence of values satisfies
   $\chi_j(w_i)=1$ for all $j\le i$.

All equalities between codes and all recorded sequences persist
from the start of a stage to its end, and from its end to the full
matrix. Before and after each stage, and in the full matrix, infinitely many initial rows
are [rich](detection.md) for each block. Each block lies in one
member of each recorded sequence, reading cylinders on their original
coordinates.

## Proof

Start with the initial rows and columns and an empty list.
The coordinate projections on any initial row omitted
from a block vanish on the block and detect all the respective unit
vectors. Only finitely many rows occur in each block.

At a countable stage the old rows, columns and list of sequences are
countable. If the hypothesis of 1 holds, enumerate all finite old row
sets as $(E_n)$ and record $(C_\alpha(n,E_n))_n$. Every old block is
covered by the corresponding term. Otherwise we can record the
constant sequence of whole cubes.

If the hypothesis on the table in 2 holds, let $A_n$ consist of the values
of $T_\alpha(n,D)$ for finite old $D$. Each $A_n$ meets every basic
neighbourhood of zero. Apply the
[selection lemma](selection.md) to choose $y_n\in A_n$ and use its
sum map for the new row. In the invalid case use $A_n=\{0\}$.
Every new block is contained in the sum of an old block with the
new row image, so the lemma preserves richness and coverage.
Old codes still have the same values.

If the codes in 3 are old and their values still lie in no single
block after adding the row, use the [separation construction](columns.md)
for the new columns. It supplies the terms $w_i$ and preserves all
existing code equalities. In the remaining cases take zero columns.
In either case some new column vanishes on each block, so the sequence
of zero cylinders can be recorded. The characters witnessing richness
and the earlier cylinders still work by projection.

At limits take unions of the rows, columns and lists, reading each
matrix entry as soon as its two tags are both present. Every entry
is a continuous homomorphism, so each row map is continuous into
the product. To check an earlier equality, test any one coordinate
at a stage containing that coordinate and the two codes. Every finite
block appeared earlier. For each recorded sequence and block, there
was a stage containing both. Its covering member still works, as
do the characters witnessing richness. The same argument applies
at the final union.
$\blacksquare$
