# Hand-back, parcel T-F (C-spaces, Scott spaces, quasi-sober, k2-Hausdorff)

All ten results-file items are formalised. Six records stage them (items 0, 2, 3, 5, 7 are corollaries).

## Records (staging/theory/sat-F/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatF`) | covers |
|---|---|---|---|
| c-space-implies-basically-disconnected | c-space -> basically-disconnected | `basicallyDisconnected_of_cSpace` | 1 (and 0, 2 via recorded chain) |
| scott-implies-basically-disconnected | scott -> basically-disconnected | `basicallyDisconnected_of_scott` | 4 (and 3) |
| scott-implies-open-components | scott -> open-components | `openComponents_of_scott` | 6 |
| c-space-implies-locally-connected | c-space -> locally-connected | `locallyConnectedSpace_of_cSpace` | 8 (and 5, 7 via recorded chain) |
| quasi-sober-implies-well-filtered | quasi-sober -> well-filtered | `wellFilteredSpace_of_quasiSober` | 9 |
| compact-open-basis-k2-hausdorff-locally-hausdorff-implies-t2 | compact-open-basis, k2-hausdorff, locally-hausdorff -> t2 | `t2Space_of_k2h_locallyHausdorff_prespectral` | 18 |

Items 0, 2, 3 follow by recorded `basically-disconnected-implies-zero-set-f-space` and
`zero-set-f-space-implies-f-space`; item 5 by `locally-connected-implies-open-components`; item 7 by
`open-components-implies-connected-quasicomponents` (the triage says: no separate records). Supporting
Lean (same file): `exists_disjoint_nhds_of_k2h` (Lemma G1, general form, with compact Hausdorff
neighbourhoods as sets), `exists_compact_open_t2`, `isLocallyConstant_of_cSpace`/`_of_scott`,
`isOpen_orderComponent_of_scott`, `connectedComponent_eq_of_eqvGen`.

Lean file: `lean/TopologyByExample/Wip/SatF.lean`. Builds with no errors, warnings or sorry; axioms propext,
Classical.choice, Quot.sound only.

## Already in the library
`wellFilteredSpace_of_soberSpace` is stated for sober spaces; its proof never uses T0, so I re-proved it for
`QuasiSober` (copied proof, reusing `exists_irreducible_closed_inter_nonempty`) rather than going through the
T0 quotient. Nothing else existed.

## Differences from the results file
- Different (shorter) route: every continuous real function is locally constant in a C-space (use
  `x in int(up y)`, f constant on `up y`) and in a Scott space (the order component is Scott-open); cozero
  sets are then clopen. Components/connectedness are used only for the open-components and locally-connected
  records, via `closure{z}` preconnected.
- Quasi-sober => well-filtered uses the direct Rudin/Zorn argument (the second route suggested in the
  `.check.md`), not the Kolmogorov quotient.
- Lemma G1 is proved with K the closure of the diagonal in U x V as in the results file.
- No false statements and no extra hypotheses found. No reference fields added (none checked).

## Resisted / unfinished
Nothing.

## Integrator actions
- Copy the six records to `content/theorems/`; import `TopologyByExample.Wip.SatF` (or move its contents
  into a Theorems/ module); regenerate `ContentCheck.lean`.
- The generated scratch check was cut down: all shards generated, the six `example` blocks for these
  records extracted into one small module importing `Wip.SatF`, built clean; scratch files deleted.
- Not done (no record needed): items 0, 2, 3, 5, 7 stay unrecorded per the triage.

Files: `lean/TopologyByExample/Wip/SatF.lean`, `staging/theory/sat-F/theorems/*.md` (six), this file.

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
