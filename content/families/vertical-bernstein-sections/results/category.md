---
name: 'The Baire property'
order: 8
status: lean
lean: TopologyByExample.VerticalBernstein.section_baire
---
## Statement

The section $Y_S$ is Baire if and only if $S$ is Baire.

## Proof

*From the base to the section.* Let $U$ be a nonempty open set and
$O_n$ dense open sets in the section. The [image](projection.md) of
$U$ is nonempty and open, so it meets the intersection of the
[residual sets](generic.md) for the $O_n$. In the corresponding
[Baire fibre](fibres.md), the trace of $U$ meets the intersection
of the traces of all the $O_n$.

*From the section to the base.* Dense open sets in $S$ pull back to
dense open sets because projection is open and continuous. The dense
intersection of any sequence of these preimages maps onto the
intersection in $S$, which is therefore dense. $\blacksquare$
