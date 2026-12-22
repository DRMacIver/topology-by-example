---
name: "Double-power-continuum indiscrete product preserves and reflects $\alpha_3$"
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.IndiscreteProd.alpha_three_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ has the property [$\alpha_3$](../properties/alpha-3.md)
if and only if $X$ does.

## Proof

Forward reflection holds because $X$ embeds as a slice $X \times \{i_0\}$. Conversely, given countably many countably infinite sets $S_n$ converging to $(x, i_0)$ in $X \times I_{2^{2^{\mathfrak{c}}}}$, either infinitely many projections $\pi_1(S_n)$ are finite — in which case each has an infinite fibre over a point that must eventually lie in every neighbourhood of $x$, and their union converges to $(x, i_0)$ — or almost all $\pi_1(S_n)$ are infinite and converge to $x$ in $X$, in which case applying $\alpha_3$ in $X$ and lifting one point per coordinate with index $\ge k$ yields a convergent set in $X \times I_{2^{2^{\mathfrak{c}}}}$ meeting infinitely many $S_n$ infinitely often. $\blacksquare$
