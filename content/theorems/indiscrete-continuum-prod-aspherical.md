---
name: "Continuum indiscrete product preserves and reflects aspherical"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.IndiscreteProd.asphericalSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [aspherical](../properties/aspherical.md)
if and only if $X$ does.

## Proof

The projection $X \times I_{\mathfrak{c}} \to X$ is a homotopy equivalence (every constant slice $x \mapsto (x, i_0)$ is a homotopy inverse via the indiscrete homotopy), so $X \times I_{\mathfrak{c}}$ and $X$ have isomorphic homotopy groups. $\blacksquare$
