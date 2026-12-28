---
name: Strong star-Lindelöfness in Katětov extensions of discrete spaces
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, ~result.strongly-star-lindelof, arg1.countable]
status: lean
lean: TopologyByExample.KatetovExtension.countable_of_discrete_of_stronglyStarLindelof
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.countable_of_discrete_of_stronglyStarLindelof _ _ h
---
## Statement

If a [discrete](../properties/discrete.md) space $X$ has a
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
[Katětov extension](../operators/katetov-extension.md), then $X$ is
[countable](../properties/countable.md).

## Proof

Suppose $X$ were uncountable. Since $|X|\cdot\aleph_0=|X|$, take
uncountably many pairwise disjoint countably infinite subsets $A_i$
of $X$. For each $i$ choose a free ultrafilter containing $A_i$.
It determines an added point $p_i$, and these points are distinct.

The sets $U_i=A_i\cup\{p_i\}$ are disjoint and open. The selected
points form a closed set since the
[remainder is closed and discrete](katetov-extension-remainder.md).
Adjoin the complement of that closed set to the family of $U_i$ to
obtain an open cover. A set of points whose star covers the extension
must meet each $U_i$, since only $U_i$ contains $p_i$. No countable
set can do this. $\blacksquare$
