---
name: Two added points in a space with abelian or sharply transitive symmetry
kind: transfer
operator: double-cofinite-point
clauses:
  - [~arg1.t1, ~arg1.abelian-homeomorphism-group, arg1.compact, result.abelian-homeomorphism-group]
  - [~arg1.t1, ~arg1.homogeneous, ~arg1.abelian-homeomorphism-group, arg1.finite, result.abelian-homeomorphism-group]
  - [~arg1.t1, ~arg1.uniquely-homogeneous, arg1.finite, result.compact-open-homeo-group]
  - [~arg1.t1, ~arg1.homogeneous, ~result.open-orbits, arg1.has-cofinite-topology]
status: lean
lean: TopologyByExample.CofinitePoint.Double.symmetric
---
## Statement

Let $X$ be [T₁](../properties/t1.md). If $X$ is noncompact or is
infinite and [homogeneous](../properties/homogeneous.md), an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
on $X$ gives one on the
[double cofinite-point extension](../operators/double-cofinite-point.md)
$E_2(X)$.

If $X$ is infinite and [uniquely homogeneous](../properties/uniquely-homogeneous.md),
the [compact-open homeomorphism group](../properties/compact-open-homeo-group.md)
of $E_2(X)$ is a topological group. If $X$ is homogeneous and $E_2(X)$
has [open orbits](../properties/open-orbits.md), then $X$ has the
[cofinite topology](../properties/has-cofinite-topology.md).

## Proof

Call a point special if all its open neighbourhoods are cofinite.
When $X$ is noncompact it has no special points, since a cover member
containing such a point would leave only finitely many points uncovered.

An infinite uniquely homogeneous $X$ also has no special points.
Otherwise homogeneity would make all points special, so $X$ would
have the cofinite topology by T₁. A transposition would then be a
nonidentity homeomorphism fixing a third point, contrary to uniqueness.
This applies in particular to an infinite homogeneous space with abelian
homeomorphism group. Indeed, an element fixing one point would then
fix every image of that point under the group.

When $X$ has no special points, the added points $p,q$ are the only
special points of $E_2(X)$, since $X$ is open there. Each homeomorphism
acts separately on $X$ and on $\{p,q\}$, and every such pair of actions
gives a homeomorphism. The group is therefore
$\operatorname{Homeo}(X)\times S_2$, which is abelian if
$\operatorname{Homeo}(X)$ is.

For infinite uniquely homogeneous $X$, prescribing the image of $p$
and of a single point of $X$ now determines a homeomorphism. Each
condition $h(a)=b$ is open in the compact-open topology since it amounts
to mapping $E_2(X)\setminus\{a\}$ into $E_2(X)\setminus\{b\}$. The
domain set is compact as it contains at least one of $p,q$, and the
target set is open by T₁. The homeomorphism group is thus discrete,
giving continuity of composition and inversion.

Finally, open orbits of $E_2(X)$ give
[open orbits of the first extension](cofinite-point-reflects-orbits.md).
For homogeneous $X$ this [forces the cofinite topology](cofinite-point-homogeneous-orbits.md).
$\blacksquare$
