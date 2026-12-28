/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarDiagrams
import Mathlib.Topology.Baire.Lemmas
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# The diagrams are crowded

Keeping a longer prefix but raising the tail threshold by one row
produces different diagrams arbitrarily close to each given one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

namespace BadRows

variable {p : Ultrafilter ℕ} {r : ℕ → ℕ}

/-- Each diagram can be changed outside any finite set of positions. -/
theorem change (h : BadRows p r) (x : diagrams p r) (m : ℕ) :
    ∃ y : diagrams p r, y ≠ x ∧ ∀ j ≤ m, y.val.val j = x.val.val j := by
  obtain ⟨i, hsub, -, hi⟩ := h.describe x
  let B := ones x.val.val ∩ (Iic m ∪ tail r (i + 1))
  have hb : B ∈ p := mem_of_superset (f := p.toFilter) (h.high (i + 1))
    fun _ hk ↦ ⟨hsub (Nat.le_of_succ_le hk), .inr hk⟩
  obtain ⟨z, hz⟩ := point hb
  have hz' : z ∈ diagrams p r := by
    intro k hk j hj hr
    rw [hz] at hk ⊢
    refine ⟨x.property k hk.1 j hj hr, ?_⟩
    rcases hk.2 with hl | hl
    · exact Or.inl (le_trans hj hl)
    · exact Or.inr (le_trans hl hr)
  let y : diagrams p r := ⟨z, hz'⟩
  refine ⟨y, fun he ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨k, ⟨hk, heq⟩, hl⟩ := hi.exists_gt m
    have hky : k ∈ ones y.val.val := he.symm ▸ hk
    change k ∈ ones z.val at hky
    rw [hz] at hky
    have hgt : i + 1 ≤ r k := hky.2.resolve_left hl.not_ge
    exact Nat.not_succ_le_self i (hgt.trans_eq heq)
  · apply Bool.eq_iff_iff.mpr
    change j ∈ ones z.val ↔ j ∈ ones x.val.val
    rw [hz]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, Or.inl hj⟩⟩

/-- Each point has dense complement in the diagram space. -/
theorem crowded (h : BadRows p r) (x : diagrams p r) :
    Dense ({x}ᶜ : Set (diagrams p r)) := by
  let f (z : diagrams p r) := z.val.val
  have he : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
  by_cases hx : x ∈ U
  · obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hu
    obtain ⟨s, u, hs, hsu⟩ := isOpen_pi_iff.mp hw (f x) hx
    obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
    obtain ⟨y, hy, hxy⟩ := h.change x m
    refine ⟨y, hsu ?_, hy⟩
    intro j hj
    have heq : f y j = f x j := hxy j (hm hj)
    rw [heq]
    exact (hs j hj).2
  · obtain ⟨z, hz⟩ := hne
    exact ⟨z, hz, fun heq ↦ hx (mem_singleton_iff.mp heq ▸ hz)⟩

/-- The diagram space cannot be Baire. -/
theorem not_baire (h : BadRows p r) : ¬ BaireSpace (diagrams p r) := by
  intro hb
  have : Countable (diagrams p r) := h.countable.to_subtype
  have : Nonempty (diagrams p r) := h.nonempty.to_subtype
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen
    (fun _ ↦ isClosed_singleton.isOpen_compl) h.crowded).nonempty
  exact mem_iInter.mp hz z (mem_singleton _)

end BadRows

end TopologyByExample.Canjar
