---
name: Periodic homeomorphisms of finite-dimensional CW-complexes
kind: implication
hypotheses: [cw-complex, finite-dimensional, torsion-homeomorphism-group]
conclusion: discrete
status: lean
lean: TopologyByExample.CWComplexes.discrete_of_torsion
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md)
[CW-complex](../properties/cw-complex.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [discrete](../properties/discrete.md).

## Proof

If all cells are vertices, the weak topology is discrete.
Otherwise, since [cell dimensions are bounded](cw-finite-dimensional-compact-pieces.md),
there is a cell of greatest dimension $d>0$. Its open cell is
open in the whole space. Its complement meets every other closed
cell in that whole cell and meets its own closed cell in the
boundary, which is compact.

Identify the open cell with the open unit ball of $\mathbb R^d$
in the sup norm. Put $a=(1/4,\ldots,1/4)$ and define on all of $\mathbb R^d$
$$
T(v)=v+\max\{0,1-2\|v\|\}a.
$$
The displacement $T(v)-v$ has Lipschitz constant at most $1/2$.
For each $w$ the contraction $v\mapsto w-(T(v)-v)$ on $\mathbb R^d$
has a unique fixed point, giving the unique solution of $T(v)=w$.
The bound on the displacement makes the inverse $2$-Lipschitz.
Since $T$ fixes all points of norm at least $1/2$, it restricts to
a homeomorphism of the open unit ball. This homeomorphism extends
by the identity to the whole complex.

By injectivity the iterates of zero stay inside the ball of radius
$1/2$. Their first coordinate increases strictly at each step, so
no positive iterate of this homeomorphism is the identity.
$\blacksquare$
