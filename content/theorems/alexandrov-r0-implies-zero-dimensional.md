---
name: Alexandrov R₀ spaces are zero-dimensional
kind: implication
hypotheses: [alexandrov, r0]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensional_of_alexandrov_r0
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [R₀](../properties/r0.md)
space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

The intersection of all open neighbourhoods of $x$ is open. It
consists of the points $y$ with $x\in\overline{\{y\}}$. By symmetry
of specialisation it equals $\overline{\{x\}}$, so it is clopen.
These least neighbourhoods form a base. $\blacksquare$
