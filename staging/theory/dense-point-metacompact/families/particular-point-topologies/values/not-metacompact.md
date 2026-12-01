---
property: metacompact
value: false
when: [infinite]
status: lean
lean: TopologyByExample.ClosedExtension.not_metacompact_of_infinite
---
If the space were metacompact, every open cover would have a point-finite open refinement. Every nonempty member of that refinement contains the particular point, so there would be only finitely many nonempty members. Choosing an original cover member above each of them would give a finite subcover. The space would therefore be compact, contradicting the [compactness criterion](../results/compact-iff-finite.md) for an infinite set of ordinary points. $\blacksquare$
