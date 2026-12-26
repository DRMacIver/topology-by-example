/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.Refinements

/-!
# Point-countable refinements on the space of attached lines

Lift the refinement on the zero section along the projection. Off the zero
section each point need only be covered by a second family on its own line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem punctured_open (x : X) :
    IsOpen {p : AttachedLines X | p.base = x ∧ p.height ≠ 0} := by
  refine (isOpen_sup (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ y : X, coinduced (line y) inferInstance)).mpr
      ⟨isOpen_coinduced.mpr ?_, isOpen_iSup_iff.mpr fun y ↦ isOpen_coinduced.mpr ?_⟩
  · simp [preimage, zeroSection]
  · by_cases h : y = x
    · simpa [preimage, line, h, compl_def] using (isClosed_singleton (x := (0 : ℝ))).isOpen_compl
    · simp [preimage, line, h]

/-- Attaching a line at every point preserves and reflects the meta-Lindelöf property. -/
theorem metaLindelof_iff : MetaLindelofSpace (AttachedLines X) ↔ MetaLindelofSpace X := by
  classical
  constructor
  · intro h
    refine ⟨fun U ho hc ↦ ?_⟩
    obtain ⟨V, hv, hp⟩ := h.refineCover (Set.preimage base '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (ho _ hu).preimage continuous_base)
      (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
    refine ⟨fun n ↦ Set.preimage zeroSection '' V n, fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ ⟨v, hv', rfl⟩
      exact ((hv n).isOpen _ hv').preimage continuous_zeroSection
    · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
    · rintro _ ⟨v, hv', rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hv'
      exact ⟨u, hu, fun _ hx ↦ hs hx⟩
    · refine ((hp (zeroSection x)).image (Set.preimage zeroSection)).mono ?_
      rintro _ ⟨⟨v, hv', rfl⟩, hx⟩
      exact ⟨v, ⟨hv', hx⟩, rfl⟩
  intro h
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover (Set.preimage zeroSection '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho _ hu).preimage continuous_zeroSection)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  have hchoose (v) (hv' : v ∈ V 0) : ∃ u ∈ U, v ⊆ zeroSection ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv 0).refines _ hv'
    exact ⟨u, hu, hs⟩
  choose! u hu hs using hchoose
  let lift (v : Set X) := u v ∩ base ⁻¹' v
  have hline (x : X) := (isLindelof_range (continuous_line x)).elim_countable_subcover_image
    (c := id) ho (by simpa [sUnion_eq_biUnion] using (subset_univ (range (line x))).trans hc.ge)
  choose W hw hc' hcov using hline
  let restrict (x : X) (w : Set (AttachedLines X)) :=
    w ∩ {p : AttachedLines X | p.base = x ∧ p.height ≠ 0}
  let A := lift '' V 0 ∪ ⋃ x, restrict x '' W x
  refine ⟨fun _ ↦ A, fun _ ↦ ⟨?_, ?_, ?_⟩, fun p ↦ ?_⟩
  · rintro _ (⟨v, hv', rfl⟩ | h)
    · exact (ho _ (hu v hv')).inter (((hv 0).isOpen _ hv').preimage continuous_base)
    · obtain ⟨x, w, hw', rfl⟩ := mem_iUnion.mp h
      exact (ho _ (hw x hw')).inter (punctured_open x)
  · refine eq_univ_of_forall fun ⟨x, t⟩ ↦ mem_sUnion.mpr ?_
    by_cases ht : t = 0
    · subst t
      obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
      exact ⟨lift v, Or.inl ⟨v, hv', rfl⟩, hs v hv' hx, hx⟩
    obtain ⟨w, hw', ht'⟩ := mem_iUnion₂.mp (hcov x (mem_range_self t))
    exact ⟨restrict x w, Or.inr (mem_iUnion.mpr ⟨x, w, hw', rfl⟩), ht', rfl, ht⟩
  · rintro _ (⟨v, hv', rfl⟩ | h)
    · exact ⟨u v, hu v hv', inter_subset_left⟩
    · obtain ⟨x, w, hw', rfl⟩ := mem_iUnion.mp h
      exact ⟨w, hw x hw', inter_subset_left⟩
  · refine (((hp p.base).image lift).union ((hc' p.base).image (restrict p.base))).mono ?_
    rintro _ ⟨(⟨v, hv', rfl⟩ | h), hx⟩
    · exact Or.inl ⟨v, ⟨hv', hx.2⟩, rfl⟩
    · obtain ⟨x, w, hw', rfl⟩ := mem_iUnion.mp h
      rw [show p.base = x from hx.2.1]
      exact Or.inr ⟨w, hw', rfl⟩

end TopologyByExample.AttachedLines
