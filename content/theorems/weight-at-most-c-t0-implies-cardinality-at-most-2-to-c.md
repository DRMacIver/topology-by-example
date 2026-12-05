---
name: T₀ spaces of weight at most $\mathfrak{c}$ have cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- t0
- weight-at-most-c
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
---
## Statement

Every [T₀](../properties/t0.md) space of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md) has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis $\mathcal{B}$ of cardinality at most $\mathfrak{c}$. Since $X$ is $T_0$, the map $x \mapsto \{U \in \mathcal{B} : x \in U\}$ injects $X$ into $\mathcal{P}(\mathcal{B})$, giving $|X| \le 2^{|\mathcal{B}|} \le 2^{\mathfrak{c}}$. $\blacksquare$
