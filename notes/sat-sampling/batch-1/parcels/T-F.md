# Parcel T-F: theorems of `F-compact-open-basis`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `F` (`staging/theory/sat-F/`,
`lean/TopologyByExample/Wip/SatF*.lean`). Results file: `notes/sat-sampling/results/F-compact-open-basis.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] Every C-space is the topological sum of its order components, so every cozero set is clopen: C-spaces are F-spaces.
  - forbidden: c-space, not f-space
- [1] In a C-space every cozero set is clopen, so C-spaces are basically disconnected.
  - forbidden: not basically-disconnected, c-space
- [2] In a C-space every cozero set is clopen, hence a zero set, so C-spaces are F-spaces in the zero-set sense.
  - forbidden: c-space, not zero-set-f-space
- [3] A Scott-topologised space is the sum of its order components, so every cozero set is clopen and the space is an F-space.
  - forbidden: not f-space, scott
- [4] Scott-topologised spaces are basically disconnected (cozero sets are clopen).
  - forbidden: not basically-disconnected, scott
- [5] The components of a C-space are its order components, which are open.
  - forbidden: c-space, not open-components
- [6] The components of a Scott-topologised space are its order components, which are open.
  - forbidden: not open-components, scott
- [7] Components of a C-space are clopen, so quasicomponents equal components.
  - forbidden: c-space, not connected-quasicomponents
- [8] In a C-space the connected sets up(y) form neighbourhood bases, so C-spaces are locally connected.
  - forbidden: c-space, not locally-connected
- [9] Quasi-sober spaces are well-filtered (pass to the T0 quotient, which is sober).
  - forbidden: quasi-sober, not well-filtered
- [18] A k2-Hausdorff space in which every point has a compact Hausdorff neighbourhood is Hausdorff; so cob + k2H + locally Hausdorff implies T2 and zero-dimensional.
  - forbidden: compact-open-basis, k2-hausdorff, locally-hausdorff, not t2

You own the structure of C-spaces and Scott spaces (sum of order components; cozero sets clopen) and "quasi-sober ⇒ well-filtered", and the lemma "k2-Hausdorff + every point has a compact Hausdorff neighbourhood ⇒ Hausdorff". Several JSON entries are corollaries of one lemma: one Lean lemma, several records.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
