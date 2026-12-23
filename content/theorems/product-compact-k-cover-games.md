---
name: Compact cover games on products with a compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg2.k-lindelof, result.k-lindelof]
  - [~arg1.k-lindelof, ~arg2.compact, result.k-lindelof]
  - [~arg1.compact, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-menger, ~arg2.compact, result.k-menger]
  - [~arg1.compact, ~arg2.strategically-k-menger, result.strategically-k-menger]
  - [~arg1.strategically-k-menger, ~arg2.compact, result.strategically-k-menger]
  - [~arg1.compact, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-rothberger, ~arg2.compact, result.k-rothberger]
  - [~arg1.compact, ~arg2.strategically-k-rothberger, result.strategically-k-rothberger]
  - [~arg1.strategically-k-rothberger, ~arg2.compact, result.strategically-k-rothberger]
status: lean
lean: TopologyByExample.CompactProduct.wins_right
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.CompactProduct.countable_right X Y _ _ h k,
  fun h k ↦ @TopologyByExample.CompactProduct.countable_left X Y _ _ k h,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_right X Y _ _ _ _ h k,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_left X Y _ _ _ _ k h,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_right X Y _ _ _ _ h k,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_left X Y _ _ _ _ k h,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_right X Y _ _ _ _ h k,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_left X Y _ _ _ _ k h,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_right X Y _ _ _ _ h k,
  fun h k ↦ @TopologyByExample.CompactProduct.wins_left X Y _ _ _ _ k h⟩
---
## Statement

Let $X$ be [compact](../properties/compact.md). If $Y$ has one of the following properties, then so does the
[product](../operators/product.md) $X\times Y$:

* [$k$-Lindelöf](../properties/k-lindelof.md);
* [$k$-Menger](../properties/k-menger.md) or [strategically $k$-Menger](../properties/strategically-k-menger.md);
* [$k$-Rothberger](../properties/k-rothberger.md) or
  [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

The same holds with the factors interchanged.

## Proof

For an open $U\subseteq X\times Y$ let $U'=\{y\in Y:X\times\{y\}\subseteq U\}$. Its complement is the projection of the
closed set $(X\times Y)\setminus U$ along the compact factor $X$. This projection is closed, so $U'$ is open. If $U'=Y$, then
$U=X\times Y$.

Let $\mathcal U$ be an open $k$-cover of $X\times Y$. If $K\subseteq Y$ is compact, then some $U\in\mathcal U$ contains the
compact set $X\times K$, and then $K\subseteq U'$. So $\mathcal U'=\{U':U\in\mathcal U\}$ is an open $k$-cover of $Y$. For each
member of $\mathcal U'$ fix a $U\in\mathcal U$ from which it arises.

Given a cover of $X\times Y$ in one of the selection principles or games, apply the principle or strategy for $Y$ to
$\mathcal U'$ and select the corresponding members of $\mathcal U$. Let $L\subseteq X\times Y$ be compact, and let $K$ be its
projection to $Y$. Some selected $U$ has $K\subseteq U'$, and then $L\subseteq X\times K\subseteq U$. The same translation
turns a countable $k$-subcover of $\mathcal U'$ into one of $\mathcal U$. $\blacksquare$
