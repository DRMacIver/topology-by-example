---
name: "Finite ranks in an ordinal sum depend on at most one component"
kind: general
status: lean
lean: TopologyByExample.Miller.finiteLevels_ordinalSum
---
## Statement

Write $A_{<\omega}(D)=\bigcup_{n<\omega}A_n(D)$ for the union
of the [alternating levels](ordinal-sum-alternating-levels.md)
over a family of sets $D$.

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
Then
$$A_{<\omega}(S(F))=S\big((A_{<\omega}(F_i))_{i\in I}\big).$$

## Proof

A set in any finite level on the left is layered, with every slice in
that level of the corresponding component, by the
[finite level formula](ordinal-sum-alternating-levels.md). This gives
inclusion in the right side.

For the converse, a set on the right with all slices empty or full is
already in the initial family. Otherwise it has a unique partial slice.
Choose a finite level containing that slice in its component.
Every other slice is empty or full and hence available at this same
level. The finite level formula now puts the set in the level chosen. $\blacksquare$
