---
name: 'Completely normal $\sigma$-discrete $R_0$ spaces of pointwise countable type have $\alpha_1$ under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, pointwise-countable-type]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_type
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_type X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2)"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b\ne\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [bounds](bounding-number-bounds.md)
$\aleph_1\le\mathfrak b\le\mathfrak c$ force
$\mathfrak b=\mathfrak c=\aleph_2$. From this point on the
[argument under $\mathfrak t=\mathfrak c$](tower-number-continuum-r0-sigma-discrete-pointwise-countable-type-alpha-1.md)
uses only $\mathfrak b=\mathfrak c$. It applies to the compact
subspaces of the Kolmogorov quotient and yields $\alpha_1$ here
as well. $\blacksquare$
