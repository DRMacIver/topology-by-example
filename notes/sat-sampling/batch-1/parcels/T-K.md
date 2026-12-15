# Parcel T-K: theorems of `R2-K-locally-metrizable`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `K` (`staging/theory/sat-K/`,
`lean/TopologyByExample/Wip/SatK*.lean`). Results file: `notes/sat-sampling/results/R2-K-locally-metrizable.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [3] Every weakly locally compact space in which each point has an open regular neighbourhood (e.g. locally pseudometrizable) is Baire.
  - forbidden: not baire, locally-pseudometrizable, weakly-locally-compact
- [4] First countable hemicompact spaces are weakly locally compact, so Theorem B applies.
  - forbidden: not baire, hemicompact, locally-pseudometrizable
- [5] First countable T1 k_omega1-spaces are weakly locally compact (pass to the Kolmogorov quotient for pseudometrizable), so Theorem B applies.
  - forbidden: not baire, k-omega-1-space, locally-pseudometrizable
- [14] Every developable collectionwise normal space has a sigma-discrete base (Bing's argument, no T1 needed).
  - forbidden: collectionwise-normal, developable, not sigma-locally-finite-base
- [15] Every developable collectionwise normal space has a sigma-discrete base, which is a sigma-locally finite k-network.
  - forbidden: collectionwise-normal, developable, not sigma-locally-finite-k-network

"Developable + collectionwise normal ⇒ σ-discrete base" (Bing) is the long one: do it last.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
