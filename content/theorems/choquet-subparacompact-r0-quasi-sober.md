---
name: Quasi-sobriety from subparacompactness and the strong Choquet game
kind: implication
hypotheses: [strongly-choquet, subparacompact, r0]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.StronglyChoquetSpace.quasiSober_of_subparacompact
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md),
[subparacompact](../properties/subparacompact.md) [$R_0$](../properties/r0.md)
space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Each nonempty irreducible closed set $D$ has a
[least point](choquet-subparacompact-irreducible-least.md) $p$
to which all its points specialise. By $R_0$ the specialisations
reverse, giving $D\subseteq\overline{\{p\}}$. The other inclusion
holds because $D$ is closed. $\blacksquare$
