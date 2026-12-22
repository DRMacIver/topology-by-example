---
name: "Countable indiscrete product preserves and reflects aspherical"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.IndiscreteProd.asphericalSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [aspherical](../properties/aspherical.md)
if and only if $X$ does.

## Proof

The projection $X \times I_{\aleph_0} \to X$ is a homotopy equivalence (every constant slice $x \mapsto (x, i_0)$ is a homotopy inverse via the indiscrete homotopy), so $X \times I_{\aleph_0}$ and $X$ have isomorphic homotopy groups. $\blacksquare$
