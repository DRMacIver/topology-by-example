---
name: Symmetries of products with several initial chains
kind: general
concerns: {properties: [artinian, finite, t0, connected, rigid, homeomorphism-fixed-point-property, nontrivial-point-stabilizers, abelian-homeomorphism-group, torsion-homeomorphism-group, finite-homeomorphism-group]}
status: lean
lean: TopologyByExample.InitialChains.actions
---
## Statement

Suppose $X$ and $Y$ satisfy the
[initial chain conditions at every minimum](product-parallel-initial-chains.md)
and $Y$ is nonempty.

* If both spaces have the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
  so does their product.
* If $Y$ is rigid, rigidity of $X$ implies rigidity of the product,
  and a point of $X$ with trivial stabilizer gives one in the product.
* If both homeomorphism groups are [finite](../properties/finite-homeomorphism-group.md)
  or both are [torsion](../properties/torsion-homeomorphism-group.md),
  the group of $X\times Y$ has the corresponding property.
* If both are [abelian](../properties/abelian-homeomorphism-group.md)
  and either $X$ is connected or one factor is rigid, the
  homeomorphism group of the product is abelian.
* If $X$ is connected and each factor has a point with
  [trivial stabilizer](../properties/nontrivial-point-stabilizers.md),
  then so does the product.

## Proof

The vertical lines are permuted, so each homeomorphism takes the form
$(x,y)\mapsto(f(x),g_x(y))$, where $f$ and each $g_x$ are homeomorphisms.
Taking a fixed point $x$ of $f$ and a fixed point $y$ of $g_x$
gives a fixed point $(x,y)$. If $Y$ is rigid, every $g_x$ is the
identity, so the stabilizer of $(x,y)$ identifies with that of $x$.

The other [arguments for a single initial chain](product-initial-chain-actions.md)
also apply. There are only finitely many choices of maps when the groups
are finite. For torsion take a power acting trivially on the base and
then a common period on the fibres. The maps $g_x$ agree for comparable
$x$ and therefore coincide throughout a connected $X$. In that case
composition acts separately in the two coordinates, which proves
commutativity for abelian factors. Rigidity of either factor also
suffices, since only the maps in the other factor contribute.

For connected $X$, take $x$ and $y$ with trivial stabilizers. A
homeomorphism fixing $(x,y)$ fixes $x$ by $f$ and $y$ by the common
map $g$. Thus both maps are identities. $\blacksquare$
