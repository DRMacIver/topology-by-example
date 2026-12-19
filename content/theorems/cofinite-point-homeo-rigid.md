---
name: Cofinite-point extensions and rigidity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.rigid
  - result.rigid
- - ~result.rigid
  - arg1.rigid
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_rigid
---
## Statement

Let $X$ be an infinite [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ is [rigid](../properties/rigid.md) if and only if $X$ is. Without any hypothesis on $X$, if $E(X)$ is rigid then so is $X$.

## Proof

*From $X$ to $E(X)$.* By the [fixed-point argument](cofinite-point-homeo-homeomorphism-fixed-point-property.md), every self-homeomorphism of $E(X)$ fixes $p$. Restriction to $X$ therefore embeds the group of $E(X)$ in that of $X$. A subgroup of a trivial group is trivial.

*From $E(X)$ to $X$.* For any space $X$, extending a homeomorphism by fixing $p$ preserves openness in both directions, since it preserves open traces on $X$ and finiteness of complements. This gives an injective group homomorphism from $\operatorname{Homeo}(X)$ to $\operatorname{Homeo}(E(X))$. The same subgroup argument applies. $\blacksquare$
