---
name: The partial transversal dichotomy and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.partial_quotient_iff
---
## Statement

A space satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
does.

## Proof

*From the space to the quotient.* Let $q:X\to X_0$ be the quotient
map. Every open set in $X$ is a union of fibres of $q$, hence is the
preimage of an open set in $X_0$. Choosing one representative per
class therefore embeds $X_0$ in $X$. Apply
[heredity](subspace-partial-transversal.md).

*From the quotient to the space.* The description of open sets
shows that $q$ induces the topology of $X$. At every $x\in X$
the dichotomy now [follows from the dichotomy at $q(x)$](transversal-partial-inducing.md).
$\blacksquare$
