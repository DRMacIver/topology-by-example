---
name: Extremally disconnected quasi-sober spaces with open components are Baire
kind: implication
hypotheses: [quasi-sober, extremally-disconnected, open-components]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_quasiSober_extremallyDisconnected
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [open components](../properties/open-components.md) is
[Baire](../properties/baire.md).

## Proof

Each component $C$ has a
[generic point](quasi-sober-extremally-disconnected-open-components-contractible-path-components.md)
$e_C$. Every open set meeting $C$ contains $e_C$, since
$C=\overline{\{e_C\}}$. Thus the set of chosen points is dense.

A dense open set meets each component because the components are open.
It therefore contains every $e_C$. Even an arbitrary intersection of
dense open sets contains this dense set, and in particular a countable
intersection is dense. $\blacksquare$
