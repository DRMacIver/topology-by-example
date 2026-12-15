# Parcel T-C: theorems of `C-dieudonne-realcompact`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `C` (`staging/theory/sat-C/`,
`lean/TopologyByExample/Wip/SatC*.lean`). Results file: `notes/sat-sampling/results/C-dieudonne-realcompact.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] Every T1 (indeed R0) fully T4 space is Dieudonné complete (the open-cover uniformity is compatible and complete).
  - forbidden: not dieudonne-complete, fully-t4, t1
- [1] Paracompact Hausdorff spaces are Dieudonné complete (via normal paracompact => fully T4, then Theorem A); covers metrizable, strongly paracompact + T2-type, regular + sigma-locally-finite base.
  - forbidden: not dieudonne-complete, paracompact, t2
- [2] Semimetrizable spaces are semi-stratifiable, hence every open cover has a sigma-discrete closed refinement, hence subparacompact.
  - forbidden: semimetrizable, not subparacompact
- [3] Collectionwise normal semimetrizable spaces are paracompact Hausdorff (sigma-discrete closed refinement expanded by CWN, then Michael), hence Dieudonné complete.
  - forbidden: collectionwise-normal, not paracompact, semimetrizable
- [7] Hereditarily realcompact spaces are strongly KC: countably compact subspaces are compact, and the space is Hausdorff.
  - forbidden: hereditarily-realcompact, not strongly-kc
- [16] Completely regular basically disconnected spaces are zero-dimensional.
  - forbidden: basically-disconnected, completely-regular, not zero-dimensional
- [17] Completely regular T0 basically disconnected spaces are zero-dimensional T1, hence totally disconnected (and punctiform).
  - forbidden: basically-disconnected, completely-regular, t0, not totally-disconnected
- [18] Completely regular T0 basically disconnected spaces are punctiform.
  - forbidden: basically-disconnected, completely-regular, not punctiform, t0

You own "T1 (or R0) fully T4 ⇒ Dieudonné complete" and "paracompact Hausdorff ⇒ Dieudonné complete". The semimetrizable results (subparacompact; + collectionwise normal ⇒ paracompact) belong to T-D: state what you need from them as hypotheses-free citations in the hand-back and leave those records to T-D.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
