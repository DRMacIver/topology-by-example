/-
Copyright (c) 2026 Lucas Alves de Almeida, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Alves de Almeida, David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.Clopen

/-!
# Boundary bumping (Lemma 5.2)

Let `K` be a compact connected Hausdorff space and `U` an open subset of `K` with `U ≠ K`. Then
every component of `cl U` meets `cl U \ U`. (The article also assumes `U` nonempty; that is only
needed for `cl U` to have a component at all, and is implicit here in the point `x ∈ cl U`.)

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/Bump.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DoubleMidset

/-- **Boundary bumping** (Lemma 5.2). -/
theorem boundary_bumping {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [ConnectedSpace K] {U : Set K} (hU : IsOpen U) (hUne : U ≠ univ) {x : K}
    (hx : x ∈ closure U) :
    (connectedComponentIn (closure U) x ∩ (closure U \ U)).Nonempty := by
  classical
  set A := closure U with hAdef
  have hAc : IsClosed A := isClosed_closure
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAc.isCompact
  let x' : A := ⟨x, hx⟩
  rw [connectedComponentIn_eq_image hx]
  by_contra hcon
  -- the component misses the compact set `B = A \ U`
  let B : Set A := (Subtype.val : A → K) ⁻¹' Uᶜ
  have hBc : IsCompact B := (hU.isClosed_compl.preimage continuous_subtypeVal).isCompact
  have hdisj : B ∩ ⋂ s : { s : Set A // IsClopen s ∧ x' ∈ s }, s.val = ∅ := by
    rw [← connectedComponent_eq_iInter_isClopen]
    refine eq_empty_of_forall_notMem fun c ⟨hcB, hcC⟩ => hcon ?_
    exact ⟨c, ⟨mem_image_of_mem _ hcC, c.property, hcB⟩⟩
  let ι := { s : Set A // IsClopen s ∧ x' ∈ s }
  obtain ⟨u, hu⟩ := hBc.elim_finite_subfamily_closed (fun s : ι => s.val)
    (fun s : ι => s.property.1.1)
    (Set.disjoint_iff_inter_eq_empty.2 hdisj)
  let E : Set A := ⋂ s ∈ u, (s : ι).val
  have hE : IsClopen E := isClopen_biInter_finset fun s _ => s.property.1
  have hxE : x' ∈ E := mem_iInter₂.2 fun s _ => s.property.2
  have hEU : ∀ e ∈ E, (e : K) ∈ U := fun e he => by
    by_contra h
    exact Set.disjoint_left.1 hu h he
  -- the image of `E` is clopen in `K`
  let E' : Set K := Subtype.val '' E
  have hE'c : IsClosed E' := hAc.isClosedEmbedding_subtypeVal.isClosedMap _ hE.1
  obtain ⟨W, hW, hWE⟩ := isOpen_induced_iff.1 hE.2
  have hE'o : IsOpen E' := by
    have : E' = W ∩ U := by
      ext y
      constructor
      · rintro ⟨e, he, rfl⟩
        exact ⟨by rw [← hWE] at he; exact he, hEU e he⟩
      · rintro ⟨hyW, hyU⟩
        refine ⟨⟨y, subset_closure hyU⟩, ?_, rfl⟩
        rw [← hWE]; exact hyW
    rw [this]; exact hW.inter hU
  rcases isClopen_iff.1 ⟨hE'c, hE'o⟩ with h | h
  · exact (h ▸ mem_image_of_mem _ hxE : x ∈ (∅ : Set K))
  · refine hUne (eq_univ_of_forall fun y => ?_)
    have : y ∈ E' := h ▸ mem_univ y
    obtain ⟨e, he, rfl⟩ := this
    exact hEU e he

end TopologyByExample.DoubleMidset
