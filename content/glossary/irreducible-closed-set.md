---
name: Irreducible closed set
aliases: [irreducible set, irreducible subset, generic point]
topics: [order-and-domain, basics]
summary: A nonempty closed set that cannot be written as the union of two proper closed subsets, together with the notion of a generic point.
---
## Definition

A subset $A$ of a topological space $X$ is **irreducible** if $A$ is nonempty and whenever $A \subseteq F_1 \cup F_2$ with $F_1, F_2$ closed in $X$, either $A \subseteq F_1$ or $A \subseteq F_2$. Equivalently, $A$ is nonempty and any two nonempty subsets of $A$ open in $A$ have nonempty intersection.

In particular, a nonempty closed subset $F \subseteq X$ is an **irreducible closed set** if it cannot be expressed as $F = F_1 \cup F_2$ with $F_1, F_2$ proper closed subsets of $F$. A whole space $X$ is irreducible precisely when it is nonempty and [hyperconnected](../properties/hyperconnected.md).

## Generic points

A point $x$ of a closed subset $F \subseteq X$ is a **generic point** of $F$ if $F = \overline{\{x\}}$. Every point closure $\overline{\{x\}}$ is automatically an irreducible closed set: if $\overline{\{x\}} = F_1 \cup F_2$ with $F_1, F_2$ closed, then $x$ belongs to one of them, say $F_1$, and hence $\overline{\{x\}} \subseteq F_1$.

A space is [quasi-sober](../properties/quasi-sober.md) if every irreducible closed subset has at least one generic point, and [sober](../properties/sober.md) if every irreducible closed subset has a unique generic point. In a [Hausdorff](../properties/t2.md) space the only irreducible closed sets are singletons, so every Hausdorff space is sober.
