---
name: Homeomorphisms of a product with path-connected fibres over a space without paths
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~arg2.t0, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.totally-path-disconnected, ~arg2.path-connected, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ConnectedFibre.pathLaws
lean_proof: "TopologyByExample.HomeoGroups.ConnectedFibre.pathLaws (X := X) (Y := Y)"
---
## Statement

Let $X$ be a nonempty [totally path disconnected](../properties/totally-path-disconnected.md)
space and $Y$ a nonempty [path-connected](../properties/path-connected.md) space.
If both have the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
so does $X\times Y$.

Each of the following properties passes from $X\times Y$ to both factors.

* [Finitely many orbits](../properties/finitely-many-orbits.md)
* [Open orbits](../properties/open-orbits.md)
* [Homogeneity](../properties/homogeneous.md)
* [Bihomogeneity](../properties/bihomogeneous.md)

[Countable dense homogeneity](../properties/countable-dense-homogeneous.md)
passes to either factor whenever the other is [separable](../properties/separable.md).
If $X\times Y$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
one factor is a singleton. If $Y$ is [T₀](../properties/t0.md) with at least two points
and $X\times Y$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
then $X$ is [discrete](../properties/discrete.md).

The same holds with the two factors exchanged.

## Proof

A path in $X\times Y$ projects to a path in $X$, which is constant. As $Y$ is
path connected, the path components of $X\times Y$ are exactly the fibres $\{x\}\times Y$.
Thus a homeomorphism $h$ has the form
$$h(x,y)=(f(x),g_x(y)),$$
where $f$ permutes $X$ and each $g_x$ is a homeomorphism of $Y$.
By holding $y$ fixed and projecting onto $X$, continuity of $h$ and its inverse
gives continuity of $f$ and its inverse. The rest of the argument uses only this form of $h$ and is the same as for
[connected fibres over a totally disconnected space](product-connected-fibre-action.md).

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
