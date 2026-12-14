# Parcel T-G: theorems of `G-lpc-gdelta`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `G` (`staging/theory/sat-G/`,
`lean/TopologyByExample/Wip/SatG*.lean`). Results file: `notes/sat-sampling/results/G-lpc-gdelta.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [3] Chaber: countably compact + G_delta-diagonal implies compact, so Hausdorff + G_delta-diagonal implies strongly KC; each listed third (with T1 from the diagonal) implies T2
  - forbidden: gdelta-diagonal, not strongly-kc, t2
- [4] A k2-space with a G_delta-diagonal is sequential (maps from compact Hausdorff spaces factor through compact metric spaces); covers k3 and CGWH and countable tightness
  - forbidden: gdelta-diagonal, k2-space, not sequential
- [6] Countable spread makes every locally finite family of nonempty sets countable, so a sigma-locally finite network is a countable network
  - forbidden: countable-spread, not hereditarily-separable, sigma-locally-finite-network
- [7] A locally countable space of countable spread is hereditarily separable (uncountable left-separated subspace yields uncountable discrete one)
  - forbidden: countable-spread, not hereditarily-separable, locally-countable
- [8] ccc + every open subspace paracompact implies countable spread (locally finite open families in ccc spaces are countable)
  - forbidden: countable-chain-condition, not countable-spread, hereditarily-paracompact

Chaber's theorem (index 0) is the long one: do it last. The spread and network results are short.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
