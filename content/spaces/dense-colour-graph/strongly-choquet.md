---
value: true
status: lean
lean: TopologyByExample.ColourGraph.strongly_choquet
---
The responder uses a tactic depending only on the current marked
neighbourhood. Inside it take the trace of a rectangle about the
marked point. Refine the horizontal side to a supported countable
prescription containing the projection of the point, as in the
[realization theorem](../../theorems/supported-prescriptions-retain-colours.md).
Shrink the vertical side to a closed interval neighbourhood of
the colour. Return the trace of this smaller rectangle.

In a legal play the horizontal prescriptions are pairwise compatible.
For any two, the point marked after both replies realizes both
prescriptions. Their countable union is therefore consistent and
still supported. The vertical closed sets decrease since every
colour on a reply's vertical side occurs in that reply, by
[density of all colours](results/dense-colours.md). By compactness
choose a common colour. The realization theorem gives a horizontal
point of that colour satisfying every prescription. Its graph point
belongs to every marked neighbourhood. $\blacksquare$
