---
name: 'A criterion for exactly ten joint profiles'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.ten_iff
---
## Statement

Exactly ten [joint profiles](transversal-spectrum.md) occur if
and only if both of the following assertions hold.

* Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space has
  [$\alpha_1$](../properties/alpha-1.md).
* Some [$\alpha_2$](../properties/alpha-2.md) space fails $\alpha_1$.

## Proof

Use the [formula](transversal-spectrum.md) $9+e_1+e_2$ with
$e_1\le e_2$. It equals ten precisely when $e_1=0$ and $e_2=1$.
These are the assertions in order. In particular the criterion
does not by itself show the consistency of the two assertions together. $\blacksquare$

The [Cohen trace hypothesis gives both assertions](transversal-ten-profiles.md).
It is one of [three hypotheses realising the three counts](transversal-spectrum-models.md).
