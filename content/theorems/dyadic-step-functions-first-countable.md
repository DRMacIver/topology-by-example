---
name: The space of dyadic step functions is first countable iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.DyadicSteps.firstCountableTopology_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [first countable](../properties/first-countable.md) if and only if $X$ is.

## Proof

*If $S(X)$ is first countable.* The property passes to subspaces, by the theorem that [subspaces of first countable spaces are first countable](subspace-first-countable.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is first countable.* Let $f\in S(X)$. For each $x\in X$ choose a decreasing neighbourhood base $V_x^1\supseteq V_x^2\supseteq\cdots$ of open sets at $x$. We show that the sets $N(f,V^k,1-\frac1k)$ with $k\ge1$ form a neighbourhood base at $f$. By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md), every neighbourhood of $f$ contains some $N(f,U,r)$ with $r<1$ and $x\in U_x$ for all $x$. The function $f$ has finitely many values. So there is $k$ with $1-\frac1k>r$ and $V_x^k\subseteq U_x$ for all values $x$ of $f$. Then $N(f,V^k,1-\frac1k)\subseteq N(f,U,r)$. $\blacksquare$
