---
name: Open sets in a partition topology are the saturated sets
kind: general
status: lean
lean: TopologyByExample.PartitionTopology.isOpen_quotient_iff
references:
  - {source: steen-seebach-2e, locator: 'Example 5, pp. 43–44'}
---
## Statement

Let $\sim$ be an equivalence relation on a set $X$, and give $X$ the topology induced by the quotient map $q : X \to X/{\sim}$ to the discrete space $X/{\sim}$. A subset $U \subseteq X$ is open if and only if
$$x \in U \text{ and } x \sim y \quad \Longrightarrow \quad y \in U,$$
that is, precisely when $U$ is a union of equivalence classes.

## Proof

If $U = q^{-1}(S)$ for some $S \subseteq X/{\sim}$, then $x \in U$ and $x \sim y$ imply $q(y) = q(x) \in S$, hence $y \in U$. Conversely, if $U$ satisfies the condition, then $U = q^{-1}(q(U))$, and $q(U)$ is open in the discrete space $X/{\sim}$, so $U$ is open in the induced topology. $\blacksquare$
