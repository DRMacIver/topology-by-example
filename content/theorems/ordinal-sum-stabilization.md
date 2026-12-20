---
name: "An ordinal sum stabilises at a finite level exactly when every component does so by that level"
kind: general
status: lean
lean: TopologyByExample.Miller.finiteLevels_eq_alt_ordinalSum_iff
---
## Statement

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
Write $A_n(D)$ for the [alternating levels](ordinal-sum-alternating-levels.md)
over a family $D$ and $A_{<\omega}(D)$ for their union.
For any $n\in\mathbb N$,
$$A_{<\omega}(S(F))=A_n(S(F))
\quad\Longleftrightarrow\quad
(\forall i\in I)\ A_{<\omega}(F_i)=A_n(F_i).$$

## Proof

*From the components.* Apply the ordinal sum to the given equalities
and use the formulas for [each level](ordinal-sum-alternating-levels.md)
and [their union](ordinal-sum-finite-levels.md).

*From the sum.* For any $E\in A_{<\omega}(F_i)$ insert $E$ at $i$,
filling all earlier components and leaving all later ones empty.
This set belongs to $A_{<\omega}(S(F))$ by the union formula.
Hence it belongs to $A_n(S(F))$, so its $i$th slice belongs to
$A_n(F_i)$. The opposite inclusion holds by definition. $\blacksquare$
