---
name: Dyadic step functions with values in a separable space form a separable space
kind: transfer
operator: dyadic-step-functions
rule: all-implies
property: separable
status: lean
lean: TopologyByExample.DyadicSteps.separableSpace
---
## Statement

If $X$ is [separable](../properties/separable.md), then so is the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$.

## Proof

Let $D$ be a countable dense subset of $X$. The set of dyadic step functions with values in $D$ is countable. By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md), a neighbourhood of $f\in S(X)$ contains some $N(f,U,r)$ with $r<1$ and $x\in U_x$ for all $x$. For each value $x$ of $f$ choose $d_x\in D\cap U_x$. The function $t\mapsto d_{f(t)}$ is a dyadic step function with values in $D$, and it belongs to $N(f,U,r)$. $\blacksquare$
