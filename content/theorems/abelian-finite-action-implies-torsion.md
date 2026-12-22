---
name: Torsion from a finite action on indistinguishability classes
kind: general
concerns:
  properties: [abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.torsion_of_finite_nhds_actions
---
## Statement

Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $X$ is abelian and induces only finitely many permutations of the
classes of topologically indistinguishable points. Then the group is
[torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Let $h$ be a homeomorphism of $X$ onto itself. Some two powers
$h^m,h^n$, with $m<n$, induce the same permutation of the classes.
Thus $f=h^{n-m}$ preserves each class.

For $x \in X$, let $s$ interchange $x$ and $f(x)$ and fix all other
points, taking $s$ to be the identity if $f(x)=x$. Since $x$ and $f(x)$
are indistinguishable, $s$ preserves every open set, so $s$ is a
homeomorphism. Commutativity gives
$f^2(x)=f(s(x))=s(f(x))=x$. Hence $h^{2(n-m)}$ is the identity.
$\blacksquare$
