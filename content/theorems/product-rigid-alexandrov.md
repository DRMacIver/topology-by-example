---
name: Products with a rigid connected Alexandrov factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.rigid, result.rigid]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~result.finitely-many-orbits, arg1.finite]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~result.open-orbits, arg1.discrete]
  - [~arg1.rigid, ~arg1.connected, ~arg1.alexandrov, ~arg2.t1, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.alexandrov
lean_proof: "TopologyByExample.HomeoGroups.ProductAction.alexandrov (X := X) (Y := Y)"
---
## Statement

Let $X$ and $Y$ be nonempty, with $X$ [rigid](../properties/rigid.md).
Suppose $X$ is a [connected](../properties/connected.md)
[Alexandrov](../properties/alexandrov.md) space and $Y$ is [T₁](../properties/t1.md).

If the homeomorphism group of $Y$ is trivial, finite, countable, abelian,
torsion or a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
the same holds for $X\times Y$. The
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md)
also passes from $Y$ to $X\times Y$.

If $X\times Y$ has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is finite and $Y$ has finitely many orbits.
If its [orbits are open](../properties/open-orbits.md), then $X$ is discrete.
If $Y$ is separable and $X\times Y$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then $X$ is countable dense homogeneous.

The same holds with the two factors exchanged.

## Proof

Every continuous map $X\to Y$ is constant. Indeed, each fibre is closed
and its complement is a union of closed fibres, hence closed by the
Alexandrov property. Connectedness then forces any nonempty fibre to
be all of $X$.

For a product homeomorphism $h$, it follows that the second coordinate
of $h(x,y)$ depends only on $y$. Write it as $g(y)$. The same argument
applied to $h^{-1}$ gives an inverse to $g$, and both maps are continuous
by restricting to a fixed first coordinate and projecting. Thus $h$
restricts to a homeomorphism of $X\times\{y\}$ onto $X\times\{g(y)\}$.
Rigidity gives $h(x,y)=(x,g(y))$.

Conversely, every homeomorphism $g$ of $Y$ extends in this way, and
[extension is a topological embedding](product-compact-open-homeo-group-second-factor.md)
for the compact-open topologies. This gives all the group assertions.
Any fixed point $y$ of $g$ gives fixed points $(x,y)$ of $h$.
Each orbit is $\{x\}\times O$ for an orbit $O$ in $Y$. Finitely many
orbits thus require finitely many choices of both $x$ and $O$. If all
orbits are open, projection shows that each $\{x\}$ is open.

Finally let $D$ be countable dense in $Y$. Given countable dense sets
$A,B$ in $X$, a homeomorphism carrying $A\times D$ onto $B\times D$
forces $A=B$ by projection onto $X$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
