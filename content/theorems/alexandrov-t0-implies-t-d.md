---
name: 'Alexandrov T₀ spaces are $T_D$'
kind: implication
hypotheses: [t0, alexandrov]
conclusion: t-d
status: lean
lean: TopologyByExample.tdSpace_of_alexandrovDiscrete
---
## Statement

Every [T₀](../properties/t0.md) [Alexandrov](../properties/alexandrov.md) space is [$T_D$](../properties/t-d.md).

## Proof

Let $X$ be T₀ and Alexandrov, and let $x \in X$. Because $X$ is Alexandrov, the principal upper set $\uparrow x$ is open. Because $X$ is T₀, antisymmetry of the specialisation order gives $\{x\} = (\uparrow x) \cap \overline{\{x\}}$, showing that $\{x\}$ is locally closed. $\blacksquare$
