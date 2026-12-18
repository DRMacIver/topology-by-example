---
name: In R₀ spaces every isolated point is closed
kind: implication
hypotheses: [r0, has-isolated-point]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.DispersionTargets.closed_of_isolated
---
## Statement

Every [R₀](../properties/r0.md) space with an
[isolated point](../properties/has-isolated-point.md) has a
[closed point](../properties/has-closed-point.md).

## Proof

If $x$ is isolated then $\{x\}$ is open. Every point in
$\overline{\{x\}}$ has the same open neighbourhoods as $x$ by
the R₀ axiom, so belongs to $\{x\}$. $\blacksquare$
