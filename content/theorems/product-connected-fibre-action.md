---
name: Homeomorphisms of a product with connected fibres over a totally disconnected space
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.totally-disconnected, ~arg2.connected, ~arg1.homeomorphism-fixed-point-property, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.homogeneous, arg1.homogeneous]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.homogeneous, arg2.homogeneous]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.bihomogeneous, arg1.bihomogeneous]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.bihomogeneous, arg2.bihomogeneous]
  - [~arg1.totally-disconnected, ~arg2.connected, ~result.strongly-2-homogeneous, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.totally-disconnected, ~arg2.connected, ~arg2.t0, ~result.strongly-locally-homogeneous, arg2.subsingleton, arg1.discrete]
  - [~arg1.totally-disconnected, ~arg2.connected, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.totally-disconnected, ~arg2.connected, ~arg1.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ConnectedFibre.laws
lean_proof: "TopologyByExample.HomeoGroups.ConnectedFibre.laws (X := X) (Y := Y)"
---
## Statement

Let $X$ be a nonempty [totally disconnected](../properties/totally-disconnected.md)
space and $Y$ a nonempty [connected](../properties/connected.md) space.
If both have the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md),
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

The fibres $\{x\}\times Y$ are exactly the connected components.
Thus a homeomorphism $h$ has the form
$$h(x,y)=(f(x),g_x(y)),$$
where $f$ permutes $X$ and each $g_x$ is a homeomorphism of $Y$.
By holding $y$ fixed and projecting onto $X$, continuity of $h$ and its inverse
gives continuity of $f$ and its inverse. If both factors have the homeomorphism
fixed point property, first take a fixed point $x$ of $f$, then a fixed point
$y$ of $g_x$. This gives a fixed point $(x,y)$ of $h$.

The formula shows that an orbit projects into an orbit in each factor.
The reverse inclusions follow by acting on one coordinate alone.
Projections are open, so open orbits pass to the factors. Projecting finite sets
of orbit representatives gives finite sets of representatives, and in particular
transitivity passes to both factors. To interchange points in one factor,
hold the other coordinate fixed and interchange the resulting points in the product.
For strong 2-homogeneity, a pair of distinct points in a single fibre can never
map to a pair in different fibres, so both types cannot occur.

For countable dense homogeneity take two countable dense subsets in the factor
under consideration. Multiply each by the same countable dense subset of the other
factor and map one product onto the other by $h$. Projecting onto $X$ gives
a match by $f$ for the first factor. For the second factor restrict to one
fibre above the chosen dense subset of $X$. Since $h$ maps fibres bijectively
to fibres, $g_x$ gives the required match there.

Finally, if $Y$ is T₀ and has two distinct points, choose a nonempty proper
open set $V$ in $Y$. Every homeomorphism supported in $X\times V$ fixes a
point in each fibre, so its first coordinate is the identity. Thus every basic
neighbourhood for strong local homogeneity inside $X\times V$ projects onto
a singleton. These projections are open and cover $X$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
