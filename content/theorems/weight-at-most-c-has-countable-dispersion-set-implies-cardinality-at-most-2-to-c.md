---
name: Spaces of weight at most 𝔠 with a countable dispersion set have cardinality at most 2^𝔠
kind: implication
hypotheses: [weight-at-most-c, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_of_weightAtMostContinuum_of_hasCountableDispersionSet
---
## Statement

Every space of [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $q : X \to X_0$ be the Kolmogorov quotient of $X$, and let $D \subseteq X$
be a countable dispersion set. Each fibre $F = q^{-1}(\{y\})$ is an indiscrete
subspace of $X$, so every subset of $F$ is connected; in particular $F \setminus D$
is a connected subset of $X \setminus D$ and therefore has at most one point.
Hence every fibre $F$ is countable. Because $q$ is an open surjection, the
images of a base of $X$ of size at most $\mathfrak{c}$ form a base of $X_0$ of
size at most $\mathfrak{c}$. As $X_0$ is $T_0$ of weight at most $\mathfrak{c}$,
we have $|X_0| \le 2^{\mathfrak{c}}$, and therefore
$|X| \le |X_0| \cdot \aleph_0 \le 2^{\mathfrak{c}}$. $\blacksquare$
