---
name: Dense open requirements preserve every colour
kind: general
concerns: {properties: [p-space, baire]}
status: lean
lean: TopologyByExample.ColourGraph.Plan.Independent.meets
---
## Statement

Under the hypotheses of the
[realization theorem](supported-prescriptions-retain-colours.md),
at every stage each nonempty open set meets each colour class
simultaneously with any countably many dense open sets.

## Proof

Choose a countable supported prescription defining a nonempty open
subset of the given open set. At each step choose a point satisfying
the current prescription in the next dense open set. Add a basic
neighbourhood of that point contained in this dense open set, and
support the enlarged prescription at the point as in the realization
theorem. The prescription obtained on taking the union is countable,
consistent and supported. Realize it in the desired colour. $\blacksquare$
