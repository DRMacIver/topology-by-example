---
name: 'Encoding avoidance of paths in a countable power'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [countable-power]
  spaces: [height-bound-grid, height-bound-grid-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.countable_obstruction
---
## Statement

The countable power of the
[grid with height bounds](../spaces/height-bound-grid/index.md)
fails the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
at the constant origin, for any positive scale in the definition
of the grid.

## Proof

Let $D$, $R$, $b_i$ and $C(z,k)$ be as in the
[two grid tests](transversal-path-tests.md). The countable power
can carry out both tests at once, even though each factor uses
only the second test.

The path $u$ of all ones lies outside $R$ and differs from every
$b_i$ at zero. Thus a set converging to the origin in the second
grid must avoid some cone at $u$. Fix an injection $h:D\to\mathbb N$.
For $z\in R$ put
$$
 d_z(a)=\min\{k:a\notin C(z,k)\},
 \qquad e_z(a)=(u\restriction d_z(a),h(a)).
$$
The minimum exists since the word in $a$ has finite length.
The map $e_z$ is injective. Now $e_z[A]$ converges to the origin
if and only if $d_z$ is bounded on $A$. Indeed, avoiding a cone at
$u$ gives a bound, and bounded word lengths make every requirement
of the second test vacuous at sufficient depth. Since
$d_z(a)>k$ exactly when $a\in C(z,k)$, the bound says precisely
that $A$ misses some cone at $z$.

Use the identity and the maps $e_z$, $z\in R$, as the coordinates
of a map $e$ into the power. There are countably many since the
set of finite subsets of $\mathbb N$ is countable. For $A\subseteq D$
the set $e[A]$ converges to the constant origin exactly when
all the coordinate images converge to the origin. Necessity follows
by projection. For sufficiency each coordinate is injective, so
the finitely many exceptions in each of the finitely many
coordinates of a basic neighbourhood exclude only finitely many
tuples.

The identity checks the second test, and the other coordinates
together check the first. The
[obstruction from the combined tests](transversal-path-intersection.md)
applies to $e$. $\blacksquare$
