---
name: A weight bound for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.cardinality-at-most-c, ~arg2.weight-at-most-c, result.weight-at-most-c]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.weightAtMostContinuum
---
## Statement

If $X$ has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md)
and $Y$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md),
then $C_p(X,Y)$ has weight at most $\mathfrak{c}$.

## Proof

Choose a base $\mathcal B$ for $Y$ of size at most $\mathfrak c$.
For each finite $F\subseteq X\times\mathcal B$ take the set
$$
\{f\in C_p(X,Y):f(x)\in V\text{ for all }(x,V)\in F\}.
$$
These sets form a base for the [pointwise topology](../operators/pointwise-function-space.md).
Indeed, at each of the finitely many coordinates of a basic neighbourhood
of $f$ one can shrink the prescribed open set to a member of $\mathcal B$
containing the value of $f$. There are at most $\mathfrak c$ finite
subsets of $X\times\mathcal B$. $\blacksquare$
