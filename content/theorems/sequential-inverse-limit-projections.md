---
name: Surjective projections of an inverse limit
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.surjective_projection
concerns:
  properties: []
references:
  - {source: nadler-continuum-theory, locator: "Exercise 2.14, p. 25"}
---
## Statement

Let $(X_n)_{n\ge0}$ be a sequence of topological spaces with continuous
bonding maps $f_n:X_{n+1}\to X_n$. Their *inverse limit* is the subspace
$$L=\{x\in\prod_{n\ge0}X_n:f_n(x_{n+1})=x_n\text{ for every }n\}$$
of the product. Write $\pi_n(x)=x_n$ for its coordinate projections.

If all $X_n$ are nonempty and each bonding map is surjective, every
projection $\pi_m:L\to X_m$ is surjective. Compactness is unnecessary.

## Proof

Given $y\in X_m$, put $x_m=y$. Choose a right inverse of each bonding
map and use them recursively to fill the coordinates above $m$. Fill the
coordinates below $m$ by applying the bonding maps backward. The resulting
point satisfies every compatibility equation and projects to $y$.
$\blacksquare$
