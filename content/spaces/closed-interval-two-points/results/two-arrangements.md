---
name: Two real arrangements of an interval and two isolated points
status: lean
lean: TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
---
## Statement

The real subspaces $A=\{0\}\cup[1,2]\cup\{3\}$ and
$B=[0,1]\cup\{2,3\}$ are homeomorphic. Each is homeomorphic to the topological
sum of $[0,1]$ and two isolated points.

## Proof

Map the interval summand to $[1,2]$ by $t\mapsto t+1$ and the two isolated
points to $0$ and $3$. This is a continuous bijection from the compact sum
onto the Hausdorff subspace $A$, hence a homeomorphism. For $B$, use the
identity on $[0,1]$ and send the isolated points to $2$ and $3$. This is
again a continuous bijection from a compact space to a Hausdorff space,
hence a homeomorphism. Composing one inverse with the other identifies
$A$ and $B$. $\blacksquare$
