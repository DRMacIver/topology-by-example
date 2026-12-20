---
name: Ordinal and cofinality
aliases: [ordinal, limit ordinal, successor ordinal, cofinal, cofinality, regular cardinal, singular cardinal, well-order]
topics: [set-theory-and-cardinals, order-and-domain]
summary: Canonical representatives of well-ordered sets (ordinals), their cofinality, and regular versus singular cardinals.
---
## Ordinals

A **well-order** on a set $X$ is a linear order in which every nonempty subset has a least element. An **ordinal** (in the von Neumann construction) is a transitive set well-ordered by membership $\in$; every well-ordered set is order-isomorphic to a unique ordinal, and each ordinal $\alpha$ equals the set $\{\beta : \beta < \alpha\}$ of all smaller ordinals.

- A **successor ordinal** is an ordinal of the form $\alpha + 1 = \alpha \cup \{\alpha\}$.
- A **limit ordinal** is a nonzero ordinal that is not a successor ordinal (equivalently, $\lambda = \sup \{\alpha : \alpha < \lambda\}$ with $\lambda > 0$). The least infinite ordinal is $\omega$ (order type of $\mathbb{N}$), and the least uncountable ordinal is $\omega_1$.

Equipped with the [order topology](order-topology.md), an ordinal $\alpha$ forms an [ordinal space](../properties/ordinal-space.md), such as [$\omega_1$](../spaces/omega-one/index.md) and [$\omega_1 + 1$](../spaces/omega-one-plus-one/index.md).

## Cofinality and regular cardinals

A subset $C$ of a partially ordered set $(P, \le)$ is **cofinal** in $P$ if for every $x \in P$ there exists $c \in C$ with $x \le c$. The **cofinality** $\operatorname{cf}(\alpha)$ of a limit ordinal $\alpha$ is the least ordinal $\kappa$ for which there is an order-preserving map $\kappa \to \alpha$ with cofinal image (equivalently, the least cardinality of a cofinal subset of $\alpha$).

An infinite cardinal $\kappa$ is **regular** if $\operatorname{cf}(\kappa) = \kappa$ (for instance $\aleph_0$ and every successor cardinal $\aleph_{\alpha+1}$), and **singular** if $\operatorname{cf}(\kappa) < \kappa$ (for instance $\aleph_\omega$, which has cofinality $\aleph_0$). For example, $\omega_1$ has uncountable cofinality, so every countable subset of $\omega_1$ is bounded above, making $\omega_1$ [countably compact](../properties/countably-compact.md) but not [compact](../properties/compact.md).
