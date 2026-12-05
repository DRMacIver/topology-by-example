---
name: Second countable T₀ spaces have cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- second-countable
- t0
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
---
## Statement

Every [second countable](../properties/second-countable.md) [T₀](../properties/t0.md) space has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable basis $\mathcal{B}$ for $X$. Sending each point $x \in X$ to $\{U \in \mathcal{B} : x \in U\}$ is injective because $X$ is $T_0$, so $|X| \le |\mathcal{P}(\mathcal{B})| \le 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
