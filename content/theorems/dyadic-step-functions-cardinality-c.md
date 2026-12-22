---
name: The space of dyadic step functions has cardinality $\mathfrak c$ iff the space has
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.DyadicSteps.mk_eq_continuum_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ has [cardinality $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ has.

## Proof

The space $S(X)$ contains the constant functions, so $|X|\le|S(X)|$. A dyadic step function is given by a level $n$ and a family of $2^n$ points of $X$. So $|S(X)|\le\sum_n|X|^{2^n}\le\max(|X|,\aleph_0)$. If $|X|=\mathfrak c$, then $|S(X)|=\mathfrak c$. If $|S(X)|=\mathfrak c$, then $|X|\le\mathfrak c$, and $|X|<\mathfrak c$ is impossible, since $\max(|X|,\aleph_0)<\mathfrak c$ in that case. $\blacksquare$
