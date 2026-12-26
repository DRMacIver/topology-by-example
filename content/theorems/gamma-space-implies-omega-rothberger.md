---
name: γ-spaces are ω-Rothberger
kind: implication
hypotheses: [gamma-space]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.omegaRothberger
---
## Statement

Every space with the [Gerlits–Nagy γ property](../properties/gamma-space.md)
is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Apply the [diagonal selection theorem](gamma-cover-diagonal-selection.md) to
the given sequence of $\omega$-covers. Each finite set lies in all but finitely
many members of the resulting $\gamma$-cover, hence in at least one. $\blacksquare$
