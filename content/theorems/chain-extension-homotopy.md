---
name: Homotopy groups of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.contractible, arg1.contractible]
  - [~arg1.contractible, result.contractible]
  - [~result.simply-connected, arg1.simply-connected]
  - [~arg1.simply-connected, result.simply-connected]
  - [~result.path-connected, arg1.path-connected]
  - [~arg1.path-connected, result.path-connected]
  - [~result.aspherical, arg1.aspherical]
  - [~arg1.aspherical, result.aspherical]
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~arg1.abelian-fundamental-group, result.abelian-fundamental-group]
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.torsion-free-fundamental-group, result.torsion-free-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~arg1.finitely-generated-fundamental-group, result.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.ChainExtension.aspherical_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.contractible_iff.mp,
  TopologyByExample.ChainExtension.contractible_iff.mpr,
  TopologyByExample.ChainExtension.simplyConnected_iff.mp,
  TopologyByExample.ChainExtension.simplyConnected_iff.mpr,
  TopologyByExample.ChainExtension.pathConnected_iff.mp,
  TopologyByExample.ChainExtension.pathConnected_iff.mpr,
  TopologyByExample.ChainExtension.aspherical_iff.mp,
  TopologyByExample.ChainExtension.aspherical_iff.mpr,
  TopologyByExample.ChainExtension.abelianFundamentalGroup_iff.mp,
  TopologyByExample.ChainExtension.abelianFundamentalGroup_iff.mpr,
  TopologyByExample.ChainExtension.torsionFreeFundamentalGroup_iff.mp,
  TopologyByExample.ChainExtension.torsionFreeFundamentalGroup_iff.mpr,
  TopologyByExample.ChainExtension.finitelyGeneratedFundamentalGroup_iff.mp,
  TopologyByExample.ChainExtension.finitelyGeneratedFundamentalGroup_iff.mpr⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) $C(X)$ of $X$ has each of
the following properties if and only if $X$ does.

* Being [contractible](../properties/contractible.md),
  [simply connected](../properties/simply-connected.md),
  [path connected](../properties/path-connected.md) or
  [aspherical](../properties/aspherical.md).
* Having an [abelian](../properties/abelian-fundamental-group.md),
  [torsion-free](../properties/torsion-free-fundamental-group.md) or
  [finitely generated](../properties/finitely-generated-fundamental-group.md)
  fundamental group.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$ and there is nothing to
prove. Suppose that $X$ is nonempty and separable. Let $i\colon X\to C(X)$ be
the inclusion and $r$ the collapse, so that $r\circ i$ is the identity.
Define a homotopy from the identity of $C(X)$ to $i\circ r$ by keeping
every point fixed for $t<1$ and applying $i\circ r$ at $t=1$. For
an open set $U$ we have $(i\circ r)^{-1}(U)\subseteq U$, since an
open set containing $r(z)$ contains $z$. The inverse image of $U$ under the
homotopy is therefore the open set
$$
([0,1)\times U)\cup([0,1]\times(i\circ r)^{-1}(U)).
$$
Thus $r$ is a homotopy equivalence. It induces a bijection on path
components and isomorphisms on the homotopy groups at each point and its
image. $\blacksquare$
