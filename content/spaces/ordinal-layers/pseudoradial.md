---
value: true
status: lean
lean: TopologyByExample.OrdinalLayers.pseudoradial
---
## Proof

Let $A$ contain every limit of every well-ordered net of its points.
This property passes to inverse images under continuous maps. On an
ordinal interval it implies closedness. Indeed a missing closure point
would have points of the set cofinal strictly below it, and these,
in increasing order, converge to it.

Applying this to the convergent sequences with their limits and the
ordinal intervals in the [definition](index.md) gives the first three
openness conditions for the complement of $A$. If $q$ has finite label
$L$, the constant sequence at any $y\in\bigcap L$ converges to $q$.
Thus if $q$ is outside $A$ then so is the whole intersection. This gives
the fourth condition, so $A$ is closed. $\blacksquare$
