---
name: 'Nodec spaces with open orbits are R₀'
kind: implication
hypotheses: [open-orbits, nodec]
conclusion: r0
status: lean
lean: TopologyByExample.NodecDensity.symmetric
---
## Statement

A [nodec](../properties/nodec.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

Suppose $y\in\overline{\{x\}}$ with $x\ne y$. The orbit of $y$
is open, so it contains $x$. Thus some homeomorphism maps $y$ to
$x$. Since $\{x\}$ is not closed, neither is $\{y\}$. The nodec
property gives a nonempty interior to $\overline{\{y\}}$. This
interior contains $y$, because every open set meeting the closure
of a singleton contains that point. It therefore contains $x$ as
well. Thus $x\in\overline{\{y\}}$. $\blacksquare$
