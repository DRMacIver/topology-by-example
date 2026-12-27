---
name: 'Paracompactness and compactness'
order: 17
status: lean
lean: TopologyByExample.EscapingTraces.Data.paracompact_iff
---
## Statement

The extension $Y$ is [paracompact](../../../properties/paracompact.md)
if and only if $X$ is compact.

## Proof

*Sufficiency.* The extension is [compact](compact.md),
hence [paracompact](../../../theorems/compact-implies-paracompact.md).

*Necessity.* A locally finite open refinement of any open cover
of $Y$ has [only finitely many nonempty members](finite.md).
Choosing one original member for each gives a finite subcover.
Now use [compactness of the closed copy](compact.md). $\blacksquare$
