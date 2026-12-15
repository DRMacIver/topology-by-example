# Parcel T-I: theorems of `R2-I-arcs-rothberger`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `I` (`staging/theory/sat-I/`,
`lean/TopologyByExample/Wip/SatI*.lean`). Results file: `notes/sat-sampling/results/R2-I-arcs-rothberger.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] An arc connected Rothberger weak Hausdorff space has at most one point (injective paths are closed embeddings; closed subspaces of Rothberger spaces are Rothberger; [0,1] is not).
  - forbidden: arc-connected, nondegenerate, rothberger, weak-hausdorff
- [1] A space connected by embedded arcs is T1: two distinct points lie in a Hausdorff arc.
  - forbidden: embedded-arc-connected, not t1
- [3] An arc connected space with a point having a countable neighbourhood has at most one point.
  - forbidden: arc-connected, locally-countable, nondegenerate
- [4] Follows: such a space has at most one point.
  - forbidden: arc-connected, locally-countable, not unique-path-class
- [5] Follows: such a space has at most one point.
  - forbidden: arc-connected, not finite-homeomorphism-group, locally-countable
- [6] Follows: such a space has at most one point.
  - forbidden: arc-connected, not countable-homeomorphism-group, locally-countable
- [7] Follows: such a space has at most one point.
  - forbidden: not abelian-homeomorphism-group, arc-connected, locally-countable

The four "follows" entries are corollaries of "arc connected + a point with a countable neighbourhood ⇒ at most one point": check which need a record at all once that one is recorded (run the derivation: a corollary our implications already chain to gets no record).

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
