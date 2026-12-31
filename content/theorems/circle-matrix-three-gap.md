---
name: A connected pseudocompact Ramsey group without α₂ under 𝔭 = 𝔠
kind: general
concerns:
  properties: [alpha-2, alpha-3, countable, admits-topological-group-structure, connected, pseudocompact]
status: lean
axioms: [pseudo-intersection-number-continuum]
lean: TopologyByExample.Alpha.Torus.three_gap_extension
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
The [circle matrix family](../families/circle-matrix-groups/index.md)
admits a countably infinite input group $G$ failing
[$\alpha_2$](../properties/alpha-2.md). Its connected pseudocompact
Ramsey group therefore has $\alpha_3$ and fails $\alpha_2$.

## Proof

Use the [countable Fréchet Boolean group](../spaces/ramsey-boolean-group/index.md)
which is [Ramsey](../spaces/ramsey-boolean-group/results/ramsey.md)
and [fails $\alpha_2$](../spaces/ramsey-boolean-group/alpha-2.md).
Evaluation at its defining characters embeds it as a subgroup of a
binary cube. There are at most $\mathfrak c$ characters, since each
is a binary function on a countable set.

This gives a [homeomorphic input group](circle-matrix-boolean-inputs.md).
The [extension](circle-matrix-group-extension.md) remains Ramsey,
which [implies $\alpha_3$](ramsey-implies-alpha-3.md), and the failure
of $\alpha_2$ persists. $\blacksquare$
