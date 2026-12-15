# Parcel T-J: theorems of `R2-J-locally-relatively-compact`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `J` (`staging/theory/sat-J/`,
`lean/TopologyByExample/Wip/SatJ*.lean`). Results file: `notes/sat-sampling/results/R2-J-locally-relatively-compact.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] An LRC Lindelof space is strongly paracompact, hence countably metacompact (exhaustion by open sets with compact closures).
  - forbidden: not countably-metacompact, lindelof, locally-relatively-compact
- [1] An LRC Lindelof space has a star-finite (so point-finite) open refinement of every open cover.
  - forbidden: lindelof, locally-relatively-compact, not metacompact
- [2] An LRC Lindelof space is paracompact.
  - forbidden: lindelof, locally-relatively-compact, not paracompact
- [3] An LRC Lindelof space is strongly paracompact.
  - forbidden: lindelof, locally-relatively-compact, not strongly-paracompact
- [4] An LRC Lindelof space is countably paracompact.
  - forbidden: not countably-paracompact, lindelof, locally-relatively-compact
- [5] An LRC Lindelof space is hemicompact (and sigma-locally compact).
  - forbidden: not hemicompact, lindelof, locally-relatively-compact

You own "locally relatively compact + Lindelöf ⇒ hemicompact and strongly paracompact"; the other entries are corollaries through recorded implications: add a record only where the chain is not already recorded.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
