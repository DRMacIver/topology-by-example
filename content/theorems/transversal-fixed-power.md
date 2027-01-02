---
name: 'Allowing overlapping rows on every power with at least two factors'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.full_power_iff_unrestricted
---
## Statement

For every $I$ with at least two elements and any space $X$,
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
on $X^I$ is equivalent to the
[unrestricted full dichotomy](transversal-overlap.md) on $X^I$.

## Proof

Suppose the ordinary full dichotomy holds on $X^I$. It then holds
on the square, since $X^2$ embeds using two specified coordinates
and filling the rest by copies of the first. By the
[square criterion](transversal-full-square.md) the unrestricted
form holds on $X$. The
[equivalence on a fixed product](transversal-fixed-product.md)
now gives it on $X^I$. The converse holds by restriction to disjoint
rows. $\blacksquare$
