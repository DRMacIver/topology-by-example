---
name: 'Fixed points on powers of approximate retracts of cubes'
kind: general
status: lean
lean: TopologyByExample.HomogeneousSigma.approximate_powers
concerns:
  properties: [compact, metrizable, fixed-point-property]
---
## Statement

Let $(K,d)$ be compact metric and let $e:K\to[0,1]^J$ be
continuous. Suppose for every $\varepsilon>0$ there is a continuous
$r:[0,1]^J\to K$ with
$$
d(r(e(p)),p)<\varepsilon\qquad(p\in K).
$$
Then every power $K^A$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

*A uniform obstruction.* If a continuous $f:K^A\to K^A$ has no
fixed point, the increasing open sets
$$
U_n=\{x:\text{some }i\in A\text{ satisfies }
d(x(i),f(x)(i))>1/(n+1)\}
$$
cover $K^A$. By compactness one of them, say $U_N$, covers the
whole space.

*An approximate fixed point.* Choose $r$ with error less than
$1/(N+1)$. Apply $e$ and $r$ in each coordinate to obtain maps
$E:K^A\to[0,1]^{A\times J}$ and $R$ in the reverse direction.
The continuous self-map $E f R$ of the cube has a fixed point $y$.
Indeed, for each finite set of coordinates fix all other entries
at zero and apply Brouwer's theorem on that finite cube to solve the
fixed-point equations on the selected coordinates. Each equation
defines a closed set, so compactness gives a simultaneous solution.

Put $x=R(y)$. Then $x=R E(f(x))$, so each
$d(x(i),f(x)(i))<1/(N+1)$. This contradicts $x\in U_N$. $\blacksquare$
