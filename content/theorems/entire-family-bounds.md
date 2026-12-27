---
name: 'Boundedness loci with a continuous majorant'
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.filledHull_eq_of_continuous_majorant
---
## Statement

Let $F_i:\mathbb C\to\mathbb C$ be any family of entire functions,
and put $S=\{z:\{F_i(z):i\in I\}\text{ is bounded}\}$. Suppose a
continuous $B:\mathbb C\to\mathbb R$ satisfies $|F_i(z)|\le B(z)$
on $S$ for every $i$. Then $S$ contains every bounded component of
its complement, so the complement has no bounded components.

## Proof

The inequalities also suffice for membership of $S$, so $S$ is closed.
A bounded component $U$ of the complement would be open with compact
frontier contained in $S$. The function $B$ is bounded above there,
so all the functions $F_i$ have a common modulus bound on the frontier.
By the maximum principle this bound holds throughout $U$, placing
$U$ in $S$. $\blacksquare$
