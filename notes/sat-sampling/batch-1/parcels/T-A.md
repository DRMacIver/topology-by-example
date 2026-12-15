# Parcel T-A: hemicompact and k_ω theorems (pilot)

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `A` (`staging/theory/sat-A/`,
`lean/TopologyByExample/Wip/SatA*.lean`). Results file: `notes/sat-sampling/results/A-cech-hemicompact.md`.

Formalise and stage the six theorems of that file's JSON list (indices 0–5):

1. Čech-complete + hemicompact ⇒ weakly locally compact.
2. hemicompact + W-space ⇒ weakly locally compact (generalising the recorded first countable case:
   find that record and its Lean, and build on it).
3. regular + k_{ω,1} ⇒ hemicompact.
4. k_{ω,3} ⇒ Hausdorff (the file says "indeed normal": stage normal too if it is a parcel-sized proof).
5. sequential + Hausdorff ⇒ strongly KC.
6. proximal + T0 ⇒ strongly KC (via 5 and recorded facts if possible).

The two spaces of that file are other parcels' work. This parcel is the pilot for the batch: in the
hand-back, also say what in `CONDITIONS.md` was wrong, missing or slow, so the other briefs can be fixed.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
