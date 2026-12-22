---
name: Cofinite-point extensions and the compact-open topology on the homeomorphism group
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_compact_open_homeo_group
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). If the homeomorphism group of $X$ is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md), so is that of $E(X)$.

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. For any space $X$, extending a homeomorphism by fixing $p$ preserves openness in both directions, since it preserves open traces on $X$ and finiteness of complements. This gives an injective group homomorphism from $\operatorname{Homeo}(X)$ to $\operatorname{Homeo}(E(X))$.

Identify the groups by restriction. For compact $K$ and open $U$ write $[K,U]=\{h:h(K)\subseteq U\}$. The compact-open topology on the extension contains that on $X$, since compact subsets of $X$ remain compact and open subsets remain open. It also contains every set $\{h:h(b)=a\}$ for $a,b\in X$, since this is
$$
[E(X)\setminus\{b\}, E(X)\setminus\{a\}].
$$
The first set is compact because any cover member containing $p$ misses only finitely many points. The second is open since $X$ is Hausdorff.

These sets together generate the topology. Indeed, if $p\notin K$, the condition is $[K,U\cap X]$ on $X$. If $p\in K$ but $p\notin U$, it is impossible. Otherwise, when both contain $p$, it requires for each of the finitely many $a\in X\setminus U$ that $h(b)=a$ for some $b\in X\setminus K$.

Composition and inversion are continuous for the conditions from $X$ by hypothesis. For the remaining conditions, $gh(b)=a$ means $h(b)=c$ and $g(c)=a$ for some $c\in X$, while $h^{-1}(b)=a$ means $h(a)=b$. Both give open preimages. $\blacksquare$
