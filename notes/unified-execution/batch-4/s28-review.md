# S28 independent mathematical and exposition review

The coordinator read all sixteen proof modules and all twenty-seven reader
records independently of their author. Every defining carrier, source
identification, displayed implication and property proof was checked against its
Lean declaration. Rudin §IV, pp. 184–186, and Simon's relevant construction and
Theorems 2–3 were independently inspected, including their different coordinate
bounds. The source distinction is preserved in the source audit.

The new carrier uses exactly the original coordinate bounds and drops only the
finite uniform bound on coordinate cofinalities. The original inclusion is a
dense embedding. Real functions extend by the existing paired-cone theorem,
and the generic evaluation-closure identification supplies a homeomorphism
fixing each original point. Realcompactness has a separate real-ultrafilter
proof, using least accepted coordinate cuts with uncountable cofinality.

Paracompactness follows from an actual subordinate disjoint open partition for
every open cover. The generic ordinal-rank construction iterates countable
refinements through the countable ordinals; every point's countably many ranks
attain minima before a countable stage. The application proves the local
rank-lowering condition for the exact original coordinate bounds.

The new point consisting of all top coordinates establishes properness, and the
original space is proved non-realcompact. Exact cardinality is inherited by
explicit comparison with the original space. All 57 main properties are settled:
55 unconditional and two independent, with the same three checked consistent
cardinal branches. The dense-subspace CCC and extremal-disconnectedness lemmas
are generic. No new axiom record or duplicate cardinal-consistency package is
introduced.

The review found two dependency cleanups, now applied: generic ordinal endpoint
facts import only Mathlib, and the countable-initial-segment instance lives with
Rudin's ordinal index rather than its partition construction. Proof statements
and bodies are otherwise preserved. All sixteen promoted modules and both
changed existing modules built and linted in 68.348 seconds without warnings.
The combined fourth-batch verification remains a separate finishing gate.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
