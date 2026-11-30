# Parcel T-P: paracompact, countably paracompact, countable chain condition

Brief for one agent. Size: **large** (the longest theory parcel; keep a notebook file under `work/` and
write as you go). Depends on: F0. Parallel with the other T parcels.

Read: research note §1.2, §1.9, §1.10, §2.2 table "T-P", §2.5 (rows ccc, Pa, CPa).
`ParacompactSpace` (Mathlib, `Topology/Compactness/Paracompact.lean`) quantifies over index types in
X's own universe; `precise_refinement` converts to set families. Our countably paracompact is a class from
F0.

## Lean file

`lean/TopologyByExample/Wip/GridParacompactness.lean` (final: `Theorems/Paracompactness.lean`).

## To prove

Implications:
- compact ⇒ paracompact; metrizable ⇒ paracompact (choose a metric, `EMetric.instParacompactSpace`);
  paracompact ∧ T₂ ⇒ normal and paracompact ∧ regular ⇒ normal (`NormalSpace.of_paracompactSpace_r1Space`):
  wrappers;
- paracompact ⇒ countably paracompact; countably compact ⇒ countably paracompact;
- Lindelöf ∧ countably paracompact ⇒ paracompact;
- paracompact ∧ countably compact ⇒ compact (**real**: a locally finite family of nonempty sets in a
  countably compact space is finite);
- regular ∧ Lindelöf ⇒ paracompact (**real**; the direct construction for a countable cover refined by
  closures, or Michael's lemma; about a page on paper);
- paracompact ∧ ccc ⇒ Lindelöf (**real, short**: in a ccc space a locally finite family of nonempty open
  sets is countable; no separation axiom);
- countably paracompact ∧ hyperconnected ⇒ countably compact;
- ccc ∧ discrete ⇒ countable.

General theorems (grid cells):
1. **The Ishikawa direction**: in a countably paracompact space, for closed F₀ ⊇ F₁ ⊇ … with empty
   intersection there are open Gₙ ⊇ Fₙ with ⋂ cl Gₙ = ∅ (no separation axiom).
2. **Jones's lemma for countable paracompactness**: a separable space with a closed discrete subset of
   cardinality ≥ 𝔠 is not countably paracompact. Proof sketch in research §2.2 (traces on a countable
   dense set; diagonalise against 𝔠 bounding functions C → ℕ). Model the statement on the existing
   `IsClosed.not_normal_of_continuum_le_mk` (read its file) so the Sorgenfrey plane and the rational
   sequence topology reuse their existing closed-discrete results. If the proof does not close, report:
   π-Base cites Engelking Exercise 5.2.C(b) for it.
3. *A space that is the union of a closed countably compact subspace and a set of isolated points is
   countably paracompact* (for the initial part of the Franklin–Rajagopalan space).

Optional (not needed by cells): perfectly normal ⇒ countably paracompact; paracompact ∧ ultraconnected
⇒ compact.

Transfers: ccc over sum (iff), product (result ⇒ factors, nonempty: × is not ZFC-preserved), countable
power (result ⇒ factor, **needed** for ω₁^ℕ), one-point compactification (iff); paracompact over sum (iff),
product with a compact factor (Mathlib instance); countably paracompact over sum (iff, **needed**).

## Not yours

hyperconnected ⇒ ccc (T-B); the class definitions (F0).

## Done when

As T-D. Report the exact statements of the three general theorems: the cell parcels C-2, C-3 and C-4
cite them.
