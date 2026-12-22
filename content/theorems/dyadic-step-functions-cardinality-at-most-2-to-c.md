---
name: The space of dyadic step functions has cardinality at most $2^{\mathfrak c}$ iff the space has
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.DyadicSteps.mk_le_two_power_continuum_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $S(X)$ contains the constant functions, so $|X|\le|S(X)|$. A dyadic step function is given by a level $n$ and a family of $2^n$ points of $X$. So $|S(X)|\le\sum_n|X|^{2^n}\le\max(|X|,\aleph_0)$. Since $\aleph_0\le2^{\mathfrak c}$, we have $|S(X)|\le2^{\mathfrak c}$ if and only if $|X|\le2^{\mathfrak c}$. $\blacksquare$
