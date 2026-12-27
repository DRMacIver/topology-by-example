---
name: Acyclic spaces with arbitrary constant coefficients
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.AcyclicSpace.vanish_coefficients
---
## Statement

Let $X$ be [acyclic](../properties/acyclic.md) and let $R$ be a
commutative ring. Then $H_n(X;R)=0$ for all $n\geq 1$.

## Proof

Write $C_n$ for the integral singular chains of $X$. We construct
homomorphisms $P_n:C_n\to C_{n+1}$ with
$$
\partial P_n\partial=\partial
$$
on $C_{n+1}$. Choose a point $b$ and take $P_0$ of each vertex $x$ to be
a path from $b$ to $x$. Its boundary is $x-b$, so the identity holds on
the boundary of each one-simplex.

Given $P_{n-1}$, the chain $\sigma-P_{n-1}\partial\sigma$ is a cycle for
every $n$-simplex $\sigma$, where $n\geq 1$. By integral acyclicity it
bounds. Choose such a filling as $P_n\sigma$ and extend linearly.
Thus
$$
\partial P_n=1-P_{n-1}\partial,
$$
which gives the required identity on boundaries.

The simplices form a basis in each degree. Extending these same
operators to $R$ therefore preserves the displayed chain identities.
Every positive-dimensional $R$-cycle $z$ is the boundary of $P_nz$.
$\blacksquare$
