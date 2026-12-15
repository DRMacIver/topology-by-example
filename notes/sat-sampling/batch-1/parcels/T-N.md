# Parcel T-N: theorems of `R2-N-tightness-networks`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `N` (`staging/theory/sat-N/`,
`lean/TopologyByExample/Wip/SatN*.lean`). Results file: `notes/sat-sampling/results/R2-N-tightness-networks.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [4] A space with no nontrivial convergent sequence whose compact subspaces are hereditarily Lindelof is anticompact
  - forbidden: not anticompact, not has-nontrivial-convergent-sequence, hereditarily-lindelof
- [5] Compact subspaces of a space with a sigma-locally finite network have countable networks, so Theorem N2 applies
  - forbidden: not anticompact, not has-nontrivial-convergent-sequence, sigma-locally-finite-network
- [6] Compact subsets of a locally countable space are countable, so Theorem N2 applies
  - forbidden: not anticompact, not has-nontrivial-convergent-sequence, locally-countable
- [8] A locally countable paracompact space has a sigma-locally finite network of singletons
  - forbidden: locally-countable, paracompact, not sigma-locally-finite-network
- [9] A locally countable strongly paracompact space has a sigma-locally finite network of singletons
  - forbidden: locally-countable, not sigma-locally-finite-network, strongly-paracompact
- [14] A locally countable space of countable spread has at most aleph_1 points
  - forbidden: not cardinality-at-most-c, countable-spread, locally-countable
- [16] No nontrivial convergent sequence plus a sigma-LF network gives anticompactness (Theorem N2), hence a sigma-LF k-network
  - forbidden: not has-nontrivial-convergent-sequence, not sigma-locally-finite-k-network, sigma-locally-finite-network

"A locally countable space of countable spread has at most ℵ1 points" is the long one: do it last.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
