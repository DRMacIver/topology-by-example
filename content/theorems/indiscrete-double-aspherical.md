---
name: "Indiscrete double preserves and reflects aspherical"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.IndiscreteProd.asphericalSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [aspherical](../properties/aspherical.md)
if and only if $X$ does.

## Proof

The projection $X \times I_2 \to X$ is a homotopy equivalence (every constant slice $x \mapsto (x, i_0)$ is a homotopy inverse via the indiscrete homotopy), so $X \times I_2$ and $X$ have isomorphic homotopy groups. $\blacksquare$
