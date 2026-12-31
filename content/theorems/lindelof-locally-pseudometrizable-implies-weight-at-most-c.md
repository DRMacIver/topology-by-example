---
name: Lindelöf locally pseudometrizable spaces have weight at most $\mathfrak{c}$
kind: implication
hypotheses: [lindelof, locally-pseudometrizable]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.weightAtMostContinuum_of_lindelof_of_locallyPseudoMetrizable
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [locally pseudometrizable](../properties/locally-pseudometrizable.md) space has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

Passing to the Kolmogorov quotient $X_0$ preserves Lindelöfness, local pseudometrizability (making $X_0$ locally metrizable), and weight. By [Lindelöf locally metrizable spaces have cardinality at most $\mathfrak{c}$](lindelof-locally-metrizable-implies-cardinality-at-most-c.md), we have $|X_0| \le \mathfrak{c}$. If $X_0$ is empty, the empty collection is a basis of cardinality $0 \le \mathfrak{c}$. Otherwise, because $X_0$ is Lindelöf, it is covered by at most countably many open metrizable subspaces $U_n$. Taking open balls in each $U_n$ of radius $1/(k+1)$ ($k \in \mathbb{N}$) centred at points of $U_n$ gives a basis of $X_0$ of cardinality at most $\aleph_0 \cdot (\mathfrak{c} \cdot \aleph_0) = \mathfrak{c}$. Pulling this basis back along the quotient map $X \to X_0$ produces a basis of $X$ of cardinality at most $\mathfrak{c}$. $\blacksquare$
