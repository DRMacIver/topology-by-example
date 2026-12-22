---
name: Dyadic step functions with values in a space with at least two points have nontrivial convergent sequences
kind: transfer
operator: dyadic-step-functions
conditions: [arg1.nontrivial]
clauses:
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace
---
## Statement

If $X$ has at least two points, then the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Let $D_n=[0,2^{-n})$. For $f\in S(X)$ and $y\in X$ let $f_n$ be the function with value $y$ on $D_n$ that agrees with $f$ outside $D_n$. Then $f_n\to f$, since for all open sets $U_x\ni x$ and every $r<1$ the function $f_n$ is in the [neighbourhood $N(f,U,r)$](dyadic-step-functions-neighbourhoods.md) as soon as $2^{-n}<1-r$. Let $x\ne y$ in $X$ and let $f$ be constant with value $x$. Then $f_n\ne f$ for all $n$. $\blacksquare$
