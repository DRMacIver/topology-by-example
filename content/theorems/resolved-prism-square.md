---
name: 'An uncountable discrete subspace in the square of a resolved prism'
kind: general
concerns:
  properties: [countable-spread, hereditarily-separable]
status: lean
lean: TopologyByExample.LuzinResolution.not_spread_square
---
## Statement

For every uncountable $E\subseteq[-1,1]$, the square of the
[resolved prism](resolved-prism.md) fails
[countable spread](../properties/countable-spread.md).

## Proof

In $F_x$ select two points $p_x,q_x$ with $z_x$ coordinates $0,1$.
The open set

$$
\{(p,q):z_x(p)\ne z_x(q)\}
$$

contains $(p_x,q_x)$ and no other selected pair. Indeed, $z_x$ is
constant on $F_y$ for $y\ne x$. Thus the selected pairs form an
uncountable discrete subspace. $\blacksquare$
