---
name: 'The Lindelöf property from countable spread or extent when the one-point compactification is a W-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~result.w-space, ~arg1.countable-spread, arg1.lindelof]
  - [~arg1.locally-relatively-compact, ~result.w-space, ~arg1.t0, ~arg1.countable-extent, arg1.lindelof]
status: lean
lean: TopologyByExample.WSpace.lindelof_of_spread
lean_proof: >-
  ⟨@TopologyByExample.WSpace.lindelof_of_spread X t,
  @TopologyByExample.WSpace.lindelof_of_extent X t⟩
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
is a [$W$-space](../properties/w-space.md). Then $X$ is
[Lindelöf](../properties/lindelof.md) if it has
[countable spread](../properties/countable-spread.md), or if it is
[$T_0$](../properties/t0.md) and has
[countable extent](../properties/countable-extent.md).

## Proof

Suppose $X$ is not Lindelöf. Enlarge each
[excluded compact set](one-point-w-space-compact-moves.md)
$K(t)$ to an open set $U(t)$ with compact closure.

Choose $x_\xi$ for $\xi<\omega_1$ outside all $U(t)$ for finite
histories $t$ drawn from earlier points. At each stage there are
only countably many such histories, so the compact sets $\overline{U(t)}$
cannot cover $X$.

In the $T_0$ case we may choose each $x_\xi$ closed. Indeed,
the closure of a singleton is compact since it lies in the compact
closure of an open neighbourhood. It has a minimal nonempty closed
subset by compactness and Zorn's lemma, and this subset is a
singleton by $T_0$. Replacing a point by this closed specialisation
keeps it outside every open set that omitted it.

For $\eta<\xi$, some $K(t)$ with entries from $\{x_\eta\}$
contains $x_\eta$. The open set $U(t)$ contains $x_\eta$ and
misses $x_\xi$, while the open set $X\setminus K(t)$ contains
$x_\xi$ and misses $x_\eta$. Thus the points are distinct
and neither specialises to the other.

Every compact set meets $D=\{x_\xi:\xi<\omega_1\}$ only finitely.
Otherwise choose a strictly increasing sequence of indices whose
points belong to that compact set. Some $K(t)$ contains all these
points with $t$ drawn from the sequence, contradicting the choice
of any term later than every entry of $t$.

Each point of $X$ therefore has a neighbourhood meeting $D$ in
only finitely many points. At a point of $D$ we can remove the
closures of the other finitely many points and still have a
neighbourhood, so $D$ is discrete. This contradicts countable
spread. In the $T_0$ case the chosen points are closed, so
$D$ is also closed, contradicting countable extent. $\blacksquare$
