---
name: Uniform-height cones over normal countably paracompact spaces are normal
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.normal, ~arg1.countably-paracompact, result.normal]
status: lean
lean: TopologyByExample.UniformCone.normalSpace_of_countablyParacompactSpace
lean_proof: "fun _ _ ↦ TopologyByExample.UniformCone.normalSpace_of_countablyParacompactSpace"
---
## Statement

If $X$ is [normal](../properties/normal.md) and [countably paracompact](../properties/countably-paracompact.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is normal.

## Proof

Let $A$ and $B$ be disjoint closed subsets of $C_u(X)$. At least one of $A$ and $B$ does not contain the apex $v$; exchanging the roles of $A$ and $B$ if necessary, assume $v \notin B$. Because $C_u(X) \setminus B$ is an open neighbourhood of $v$, there is $\varepsilon > 0$ such that $\{z \in C_u(X) : h(z) < \varepsilon\}$ is disjoint from $B$. Set $\delta = \varepsilon / 2$, $S = \{z \in C_u(X) : h(z) \ge \delta\}$, and $O = \{z \in C_u(X) : h(z) > \delta\}$.

The closed slab $S$ is homeomorphic to $X \times [\delta, 1]$. Since $[\delta, 1]$ is compact, [regular](../properties/regular.md) and [second countable](../properties/second-countable.md), $S$ is normal by the theorem on [normality of products with a compact regular second-countable factor](product-normal-compact-regular-second-countable.md). The traces $A \cap S$ and $B \cap S$ are disjoint closed subsets of $S$, so there exist disjoint open subsets $U_S$ and $V_S$ of $S$ containing $A \cap S$ and $B \cap S$, respectively. Choose open subsets $W_U$ and $W_V$ of $C_u(X)$ with $U_S = W_U \cap S$ and $V_S = W_V \cap S$, and set
$$U = \{z \in C_u(X) : h(z) < \delta\} \cup W_U, \qquad V = W_V \cap O.$$
Both $U$ and $V$ are open in $C_u(X)$. Every point of $A$ has either $h(z) < \delta$ or $z \in A \cap S \subseteq W_U$, so $A \subseteq U$. Every point of $B$ has $h(z) \ge \varepsilon > \delta$, so $z \in (B \cap S) \cap O \subseteq W_V \cap O = V$. Finally, any point $z \in U \cap V$ satisfies $h(z) > \delta$, so $z \in S$ and hence $z \in W_U \cap S = U_S$ as well as $z \in W_V \cap S = V_S$, contradicting $U_S \cap V_S = \emptyset$. Thus $U$ and $V$ are disjoint open neighbourhoods of $A$ and $B$. $\blacksquare$
