---
property: countable-fan-tightness
value: true
status: lean
lean: TopologyByExample.IdealPoint.System.Relabel.harmonic_finite
lean_proof: 'TopologyByExample.IdealPoint.System.Relabel.harmonic_finite h_harmonic'
when: [harmonic]
---
Only the point $p$ requires a choice. If a given set contains $p$, select it. Otherwise each given set has infinite harmonic weight. In each successive set take a finite subset of weight at least one avoiding all previous choices. Their union still has infinite weight. $\blacksquare$
