# Parcel T-Q: theorems of `R2-Q-core-compact-normal`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `Q` (`staging/theory/sat-Q/`,
`lean/TopologyByExample/Wip/SatQ*.lean`). Results file: `notes/sat-sampling/results/R2-Q-core-compact-normal.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [1] Completely normal core-compact spaces are weakly locally compact (point closures are chains; closure of O lies in U ∪ cl{a}; add a lower bound m from cl{a} outside V1).
  - forbidden: completely-normal, core-compact, not weakly-locally-compact
- [2] Shrink the cover by way-below-X opens; the closures are compact.
  - forbidden: core-compact, not locally-relatively-compact, shrinking
- [3] Locally finite refinement of the way-below-X cover: the closure of a neighbourhood meeting finitely many members is closed in a finite union of sets way below X, hence compact.
  - forbidden: core-compact, not locally-relatively-compact, paracompact
- [4] Fully T4 implies paracompact (recorded) and then the paracompact theorem; a direct double point-star refinement proof is also given.
  - forbidden: core-compact, fully-t4, not locally-relatively-compact
- [5] Apply the paracompact argument inside each open subspace U to get a compact neighbourhood inside U.
  - forbidden: core-compact, hereditarily-paracompact, not locally-compact

Four theorems about core-compact spaces (completely normal ⇒ weakly locally compact; shrinking / paracompact / fully T4 ⇒ locally relatively compact; hereditarily paracompact ⇒ locally compact). The example space X(H) is another parcel's work.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
