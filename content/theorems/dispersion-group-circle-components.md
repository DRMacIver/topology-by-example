---
name: Path components of groups with a countable dispersion set and a nontrivial fundamental group
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, has-countable-dispersion-set, finite-fundamental-group, abelian-fundamental-group]
  spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.component_circle
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If the fundamental group at some point is nontrivial, every path component
of $G$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Hausdorffness gives unique sequential limits. The nontrivial fundamental
group therefore gives a [continuous injection](curve-no-circle-trivial-fundamental.md)
$e:S^1\to G$. For each $x\in G$ the translate
$$e_x(t)=xe(1)^{-1}e(t)$$
is an embedding because the circle is compact and $G$ is Hausdorff.
Its image lies in the path component of $x$ since $e_x(1)=x$.

If $y$ is in the same path component, join $x$ to $y$ by a path.
The [fundamental groups of a topological group are abelian](admits-topological-group-structure-implies-abelian-fundamental-group.md),
so the two circle loops commute after transport to a common basepoint.
The [commuting circle criterion](curve-commuting-circles.md) now gives
$e_y(S^1)=e_x(S^1)$. Thus $y$ belongs to $e_x(S^1)$, which consequently
fills the path component. $\blacksquare$
