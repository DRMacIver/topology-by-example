---
name: 'The first power failing $\alpha_4$ is at most the bounding number'
kind: general
concerns:
  properties: [alpha-4, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Arity.first_failure
---
## Statement

Let $X$ be a nonempty space with [$\alpha_4$](../properties/alpha-4.md)
which is [not indiscrete](../properties/indiscrete.md).
There is a cardinal $\kappa$ with $1<\kappa\le\mathfrak b$, where
$\mathfrak b$ is the [bounding number](../axioms/bounding-number-aleph-one.md),
such that for every set $J$,
$$
 X^J\text{ has }\alpha_4\quad\Longleftrightarrow\quad |J|<\kappa.
$$

## Proof

By the [product bound](alpha-1-product-bound.md), $X^{\mathfrak b}$
fails $\alpha_4$. Take the least cardinal $\kappa\le\mathfrak b$
at which the power fails $\alpha_4$. The zeroth power is a singleton
and the first power is homeomorphic to $X$, so $\kappa>1$.

*Smaller powers.* If $|J|<\kappa$, reindexing coordinates gives
$X^J\cong X^{|J|}$, which has $\alpha_4$ by minimality.

*Larger powers.* If $|J|\ge\kappa$, choose $\kappa$ coordinates
and fix a point of $X$ on all the others. This embeds $X^\kappa$
in $X^J$, so [$\alpha_4$ being hereditary](alpha-properties-hereditary.md)
rules out $\alpha_4$ in $X^J$. $\blacksquare$
