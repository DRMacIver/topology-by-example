---
name: Fixed points on rationally acyclic compact coherent Artinian T₀ spaces
kind: implication
hypotheses: [artinian, t0, compact, coherent, rationally-acyclic]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixedPointProperty
---
## Statement

A [rationally acyclic](../properties/rationally-acyclic.md)
[compact](../properties/compact.md) [coherent](../properties/coherent.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md) space
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

For a continuous map $f:X\to X$, choose a
[finite retract](artinian-compact-coherent-t0-finite-retraction.md)
$r:X\to S$ with $r(y)\in\overline{\{y\}}$ for all $y$. Since $r$ is a homotopy equivalence, $S$ is
rationally acyclic. The [finite T₀ fixed-point theorem](finite-t0-rationally-acyclic-fixed-point.md)
applied to $r\circ f|_S$ gives a point $x=r(f(x))$, so
$x\in\overline{\{f(x)\}}$.

Among all points $x$ satisfying this last condition choose one with
smallest open neighbourhood $K_x$ minimal under inclusion. Continuity
shows that $f(x)$ also satisfies the condition, and $K_{f(x)}\subseteq K_x$.
Minimality gives equality, so T₀ gives $f(x)=x$.
$\blacksquare$
