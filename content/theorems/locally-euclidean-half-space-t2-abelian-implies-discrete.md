---
name: Commuting homeomorphisms force discreteness in Hausdorff spaces with half-space charts
kind: implication
hypotheses: [locally-euclidean-half-space, t2, abelian-homeomorphism-group]
conclusion: discrete
status: lean
lean: TopologyByExample.LocalModels.Variable.discrete_of_abelian
---
## Statement

A [Hausdorff](../properties/t2.md) space that is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
and has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [discrete](../properties/discrete.md).

## Proof

Suppose the space is not discrete. A chart at a nonisolated point has
positive dimension $n$. Its image contains a point with positive last
coordinate, so some point $x$ has an ordinary Euclidean chart of
dimension $n$.

Such a point can be [moved by a homeomorphism fixing everything outside
any prescribed neighbourhood](euclidean-chart-point-moves.md).
Choose such a homeomorphism $f$ moving $x$. Transporting the chart by
$f$ gives a Euclidean chart at $f(x)$. The complement of $\{x\}$ is a
neighbourhood of $f(x)$, so another homeomorphism $g$
moves $f(x)$ while fixing $x$. Then $g(f(x))\ne f(x)=f(g(x))$,
contradicting commutativity. $\blacksquare$
