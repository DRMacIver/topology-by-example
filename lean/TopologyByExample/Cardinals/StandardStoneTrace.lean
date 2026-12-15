/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneUltra
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Traces of bases on an ultrafilter subspace

At an open copy of the ultrafilter topology even local π-bases encode
an inclusion basis of the ultrafilter. At a limit point of a discrete
copy, neighbourhood bases encode such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I} {x : X} {ι : I → X}
  {κ : Cardinal.{0}}

/-- A local base at a point inducing an ultrafilter on a distinguished set
gives a basis of the ultrafilter. -/
theorem ultraCharacter_le_character_of_trace (p : Ultrafilter I) (ι : I → X) (x : X)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (hr : ∀ A ∈ p, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ι ⁻¹' V ⊆ A) :
    ultraCharacter p ≤ character X := by
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
  rw [ultraCharacter_le_iff]
  refine ⟨Set.preimage ι '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact hm _ (hb V hV).1 (hb V hV).2
  intro A hA
  obtain ⟨V, ho, hx, hr⟩ := hr A hA
  obtain ⟨b, hB, hsub⟩ := hs _ ho hx
  exact ⟨_, mem_image_of_mem _ hB, (preimage_mono hsub).trans hr⟩

/-- A local π-base in an open copy of the ultrafilter topology yields an
ultrafilter basis by deleting a single point from its members. -/
theorem ultraCharacter_le_piCharacter_of_trace [Nonempty I] (hp : (p : Filter I) ≤ cofinite)
    (hi : Function.Injective ι) (ho : ∀ A ∈ p, IsOpen (ι '' A))
    (hm : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ range ι → ι ⁻¹' V ∈ p) :
    ultraCharacter p ≤ piCharacter X := by
  classical
  obtain ⟨o⟩ := ‹Nonempty I›
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := (piCharacter_le_iff (X := X)
    (aleph0_le_piCharacter _)).mp le_rfl (ι o)
  let g := fun V : Set X ↦ if V ⊆ range ι then (ι ⁻¹' V) ∩ {o}ᶜ else Set.univ
  rw [ultraCharacter_le_iff]
  refine ⟨g '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    by_cases h : V ⊆ range ι
    · simp only [g, ite_eq_left h]
      exact inter_mem (hm _ (hb V hV).1 (hb V hV).2 h)
        (hp (finite_singleton o).compl_mem_cofinite)
    simp only [g, ite_eq_right h]
    exact univ_mem
  intro A hA
  obtain ⟨V, hV, hsub⟩ := hs _ (ho (insert o A) (mem_of_superset hA (subset_insert _ _)))
    (mem_image_of_mem ι (mem_insert _ _))
  refine ⟨g V, mem_image_of_mem _ hV, ?_⟩
  simp only [g, ite_eq_left (hsub.trans (image_subset_range _ _))]
  intro i hi'
  have h : i ∈ ι ⁻¹' (ι '' insert o A) := hsub hi'.1
  rw [preimage_image_eq _ hi] at h
  exact h.resolve_left hi'.2

/-- A local bound at a point whose neighbourhoods are obtained by adjoining
the point to members of a given ultrafilter. -/
theorem local_base_of_trace (hp : ultraCharacter p ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (ho : ∀ A ∈ p, IsOpen (insert x (ι '' A))) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp hp
  refine ⟨(fun A ↦ insert x (ι '' A)) '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨ho b (hb _ hB), mem_insert _ _⟩
  intro U hU hx
  obtain ⟨b, hB, hsub⟩ := hs _ (hm _ hU hx)
  exact ⟨_, mem_image_of_mem _ hB, insert_subset hx (image_subset_iff.mpr hsub)⟩

/-- A cofinite neighbourhood filter on a countable T₁ space admits
a countable local base. -/
theorem local_base_of_cofinite [T1Space X] [Countable X] (hk : ℵ₀ ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → Vᶜ.Finite) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  classical
  let g (s : Finset X) := ((↑s : Set X) \ {x})ᶜ
  refine ⟨range g, ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨s.finite_toSet.sdiff.isClosed.isOpen_compl, fun h ↦ h.2 rfl⟩
  intro U hU hx
  refine ⟨_, mem_range_self (hm _ hU hx).toFinset, ?_⟩
  intro y hy
  by_contra hn
  exact hy ⟨(hm _ hU hx).mem_toFinset.mpr hn, fun h ↦ hn (mem_singleton_iff.mp h ▸ hx)⟩

assert_standard_axioms ultraCharacter_le_piCharacter_of_trace

end TopologyByExample.Cardinals.Standard
