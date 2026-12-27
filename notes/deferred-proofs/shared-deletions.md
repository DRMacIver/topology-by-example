# A common deletion with partially shared labels

Consider a countable family of Polish biconnected spaces. For
each choose one of the two [candidate requirements](candidate-deletions.md).
A label may name a single point of any given space or be absent
from it. Present labels name pairwise distinct points. Suppose
every small set of labels in a countable positive target can be
deleted with the chosen consequences in all the spaces. Then one
positive set of labels inside the target can be deleted with the chosen
consequence in every space at once. Positivity refers to the set of
labels. In a particular space the labels present in it may form a small
set, or there may be none.

## Applying the one-space theorem

In a particular space a positive subset of the target may contain
a positive set of absent labels. Deleting those has the same
effect as deleting nothing. Otherwise the present labels in the
subset are positive. Give a set of points the ideal membership
of its set of labels. Pullback to the domain followed by transfer
along the labelling preserves finite tests and the P-ideal bound.
Apply the appropriate one-space theorem on the named points and
read back the labels of its positive deletion.

## Passing to one set

Enumerate the requirements, thinning to a positive subset at
each step by the preceding argument. Take a countable positive
pseudointersection inside the first term by the
[finite witness argument](positive-deletions.md).
For each space this adds only finitely many deletions, so an
existing witness can be punctured to fit the new complement.
When the whole complement must be a candidate, this punctured
set is dense since its complement is countable in a nontrivial
connected Polish space. Restoring points therefore preserves
connectedness. Countability gives the Gδ condition, and the
restored space contains the punctured candidate.

The common finite-weight ideal allows weights on the labels
themselves, including absent labels. The single deletion then
has infinite total weight.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
