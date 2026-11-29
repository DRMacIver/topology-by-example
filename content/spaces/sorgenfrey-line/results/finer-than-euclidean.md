---
name: The topology is finer than the Euclidean topology
status: lean
lean: TopologyByExample.SorgenfreyLine.continuous_toReal
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 51", note: "the topology is an expansion of the interval topology"}
---
## Statement

The identity map from $\mathbb{S}$ to the Euclidean line $\mathbb{R}$ is
continuous. That is, every set that is open in the Euclidean topology is open in
$\mathbb{S}$.

## Proof

Every Euclidean open set is a union of open intervals $(a, b)$ with $a < b$, so it
suffices to show that each of these is open in $\mathbb{S}$. This holds because
$$(a, b) = \bigcup_n [a + 1/n, b),$$
the union over the integers $n \ge 1$ with $a + 1/n < b$: each point $x$ with
$a < x < b$ satisfies $a + 1/n \le x$ for large $n$. $\blacksquare$
