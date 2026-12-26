# Proofs with missing prerequisites

The starting point is the library at `bc1c08a36`. An old note that calls
a proof expensive is evidence to investigate, not evidence that it is still
absent. Compare the statement with the current declaration, its assumptions
and the solution ledger. Work on forcing and Banach space theory is separate.

## First two clients

* [The Markov and Zariski topologies](../open-problems-survey/zariski-markov-shelah-group.md).
  The ledger already contains 0052, 2012 and 3268. The central extension
  in 0052 has size continuum, so it gives the requested size in 2395 only
  under CH. The [cardinality problem](parcels/markov.md) is to remove this
  restriction. The existence of the smaller example is expected.
* [Pestov's question 14](../open-problems-survey/urysohn-sphere-isometry-questions.md).
  The construction for 3576 is now in the library. Question 14 concerns
  an arbitrary Urysohn sphere. Two independent inputs are expected,
  [automatic continuity](parcels/continuity.md) and
  [extreme amenability](parcels/ramsey.md). The coordinator owns the
  passage from separate continuity to uniform control of an action, the
  comparison of presentations of the group and the final application.
  Question 10 in the same note is a research question.

The individual proof notes distinguish an informal route from a checked theorem.
All three parcels use focused Lake checks in `Wip`, with the canonical modules,
catalogue, credit and full checks handled together at integration.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
