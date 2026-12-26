---
property: nowhere-locally-compact
value: true
when: [nowhere-locally-compact]
status: lean
lean: TopologyByExample.PinchedCylinder.nowhereLocallyCompactSpace
lean_proof: "TopologyByExample.PinchedCylinder.nowhereLocallyCompactSpace d"
---
If a compact set contained a nonempty open set, their inverse images in $X\times\mathbb R$ would give a compact set containing a nonempty open set there. Indeed, $q$ is [closed](../results/closed-projection.md) with [finite fibres](../results/finite-fibres.md), hence proper. Projecting onto $X$ preserves both compactness and openness, contradicting the hypothesis. $\blacksquare$
