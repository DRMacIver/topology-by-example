---
name: Compact-open group operations on a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.locally-connected, arg1.countable, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.CocountableAt.compactOpen
lean_proof: >-
  fun h k l ↦ or_iff_not_imp_left.mpr fun hc ↦ by
  let := h; let := k; let := l; let := not_countable_iff.mp hc;
  let : Nonempty X := inferInstance;
  exact (TopologyByExample.CocountableAt.compactOpen (p := Classical.choice))
---
## Statement

Let $X$ be an uncountable [compact](../properties/compact.md) [metrizable](../properties/metrizable.md)
[locally connected](../properties/locally-connected.md) space. Its
[cocountable coarsening](../operators/cocountable-coarsening.md) $\mathcal{C}(X)$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Let $p$ be the chosen point and $W=X\setminus\{p\}$. This open subspace is the same in $X$
and in $\mathcal{C}(X)$. Homeomorphisms of $\mathcal{C}(X)$ [are homeomorphisms of $X$ fixing
$p$](cocountable-coarsening-stabiliser.md), so restriction to $W$ is an injective
homomorphism $r$ into $\operatorname{Homeo}(W)$. As $W$ is locally compact, locally connected
and Hausdorff, [the compact-open topology $\tau$ makes $\operatorname{Homeo}(W)$ a topological
group](locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md).
It suffices to show that $r$ induces the compact-open topology on
$\operatorname{Homeo}(\mathcal{C}(X))$.

A compact subset of $W$ is compact in $\mathcal{C}(X)$ and an open subset of $W$ is open there,
so $r$ is continuous. Conversely let $K$ be compact and $U$ open in $\mathcal{C}(X)$.
Then $K$ [is compact in $X$](cocountable-coarsening-compact-subsets.md), hence closed.

* If $p\notin K$, then $h(K)\subseteq U$ exactly when $r(h)(K)\subseteq U\setminus\{p\}$.
* If $p\in K$ and $p\notin U$, then no $h$ satisfies $h(K)\subseteq U$.
* If $p\in K\cap U$, then $D=X\setminus U$ is a compact subset of $W$, and
  $h(K)\subseteq U$ exactly when $r(h)^{-1}(D)\subseteq W\setminus K$. This condition is open
  because inversion is $\tau$-continuous. $\blacksquare$
