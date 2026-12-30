/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Permutations supported on compact sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- Compact support guarantees continuity of a permutation. -/
theorem compact_perm (h : Rows p) {K : Set X} (hk : IsCompact K)
    (e : Equiv.Perm X) (he : ∀ x ∉ K, e x = x) : Continuous e := by
  apply continuous_iff_isClosed.mpr
  intro C hc
  rcases (h.closed_iff _).mp hc with rfl | hf
  · simp
  have ht : (e ⁻¹' (K ∩ C)).Finite :=
    ((h.finite_trace hk hf).subset (show K ∩ C ⊆ K ∩ p ⁻¹' (p '' C) from
      fun x hx ↦ ⟨hx.1, mem_image_of_mem p hx.2⟩)).preimage e.injective.injOn
  apply h.closed
  refine (hf.union (ht.image p)).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  by_cases hm : e x ∈ K
  · exact Or.inr ⟨x, ⟨hm, hx⟩, rfl⟩
  have heq := e.injective (he _ hm)
  exact Or.inl (mem_image_of_mem p (show x ∈ C from heq ▸ (show e x ∈ C from hx)))

/-- An arbitrary permutation supported on a compact set is a homeomorphism. -/
def perm (h : Rows p) {K : Set X} (hk : IsCompact K)
    (e : Equiv.Perm X) (he : ∀ x ∉ K, e x = x) : X ≃ₜ X :=
  ⟨e, h.compact_perm hk e he, h.compact_perm hk e.symm
    (fun x hx ↦ e.injective ((e.apply_symm_apply _).trans (he x hx).symm))⟩

/-- The homeomorphism has exactly the prescribed values. -/
theorem perm_apply (h : Rows p) {K : Set X} (hk : IsCompact K)
    (e : Equiv.Perm X) (he : ∀ x ∉ K, e x = x) (x : X) : h.perm hk e he x = e x :=
  rfl

/-- A permutation fixing the complement of a compact set is a homeomorphism. -/
theorem isHomeomorph_perm (h : Rows p) {K : Set X} (hk : IsCompact K)
    (e : Equiv.Perm X) (he : ∀ x ∉ K, e x = x) : IsHomeomorph e :=
  (h.perm hk e he).isHomeomorph

open scoped Classical in
private def swap (h : Rows p) (a b : X) : X ≃ₜ X :=
  h.perm (isCompact_singleton (x := b) |>.insert a) (Equiv.swap a b) (fun _ hn ↦
    Equiv.swap_apply_of_ne_of_ne (fun he ↦ hn (Or.inl he)) (fun he ↦ hn (Or.inr he)))

/-- Two swaps carry any ordered pair of distinct points to any other. -/
theorem strongly_two (h : Rows p) : StronglyTwoHomogeneousSpace X := by
  classical
  refine ⟨fun a b c d hab hcd ↦ ?_⟩
  have ha : h.swap a c a = c := Equiv.swap_apply_left _ _
  have hb : c ≠ h.swap a c b := fun he ↦ hab ((h.swap a c).injective (ha.trans he))
  refine ⟨(h.swap a c).trans (h.swap (h.swap a c b) d), ?_, Equiv.swap_apply_left _ _⟩
  change h.swap (h.swap a c b) d (h.swap a c a) = c
  rw [ha]
  exact Equiv.swap_apply_of_ne_of_ne hb hcd

/-- A single swap acts inside any prescribed open neighbourhood. -/
theorem strongly_locally (h : Rows p) : StronglyLocallyHomogeneousSpace X := by
  classical
  refine ⟨fun x U hu hx ↦ ⟨U, hu, hx, Subset.rfl, fun a ha b hb ↦
    ⟨h.swap a b, Equiv.swap_apply_left _ _, fun z hz ↦ ?_⟩⟩⟩
  exact Equiv.swap_apply_of_ne_of_ne (fun he ↦ hz (he.symm ▸ ha)) (fun he ↦ hz (he.symm ▸ hb))

end Rows

end TopologyByExample.FiniteRows
