---
name: Finite powers of γ-spaces are Hurewicz
kind: implication
hypotheses: [gamma-space]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.omegaHurewicz
---
## Statement

A space with the [Gerlits–Nagy γ property](../properties/gamma-space.md)
is [Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

Each [finite power](gamma-finite-powers.md) has the γ property. Given a sequence
of open covers of that power with no finite subcover, replace each cover by all
finite unions of its members. These form an $\omega$-cover because finitely many
points require only finitely many covering sets and every such union is proper.
Use [diagonal γ-selection](gamma-cover-diagonal-selection.md) to choose one union
per round. The corresponding finite subfamilies witness the Hurewicz property. $\blacksquare$
