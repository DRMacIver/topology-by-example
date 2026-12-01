# Bounded right order representatives

Read the pinned source descriptions for S000159, S000151, S000167, S000160.
They respectively describe [0,1], [0,1] intersect Q, omega+1+omega*, and omega+1,
all with strict upper-ray topology. The existing WithTop Nat witness represents
only the last order exactly. Retain it and S000160. Move the other three IDs to
the corresponding staged rows here. All can retain generic book example 49.
Remove the real interval alias from the old row and point it to the new row.

New module Wip/RightOrderSourceRepresentatives.lean builds without warnings.
It proves the interval is not conversely well ordered using the midpoint of a
hypothetical largest member below 1, and the concatenation using its ascending
Nat segment. Countable linear orders embed in R by Mathlib's general theorem.
Continuum cardinality of the real interval and countability of the other two
representatives are formalised. All exact endpoint and embedding
witness terms were checked in a scratch Lean file.

Scratch content rows derive every current main property with no contradictions;
the real interval is uncountable and both other rows are countable. All four
cardinal predicates derive. The shared family conditions suffice for the old
44 properties; cardinal assertions are deliberately witness-only.

Integration: move module to Theorems/RightOrderSourceRepresentatives, import it,
update README, copy three records, reassign the three crossids. Full generated
checks and independent prose review remain. No shared files were edited.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
