---
name: "Ordinal sums commute with forming intersections of fixed nonzero arity"
kind: general
status: lean
lean: TopologyByExample.Miller.inters_ordinalSum
---
## Statement

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
For a nonempty index set $J$ write $V_J(D)$ for all intersections of
$J$-indexed families from $D$. Then
$$V_J(S(F))=S\big((V_J(F_i))_{i\in I}\big).$$

## Proof

*From the sum.* If the intersection meets a component, every term
meets it and fills all earlier components. Each slice is the intersection
of the corresponding slices.

*From the components.* Suppose a layered set $E$ has each slice in
the indicated family of intersections. If all slices are empty or full,
$E$ is in $S(F)$ and a constant family suffices. Otherwise write
its unique partial slice as $E_i=\bigcap_{j\in J}B_j$ with $B_j\in F_i$.
For each $j$, take the member of $S(F)$ with slice $B_j$ at $i$,
all earlier slices full and all later slices empty. Their intersection
is $E$, since $J$ is nonempty. $\blacksquare$
