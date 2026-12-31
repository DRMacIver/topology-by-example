---
name: 'Countable products preserve $\alpha_2$ and $\alpha_3$'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.two_three_pi
---
## Statement

A countable product of [$\alpha_2$](../properties/alpha-2.md) spaces
has $\alpha_2$, and a countable product of
[$\alpha_3$](../properties/alpha-3.md) spaces has $\alpha_3$.

## Proof

Take a sequence of countably infinite sets $S_j$ converging to $x$
in the product. List the coordinates as $i_0,i_1,\ldots$, allowing
repetitions. The empty product is a singleton and needs no argument.

Starting with the whole product $B_0$, construct decreasing sets $B_n$.
At step $n$ take the infinite traces $S_j\cap B_n$. Keep every index $j$ for
$\alpha_2$, or infinitely many indices for $\alpha_3$.
The first-coordinate step of the corresponding binary product proof
for [$\alpha_2$](product-alpha-2.md) or
[$\alpha_3$](product-alpha-3.md), applied to coordinate $i_n$, gives a
subset $B_{n+1}$ of the union of these traces. For each neighbourhood
of $x_{i_n}$ only finitely many points of $B_{n+1}$ project outside
it. The traces on $B_{n+1}$ are still infinite for every $j$ in the first case
and for infinitely many $j$ in the second.

For $\alpha_2$ take $j_n=n$. For $\alpha_3$ choose any $j_n\ge n$
such that $S_{j_n}\cap B_{n+1}$ is infinite. Put
$$
A=\bigcup_n(S_{j_n}\cap B_{n+1}).
$$
This countably infinite set meets the required $S_j$ in infinite sets.
To check convergence at coordinate $i_m$, the terms of the union
with $n\ge m$ lie in $B_{m+1}$. Each earlier term lies in one of the
converging sets $S_j$. Together they therefore give only finitely many
exceptions to any neighbourhood condition at $i_m$. Taking finite
intersections proves convergence in the product. $\blacksquare$

## Notes

One may also combine countably many $\alpha_3$ factors with a
single $\alpha_4$ factor and retain $\alpha_4$. Group the first
factors together and apply the
[mixed product theorem](product-alpha-3-alpha-4.md).
