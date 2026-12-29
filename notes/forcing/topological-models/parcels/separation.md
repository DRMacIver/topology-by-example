# Separation without a Souslin tree

The [branch argument](../../universe-principles/normality.md) gives
separation and unpredictability after a branch is added to a Souslin
tree. To use it when the final universe must have no Souslin tree, a
preparation must destroy the names of Souslin trees in the branch
extension while keeping the designated coherent tree.

First check if an existing iterand plus a different last step suffices.
Can the theorem about agreement of generic filters in
`Unpredictable/GoodModel` be used for a stationary set depending on a
separator, and for all coordinates at least the chosen height? Agreement
at the chosen height alone does not seem sufficient.

Failing that, examine the argument of §4 of the note, especially the
proof of preservation of the designated tree. Identify exactly which
parts of the tree poset proofs can be used directly or with a better
interface. A possible shortcut would be to use a name for a tree order
in the ground model with no branch in any extension by the designated
tree, as in `CoherentTree/Specialise`. Check carefully how to ensure
that the antichain is still uncountable along the chosen branch.

The target is a Lean construction of a joint model with SE, first in
one of the ordinary profiles with no Souslin tree or uncountable
Q-set, then using shared proofs across profiles. Start with a short
feasibility report. Avoid copying a second tree poset development.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
