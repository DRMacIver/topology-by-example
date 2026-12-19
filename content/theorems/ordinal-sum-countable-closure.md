---
name: "Countable closure of finite levels in an ordinal sum"
kind: general
status: lean
lean: TopologyByExample.Miller.countablyClosed_finiteLevels_ordinalSum_iff
---
## Statement

Call a family *countably closed* if it is closed under countable
unions and countable intersections. Write $A_{<\omega}(D)$ for
the [union of the finite alternating levels](ordinal-sum-finite-levels.md)
of a family $D$.

Let $S(F)$ be the [ordinal sum of families](ordinal-sum-families.md)
over a linear order $I$, with $\varnothing,X_i\in F_i$ at every $i$.
Then $A_{<\omega}(S(F))$ is countably closed if and only if
$A_{<\omega}(F_i)$ is countably closed for every $i$.

## Proof

*From the components.* The [finite rank formula](ordinal-sum-finite-levels.md)
identifies the family in question with the ordinal sum of the
$A_{<\omega}(F_i)$. If all these families are countably closed, apply
commutation of the ordinal sum with [unions](ordinal-sum-unions.md)
and [intersections](ordinal-sum-intersections.md) of sequences.

*From the sum.* Fix a component $i$ and a sequence of members of
$A_{<\omega}(F_i)$. Insert each member as the $i$th slice, with all
earlier slices full and all later slices empty. These sets belong
to $A_{<\omega}(S(F))$ by the same formula. Apply countable closure
there and take the $i$th slices of the resulting union and intersection. $\blacksquare$
