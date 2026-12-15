# Parcel T-E: theorems of `E-menger`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `E` (`staging/theory/sat-E/`,
`lean/TopologyByExample/Wip/SatE*.lean`). Results file: `notes/sat-sampling/results/E-menger.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] A Lindelöf core-compact space is σ-relatively compact (each point has V ≪ X; take a countable subcover); so menger + core-compact + not σ-rel-compact / not Markov Menger is impossible.
  - forbidden: core-compact, lindelof, not sigma-relatively-compact
- [1] A regular strategically Menger space in which closed sets are G_δ is σ-compact (Telgársky / Banakh–Zdomskyy / Aurichi–Dias argument).
  - forbidden: gdelta-space, regular, not sigma-compact, strategically-menger
- [2] A strategically Rothberger space with G_δ points is countable (Galvin).
  - forbidden: not countable, gdelta-points, strategically-rothberger
- [3] In a regular space bounded sets have compact closure, so σ-relatively compact regular spaces are σ-compact.
  - forbidden: regular, not sigma-compact, sigma-relatively-compact

Telgársky's theorem (index 1) and Galvin's theorem (index 2) are long: do the short results first (indices 0 and 3) and attempt those two last, leaving unfinished work clearly marked.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
