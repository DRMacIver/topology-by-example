---
name: Permuting an infinite set of isolated points in a regular scattered space
kind: general
concerns:
  properties: [regular, scattered, finite, countable-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.extend_permutations_of_regular_scattered
---
## Statement

Every infinite [regular](../properties/regular.md)
[scattered](../properties/scattered.md) space $X$ has an infinite set
$D$ of isolated points such that every permutation of $D$ extends to a
homeomorphism of $X$.

## Proof

The space is [T₀](scattered-implies-t0.md) and hence
[Urysohn](t0-regular-implies-urysohn.md). If there is an infinite closed
set $D$ of isolated points, it is also open, so every permutation of
$D$ extends by the identity on its complement.

Otherwise the set of non-isolated points is nonempty. By scatteredness
it has a relatively isolated point $p$. By regularity choose a closed
neighbourhood $C$ of $p$ containing no other non-isolated point.
Then $D=C\setminus\{p\}$ is infinite, since otherwise deleting its
finitely many closed singletons would isolate $p$.

For every open neighbourhood $U$ of $p$, the set $C\setminus U$ is a
closed set of isolated points and hence finite. Extend a permutation of
$D$ by the identity. This map is continuous outside $C$ and at every
point of $D$. At $p$, its inverse image of $U$ contains all of $C$
except finitely many points of $D$, hence contains a neighbourhood
of $p$. The same argument applies to the inverse. $\blacksquare$
