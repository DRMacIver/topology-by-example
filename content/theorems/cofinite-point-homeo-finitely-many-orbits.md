---
name: Cofinite-point extensions and finitely many orbits
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.finitely-many-orbits
  - result.finitely-many-orbits
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_finitely_many_orbits
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ has [finitely many orbits](../properties/finitely-many-orbits.md) if and only if $X$ does.

## Proof

By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. For any space $X$, extending a homeomorphism by fixing $p$ preserves openness in both directions, since it preserves open traces on $X$ and finiteness of complements. This gives an injective group homomorphism from $\operatorname{Homeo}(X)$ to $\operatorname{Homeo}(E(X))$.

*From $X$ to $E(X)$.* Each orbit in $X$ remains a single orbit under the extended maps, and only the singleton $\{p\}$ is added.

*From $E(X)$ to $X$.* Every homeomorphism restricts to one of $X$, so removing that singleton leaves exactly the orbits of $X$. Finiteness follows in either direction. $\blacksquare$
