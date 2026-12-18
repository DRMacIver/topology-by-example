---
name: The odd-coordinate perturbations form a discrete set
order: 3
status: lean
lean: TopologyByExample.PolynomialShears.discrete
---
## Statement

The [sequence](convergence.md) $x_n=n e_0+e_{2n+1}$ has discrete range.

## Proof

For each $n$ let $U_n$ consist of sequences having a nonzero entry
at index $2n+1$ or at some positive even index. The first condition
for openness holds by scaling a nonzero coordinate of the indicated
kind to value $1$. For the second condition, use any sufficiently
high even coordinate. Thus $U_n$ is open, and it meets the range
only in $x_n$. $\blacksquare$
