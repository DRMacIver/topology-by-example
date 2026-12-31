---
name: A connected pseudocompact Ramsey group with α₂ but without α₁.₅ under 𝔭 = 𝔟
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, countable, admits-topological-group-structure, connected, pseudocompact]
status: lean
lean: TopologyByExample.Alpha.Torus.two_gap_extension
---
## Statement

Assume that the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$. The
[circle matrix family](../families/circle-matrix-groups/index.md)
admits a countably infinite input group $G$ with
[$\alpha_2$](../properties/alpha-2.md) and without
[$\alpha_{1.5}$](../properties/alpha-1-5.md). Its connected
pseudocompact Ramsey extension also has $\alpha_2$ and fails
$\alpha_{1.5}$.

## Proof

Use the [Boolean group from a sparse tower](alpha-sparse-tower-boolean-group.md).
It is countably infinite and Ramsey, and it has $\alpha_2$ but fails
$\alpha_{1.5}$. Its coordinates are indexed by a subset of Cantor
space, of cardinality at most $\mathfrak c$. Thus it supplies
a [homeomorphic input group](circle-matrix-boolean-inputs.md).
The [extension](circle-matrix-group-extension.md) retains Ramsey
selection and agrees with the input on every $\alpha$ property. $\blacksquare$
