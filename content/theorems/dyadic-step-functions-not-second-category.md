---
name: Dyadic step functions with values in a Hausdorff space with at least two points form a space of first category
kind: transfer
operator: dyadic-step-functions
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t2, ~result.second-category]
status: lean
lean: TopologyByExample.DyadicSteps.isMeagre_univ
lean_proof: "fun h ↦ by let := h; exact fun h ↦ h TopologyByExample.DyadicSteps.isMeagre_univ"
---
## Statement

If $X$ is a [Hausdorff](../properties/t2.md) space with at least two points, then the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is not [of second category](../properties/second-category.md).

## Proof

Let $A_n$ be the set of all $f\in S(X)$ that are constant on every dyadic interval of level $n$. The space $S(X)$ is the union of the sets $A_n$. We show that $A_n$ is closed and has empty interior.

Let $f\notin A_n$. There are points $s,t$ in one dyadic interval $J$ of level $n$ with $f(s)\ne f(t)$. Choose disjoint open sets $U\ni f(s)$ and $V\ni f(t)$ in $X$, and dyadic intervals $C\ni s$ and $C'\ni t$ inside $J$ on which $f$ is constant. The set $M(C,U,\frac12\lambda(C))\cap M(C',V,\frac12\lambda(C'))$ is open and contains $f$. Each of its members $g$ has a value in $U$ and a value in $V$ on $J$. So $g\notin A_n$, and $A_n$ is closed.

Let $D_n=[0,2^{-n})$. For $f\in S(X)$ and $y\in X$ let $f_n$ be the function with value $y$ on $D_n$ that agrees with $f$ outside $D_n$. Then $f_n\to f$, since for all open sets $U_x\ni x$ and every $r<1$ the function $f_n$ is in the [neighbourhood $N(f,U,r)$](dyadic-step-functions-neighbourhoods.md) as soon as $2^{-n}<1-r$. Let $f\in A_n$ and choose $y\ne f(0)$. For $m>n$ the function $f_m$ has the value $y$ at $0$ and the value $f(0)$ at some other point of $[0,2^{-n})$. So $f_m\notin A_n$, and $f$ is not in the interior of $A_n$. $\blacksquare$
