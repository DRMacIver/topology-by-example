---
name: "Weak σ-discreteness in nodec spaces"
kind: implication
hypotheses: [sigma-discrete, t-d, nodec]
conclusion: weakly-sigma-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.weaklySigmaDiscrete_of_nodec
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md)
space is [weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Let $I$ be the open set of isolated points. Its frontier is
nowhere dense and hence closed and discrete, since in a nodec
space every subset of a nowhere dense set is closed.
Take the frontier as the first layer and $I$ as the second.
Their union is $\overline I$. From each member of a countable
discrete cover delete $I$. What remains is
[nowhere dense](t-d-discrete-nonisolated-nowhere-dense.md),
hence closed. Append these remaining layers. $\blacksquare$
