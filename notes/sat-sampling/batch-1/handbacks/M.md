# Hand-back, parcel T-M (theorems of R2-M-strongly-connected)

All seven theorems are formalised and staged; each module builds with no errors, warnings or `sorry`.

## Records (staging/theory/sat-M/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatM`) |
|---|---|---|
| connected-strongly-paracompact-implies-lindelof | connected, strongly-paracompact -> lindelof | `lindelofSpace_of_preconnected_stronglyParacompact` |
| shrinking-strongly-connected-implies-compact | shrinking, strongly-connected -> compact | `compactSpace_of_shrinking_stronglyConnected` |
| normal-strongly-connected-implies-ultranormal | normal, strongly-connected -> ultranormal | `ultranormalSpace_of_normal_stronglyConnected` |
| ccc-hereditarily-collectionwise-normal-implies-countable-spread | countable-chain-condition, hereditarily-collectionwise-normal -> countable-spread | `countableSpread_of_ccc_hereditarilyCollectionwiseNormal` |
| compact-open-basis-quasi-sober-implies-strongly-choquet | compact-open-basis, quasi-sober -> strongly-choquet | `stronglyChoquetSpace_of_prespectral_quasiSober` |
| scott-implies-k1-space | scott -> k1-space | `compactlyCoherentSpace_of_scott` |
| c-space-implies-open-path-components | c-space -> open-path-components | `openPathComponents_of_cSpace` |

Lean files: `lean/TopologyByExample/Wip/SatM.lean` (records 1-4 and 7), `SatMChoquet.lean` (5),
`SatMScott.lean` (6). Support lemmas: `countable_of_starFinite`, `univ_mem_of_ultraconnected_shrinking`,
`exists_forall_isOpen_of_shrinking_stronglyConnected` (the "point with only neighbourhood X" half of [3]),
`exists_mem_iInter_of_antitone` (decreasing compact open sets in a quasi-sober space meet),
`isCompact_of_forall_specLE`, `mem_of_mem_closure_inter`.

## Already in the library
- `normal_of_shrinking`, `ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace`,
  `UltraconnectedSpace.exists_specializes` (records `shrinking-implies-normal`,
  `normal-strongly-connected-implies-ultraconnected` already exist): used, not re-proved.
- Record 3 is not a duplicate: `ultraconnected -> ultranormal` has no record (and I did not add one; the
  `ultranormal` record follows from the two existing ones plus the new one as written).

## Differences from the results file
- [3]: the record concludes `compact` only (as the triage proposes). "k_{omega,1}" follows from compact if a
  `compact -> k-omega-1-space` implication is recorded (not checked). The prose states and proves the
  point-with-only-neighbourhood-X part; its Lean form is a support lemma, not the record's declaration.
- [8]: the discrete family is indexed by the distinct sets `closure {d} ∩ W` (our CollectionwiseNormal
  class is stated for sets of closed sets), so I proved they are pairwise distinct (d is not in closure {d'}).
- Nothing false; no extra hypotheses needed. No `references` fields (nothing checked in a reference copy).

## Resisted / unfinished
Nothing.

## Integrator actions
- Copy the seven records to `content/theorems/` and import `TopologyByExample.Wip.SatM`, `SatMChoquet`,
  `SatMScott` (or move them into `Theorems/`); run the generators.
- The implication [3] only has a `compact` conclusion; check a `compact -> k-omega-1-space` chain exists.
- Records for the other members of the results file (spaces, values) belong to other parcels.

## Files
Created: `lean/TopologyByExample/Wip/SatM.lean`, `SatMChoquet.lean`, `SatMScott.lean`;
`staging/theory/sat-M/theorems/*.md` (seven files); this hand-back.
