---
name: 'Sections over countable dense sets'
order: 9
status: lean
lean: TopologyByExample.VerticalBernstein.countable_section_not_baire
---
## Statement

For any countable dense subset $S$ of the complex plane,
the section $Y_S$ is not Baire.

## Proof

Every open neighbourhood in the plane of a point of $S$ contains
a nonempty open subset missing that point, and this subset meets $S$.
The complements of singletons in $S$ are therefore countably many
dense open sets with empty intersection. Apply the
[category criterion](category.md). $\blacksquare$
