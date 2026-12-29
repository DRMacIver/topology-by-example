---
name: A dense orbit and relatively compact iterates give a group rotation
kind: general
concerns:
  properties: [compact, t2, admits-topological-group-structure]
status: lean
lean: TopologyByExample.TorusRigidity.translation_of_compact_iterates
---
## Statement

Let $h$ be a homeomorphism of a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$. Suppose that the orbit of
$o\in X$ under all integer powers of $h$ is dense, and that these
powers have compact closure in $C(X,X)$ with the compact-open topology.
There is a [compatible topological group law](../properties/admits-topological-group-structure.md)
on $X$ making it abelian with identity $o$ and satisfying
$h(x)=h(o)x$ for all $x$.

## Proof

Let $K$ be the closure of the powers in $C(X,X)$. Evaluation at $o$
maps $K$ continuously onto $X$, since the image is compact and contains
the dense orbit. For $f\in K$ and $n\in\mathbb Z$ we have
$$
f(h^n(o))=h^n(f(o)).
$$
Indeed this equality holds on the powers and is closed as a condition
on $f$. Thus $f(o)$ determines $f$ on a dense subset and hence everywhere.
Evaluation at $o$ is therefore a homeomorphism from $K$ to $X$.
Write $F:X\to K$ for its inverse.

Set $x y=F(x)(y)$. Evaluation is jointly continuous since $X$ is
locally compact Hausdorff, so this operation is continuous. On the
dense orbit it satisfies
$$
h^m(o)h^n(o)=h^{m+n}(o).
$$
The associative, commutative and identity laws hold on tuples from
that orbit. Each law is closed in the relevant power of $X$, so it
holds everywhere.

The relation $xy=o$ is compact. Its first projection contains the
orbit, so by closedness it is all of $X$. Thus every element has an
inverse, necessarily unique by the monoid laws. The first projection
is now a continuous bijection from a compact space to a Hausdorff
space, hence a homeomorphism. Its inverse followed by the second
projection gives continuous inversion. Finally $F(h(o))=h$ by
the uniqueness of the map in $K$ with the given value at $o$.
$\blacksquare$
