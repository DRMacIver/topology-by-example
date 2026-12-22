---
name: Finitely many points with indistinguishable partners
kind: general
concerns:
  properties: [countable-homeomorphism-group, t0]
status: lean
lean: TopologyByExample.HomeoGroups.finite_inseparable_points
---
## Statement

In a space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md),
only finitely many points have a distinct topologically indistinguishable
partner.

## Proof

Otherwise there are either infinitely many indistinguishability classes
of size at least two, or one infinite class. In the first case choose a
pair of points in each of countably infinitely many such classes. In the
second case choose a sequence of distinct points of the infinite class
and pair consecutive terms. Either way we have disjoint pairs
$\{x_n,y_n\}$ for $n \in \mathbb N$, with $x_n$ indistinguishable
from $y_n$.

For each $A \subseteq \mathbb N$, swap $x_n$ with $y_n$ for $n \in A$,
fixing all other points. This permutation preserves every open set.
Distinct choices of $A$ give distinct homeomorphisms, contradicting
countability. $\blacksquare$
