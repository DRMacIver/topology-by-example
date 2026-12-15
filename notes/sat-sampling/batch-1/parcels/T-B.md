# Parcel T-B: theorems of `B-core-compact`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `B` (`staging/theory/sat-B/`,
`lean/TopologyByExample/Wip/SatB*.lean`). Results file: `notes/sat-sampling/results/B-core-compact.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] A quasi-sober core-compact space is locally compact (Kolmogorov quotient + Hofmann–Lawson for sober spaces).
  - forbidden: core-compact, not locally-compact, quasi-sober
- [1] Quasi-sober core-compact spaces are locally compact, hence weakly locally compact.
  - forbidden: core-compact, quasi-sober, not weakly-locally-compact
- [2] A quasi-sober locally compact space is Baire (its Kolmogorov quotient is sober, hence well-filtered, and locally compact).
  - forbidden: not baire, locally-compact, quasi-sober
- [3] A quasi-sober core-compact space is locally compact, hence Baire.
  - forbidden: not baire, core-compact, quasi-sober
- [4] A space with a basis of compact open sets is locally compact; quasi-sober locally compact spaces are Baire.
  - forbidden: not baire, compact-open-basis, quasi-sober

You own the quasi-sober lemmas (the T0 quotient of a quasi-sober space is sober; quasi-sober core-compact ⇒ locally compact; quasi-sober locally compact ⇒ Baire). "Quasi-sober ⇒ well-filtered" belongs to T-F: do not prove it here.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
