---
name: Separation properties of layered blade fans
kind: transfer
operator: layered-blade-fan
clauses:
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.functionallyHausdorffSpace_iff
lean_proof: "⟨(TopologyByExample.BladeFan.t2Space_iff (X := X) (k := some true)).2, (TopologyByExample.BladeFan.t2Space_iff (X := X) (k := some true)).1, (TopologyByExample.BladeFan.t25Space_iff (X := X) (k := some true)).2, (TopologyByExample.BladeFan.t25Space_iff (X := X) (k := some true)).1, (TopologyByExample.BladeFan.functionallyHausdorffSpace_iff (X := X) (k := some true)).2, (TopologyByExample.BladeFan.functionallyHausdorffSpace_iff (X := X) (k := some true)).1⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is, it is [Urysohn](../properties/urysohn.md) if and only if $X$ is, and it is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is.

## Proof

If $X$ is Hausdorff, Urysohn or functionally Hausdorff, then the product $X\times C$ is [Hausdorff](product-t2.md), [Urysohn](product-urysohn.md) or [functionally Hausdorff](product-functionally-hausdorff.md), respectively, because $C$ has all three properties. The cone $K$ inherits this from the product, as [cones over Hausdorff spaces are Hausdorff](uniform-cone-t2.md), [cones over Urysohn spaces are Urysohn](uniform-cone-urysohn.md) and [cones over functionally Hausdorff spaces are functionally Hausdorff](uniform-cone-functionally-hausdorff.md). These properties pass to finer topologies.

For the converses, we first show that $K$ has the property if $\Phi_{1}^{\ast}(X)$ does. Let $z$ and $w$ be distinct points with disjoint neighbourhoods $U\setminus E$ and $U'\setminus E'$ in $\Phi_{1}^{\ast}(X)$, where $U$ and $U'$ are open in $K$ and $E,E'\in\mathcal J$. Then $U\cap U'\subseteq E\cup E'$, so $U\cap U'=\emptyset$ by the first fact in the [description of the fan](../operators/layered-blade-fan.md). The set $U\setminus E$ is dense in $U$ and $U'\setminus E'$ is dense in $U'$ in the topology of $K$, by the first fact. So by the third fact, the closures of $U\setminus E$ and $U'\setminus E'$ in $\Phi_{1}^{\ast}(X)$ are the closures of $U$ and $U'$ in $K$. So if the former are disjoint, then so are the latter. Finally, the two spaces have the same continuous real functions. The three properties pass from $K$ to its subspace $X\times\{c\}\times\{1\}$ for $c\in C$, which is a copy of $X$. $\blacksquare$
