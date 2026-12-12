---
name: Finitely many nonisolated points suffice for finitely many orbits
kind: general
concerns:
  properties: [finitely-many-orbits]
status: lean
lean: TopologyByExample.HomeoGroups.finite_orbits_of_finite_exceptions
---
## Statement

Suppose every point of $X$ outside a finite set $N$ is isolated.
Then $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

For each $x\notin N$ record $N\cap\overline{\{x\}}$. If two points $x,y$
outside $N$ have the same record, their transposition is continuous.
Indeed, continuity is automatic at isolated points. For $z\in N$, either
every neighbourhood of $z$ contains both $x$ and $y$, or there is a
neighbourhood missing both. In the first case each neighbourhood is
invariant under the transposition, and in the second the transposition
is the identity near $z$.

The transposition is its own inverse, so the points with any one record
lie in the same orbit. Only finitely many subsets of $N$ are available
as records, and $N$ itself contributes at most finitely many further
orbits. $\blacksquare$
