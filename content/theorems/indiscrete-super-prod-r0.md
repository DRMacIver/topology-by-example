---
name: "Double-power-continuum indiscrete product preserves and reflects $R_0$"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: r0
status: lean
lean: TopologyByExample.IndiscreteProd.r0Space_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [$R_0$](../properties/r0.md)
if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{2^{\mathfrak{c}}}}) \cong \operatorname{KQ}(X)$, and a space is $R_0$ if and only if its Kolmogorov quotient is $T_1$. $\blacksquare$
