---
name: Noetherian quasi-sober spaces are separable
kind: implication
hypotheses: [noetherian, quasi-sober]
conclusion: separable
status: lean
lean: TopologyByExample.noetherian_quasiSober_separable
---
## Statement

Every [Noetherian](../properties/noetherian.md) [quasi-sober](../properties/quasi-sober.md) space is [separable](../properties/separable.md).

## Proof

A Noetherian space has finitely many irreducible components, and each is closed and irreducible. In a quasi-sober space each has a generic point. The finitely many generic points form a finite set whose closure contains every irreducible component, hence is the whole space. So the space has a finite dense subset. $\blacksquare$
