---
name: The space of dyadic step functions is countable iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.DyadicSteps.countable_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [countable](../properties/countable.md) if and only if $X$ is.

## Proof

The space $S(X)$ contains the constant functions, so $|X|\le|S(X)|$. A dyadic step function is given by a level $n$ and a family of $2^n$ points of $X$. So $|S(X)|\le\sum_n|X|^{2^n}\le\max(|X|,\aleph_0)$. So $|S(X)|\le\aleph_0$ if and only if $|X|\le\aleph_0$. $\blacksquare$
