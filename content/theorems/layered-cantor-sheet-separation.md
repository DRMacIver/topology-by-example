---
name: Separation properties of layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.totally-separated, result.totally-separated]
  - [~result.totally-separated, arg1.totally-separated]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.functionallyHausdorffSpace_iff
lean_proof: "⟨(TopologyByExample.Sheet.t2Space_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.t2Space_iff (X := X) (P := ℕ → Bool) (b := true)).1, (TopologyByExample.Sheet.t25Space_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.t25Space_iff (X := X) (P := ℕ → Bool) (b := true)).1, (TopologyByExample.Sheet.functionallyHausdorffSpace_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.functionallyHausdorffSpace_iff (X := X) (P := ℕ → Bool) (b := true)).1, (TopologyByExample.Sheet.totallySeparatedSpace_iff (X := X) (P := ℕ → Bool) (b := true)).2, (TopologyByExample.Sheet.totallySeparatedSpace_iff (X := X) (P := ℕ → Bool) (b := true)).1⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered Cantor sheet](../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is, it is [Urysohn](../properties/urysohn.md) if and only if $X$ is, and it is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is. It is [totally separated](../properties/totally-separated.md) if and only if $X$ is.

## Proof

If $X$ is Hausdorff, Urysohn or functionally Hausdorff, then the product $X\times C$ is [Hausdorff](product-t2.md), [Urysohn](product-urysohn.md) or [functionally Hausdorff](product-functionally-hausdorff.md), respectively, because $C$ has all three properties. These properties pass to finer topologies.

For the converses fix $p\in C$, and let $x$ and $x'$ be distinct points of $X$. Suppose that $(x,p)$ and $(x',p)$ have disjoint neighbourhoods $U\setminus E$ and $U'\setminus E'$ in $\Sigma_C^{\ast}(X)$, with $U$ and $U'$ open in the product and $E,E'\in\mathcal J$. Then $U\cap U'=\emptyset$, since otherwise $U\cap U'\subseteq E\cup E'$, which is impossible by the first fact in the [description of the space](../operators/layered-cantor-sheet.md). So $\{y:(y,p)\in U\}$ and $\{y:(y,p)\in U'\}$ are disjoint neighbourhoods of $x$ and $x'$. Suppose next that the closures of $U\setminus E$ and $U'\setminus E'$ in $\Sigma_C^{\ast}(X)$ are disjoint. By the third fact there they are the closures of $U$ and $U'$ in the product, because $U\setminus E$ is dense in $U$. So the two neighbourhoods of $x$ and $x'$ have disjoint closures. Finally, $\Sigma_C^{\ast}(X)$ and $X\times C$ have the same continuous real functions. If one of them separates $(x,p)$ from $(x',p)$, then its restriction to $X\times\{p\}$ gives a continuous function on $X$ that separates $x$ from $x'$.

The spaces $\Sigma_C^{\ast}(X)$ and $X\times C$ have the same clopen sets, so one is totally separated if and only if the other is. Since $C$ is totally separated, $X\times C$ [is totally separated](product-totally-separated.md) if and only if $X$ is. $\blacksquare$
