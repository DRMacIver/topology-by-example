# S32 source correspondence and remaining conditional theorem

The constructed space is the exact kind of example on p. 2 of Nyikos’s author
manuscript, following Problem 2: delete a weak P-point of N* which is not a
P-point. The required existence theorem is proved in ZFC, not assumed or replaced
by a CH-only P-point existence theorem. The core uses the independent-linked/OK
mechanism checked in Brian–Verner §4 and Handbook chapter 11 §§4.1, 4.3, with a
proved row lift retaining a non-P filter invariant. This row filter avoids the
need for the Handbook’s auxiliary ccc compactification route. No claim is made
that this presentation is new.

The main profile has 56 Lean-proved values and one explicitly researched cell:
normality. Hart–van Mill, *Problems on βN*, Topology and its Applications 364
(2025), article 109092, Question 13, p. 5, asks the general deletion-normality
question. That general question does not establish open or independent status for
this particular linked-family choice. The reader-facing problem states this
limitation explicitly.

The same checked source reports that CH makes every point deletion from N* and
from βN nonnormal. This conditional theorem has not yet been proved in the
library and is therefore not asserted in the reader-facing exposition. It is an
explicit continuing B2/T27 obligation:

- Assuming `Cardinal.continuum = Cardinal.aleph 1`, prove
  `∀ p : StoneCechRemainder, ¬NormalSpace (SpecialPoints.Punctured p)`.
- Preserve the distinction from `βN \ {p}`; the updated survey explicitly warns
  that equivalence of the two normality questions is not established in general.
- Check the source proof and exact hypotheses before reusing the existing
  butterfly construction. A butterfly point alone is not the requested
  nonnormality theorem.
- After proving the conditional theorem, add the conditional value and link it
  from the normality problem; retain the unconditional researched question until
  separately decided.

This note was written by Codex (OpenAI’s AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
