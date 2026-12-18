---
name: "Lifting an integral homology class together with a relation"
kind: general
concerns: {properties: [compact, metrizable, locally-path-connected, semilocally-simply-connected, torsion-free-homology]}
status: lean
lean: TopologyByExample.finite_homology_support
references:
  - {source: eda-kawamura-2000, locator: "Theorem 2.3", note: "The cited theorem gives a compact CW complex. Here a direct construction gives the local properties needed for factorisation."}
---
## Statement

Let $v\in H_i(X;\mathbb Z)$ with $i>0$, and let $n$ be an integer with
$nv=0$. There are a [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space $A$, a continuous map
$f:A\to X$ and $w\in H_i(A;\mathbb Z)$ such that
$$
f_*w=v,\qquad nw=0.
$$
We may take $A$ [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
Taking $n=0$ allows any class $v$.

## Proof

Choose a cycle $z$ representing $v$ and a chain $b$ with $\partial b=nz$.
Take a separate copy of the standard $(i+1)$-simplex for every simplex
appearing in $b$ or $z$. For a simplex from $z$, first extend its map by
combining two barycentric coordinates, so that the original map occurs
on a face.

Identify points when a permutation of the vertices takes one to the
other and the two maps agree under that permutation on the smallest
face containing the first point. This is an equivalence relation since
permutations carry smallest faces to smallest faces. It is closed, being
the finite union of graphs of permutations restricted to closed faces
on which the maps agree. Thus the quotient $A$ is compact Hausdorff.
It is second countable as a Hausdorff image of a compact second countable
space, hence metrizable. Local path connectedness passes to the quotient.

The maps induce $f:A\to X$. Any two occurrences of the same parametrised
face have the same map to $A$, since a bijection of their vertices extends
to a permutation. The lifted chains therefore satisfy both $\partial z'=0$
and $\partial b'=nz'$. Take $w=[z']$.

To see semilocal simple connectivity, fix $a\in A$. The representatives
of $a$ have only finitely many distinct coordinate values. Choose disjoint
open intervals around these values and zero, counting each value once.
In each simplex take the union of the coordinate boxes around the
representatives of $a$. Since the quotient map is closed, some closed
neighbourhood $W$ of $a$ has its entire preimage in these boxes.

Rounding each coordinate to its interval centre gives a locally constant
choice of representative of $a$ and preserves zero coordinates. Straight
line interpolation to the rounded point stays in the original face and
commutes with the identifying permutations. The interpolation descends
continuously since the product of the restricted quotient map with the
identity on the unit interval is a compact-to-Hausdorff surjection.
It contracts the inclusion of $W$ in $A$ to $a$, fixing $a$ throughout.
$\blacksquare$
