---
name: Indiscrete double
arity: 1
lean: TopologyByExample.IndiscreteDouble {arg1}
notation: '{arg1} \times I_2'
phrase: "the indiscrete double of {arg1}"
---
## Definition

The **indiscrete double** $X \times I_2$ of a topological space $X$ is the
product of $X$ with the two-point indiscrete space $I_2$.

## Notes

The projection onto the first factor induces a homeomorphism between the
[Kolmogorov quotient](kolmogorov-quotient.md) of $X \times I_2$ and the
Kolmogorov quotient of $X$. Therefore $X \times I_2$ preserves and reflects
every Kolmogorov-invariant property.

Whenever $X$ is nonempty, $X \times I_2$ is never [T₀](../properties/t0.md),
is always [limit point compact](../properties/limit-point-compact.md),
preserves and reflects [anticompactness](../properties/anticompact.md) and
cardinality classes, and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md) if
and only if $X$ is [countable](../properties/countable.md). Whenever $X$ has at
least two points, $X \times I_2$ is never
[biconnected](../properties/biconnected.md), and it is
[injectively path connected](../properties/injectively-path-connected.md) if $X$ is injectively path connected.
