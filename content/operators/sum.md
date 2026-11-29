---
name: Disjoint sum
arity: 2
lean: "{arg1} ⊕ {arg2}"
---
## Definition

The **disjoint sum** (topological sum, coproduct) $X \sqcup Y$ of spaces $X$
and $Y$ is the disjoint union of their underlying sets, a set $W$ being open
exactly when $W \cap X$ is open in $X$ and $W \cap Y$ is open in $Y$.

Both $X$ and $Y$ are then clopen in $X \sqcup Y$, and the subspace topology on
each is its original topology. Either summand may be empty: $X \sqcup \emptyset$
is homeomorphic to $X$.

In Lean this is Mathlib's `X ⊕ Y` (`Sum X Y`) with its `instTopologicalSpaceSum`.

## Role in the slice algorithm

For every property in slice S1, a sum has the property exactly when both
summands do (the transfer theorems `sum-*`). So the rows realised by spaces
are closed under coordinatewise AND, and every realisable row is the AND of
the rows of a few *base spaces*; the algorithm builds its witnesses as sums of
base spaces.
