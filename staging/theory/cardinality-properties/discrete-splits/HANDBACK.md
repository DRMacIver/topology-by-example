# Discrete cardinality representatives

Pinned S000219 explicitly describes the discrete power set of the reals, of size
2^continuum. The staged discrete-power-set-reals uses exactly this set and proves
its cardinality, uncountability, and all three remaining chart cardinal values.

Book example 44, p. 70, was checked in the second-edition text cache: the subspace
of successors alpha+1 where alpha is a limit ordinal below omega1. The staged
discrete-ordinal-limit-successors uses this actual subset of OmegaOne with its
induced topology, not a replacement discrete witness. The Lean proof shows each
successor isolated; these successors are uncountable because limit ordinals are
cofinal and every countable subset of OmegaOne is bounded. Its cardinality is
exactly aleph1. All cardinal chart entries are proved, including CH/not-CH cases
for continuum cardinality and cardinality below continuum.

Move S000219 and book44 off discrete-reals, keeping its real witness with S000003
and generic book3. New power-set member also cites generic book3. Book44 member
cites only44. Existing discrete family handles all old44 properties, and scratch
content rows have all current main properties with no contradictions.

Wip/DiscreteSourceCardinalities.lean builds warning-free. Integration destination
Spaces/DiscreteSourceCardinalities.lean; add import/README; copy staged members
and correct mappings. Independent prose review and full generated verification
remain. No canonical/source files changed by this parcel.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
