---
name: "Ordinal sums commute with forming unions of fixed nonzero arity"
kind: general
status: lean
lean: TopologyByExample.Miller.unions_ordinalSum
---
## Statement

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
For a nonempty index set $J$ write $U_J(D)$ for all unions of
$J$-indexed families from $D$. Then
$$U_J(S(F))=S\big((U_J(F_i))_{i\in I}\big).$$

## Proof

*From the sum.* A union meeting a component has a term meeting it.
That term fills every earlier component. Slicing the union gives the
union of the slices.

*From the components.* Suppose a layered set $E$ has each slice
in the indicated family of unions. If all slices are empty or full,
$E$ is in $S(F)$ and a constant family suffices. Otherwise write
its unique partial slice as $E_i=\bigcup_{j\in J}B_j$ with $B_j\in F_i$.
For each $j$, take the member of $S(F)$ with slice $B_j$ at $i$,
all earlier slices full and all later slices empty.
Their union is $E$, since $J$ is nonempty. $\blacksquare$
