/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Slices
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Testing a support and its row-finite part on a section

If set convergence is decided by pulling back along an injection
then so is selection on each support. The same holds for cofinite
amalgamation of sets that meet each of a specified list finitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

open RowSpectrum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {k : Kind} {r : Y → X}

/-- Discarding the part off the section does not change selection,
provided the section detects convergence within the given support. -/
theorem selectsOn_section_of_subset (hi : Injective r) (D : Set X)
    (he : ∀ A ⊆ D, Converges x A ↔ Converges y (r ⁻¹' A)) :
    SelectsOn k x D ↔ SelectsOn k y (r ⁻¹' D) := by
  have ht : SelectsOn k x (r '' (r ⁻¹' D)) ↔ SelectsOn k y (r ⁻¹' D) := by
    refine selectsOn_image_iff hi fun A ha ↦ ?_
    rw [he _ (image_subset_iff.mpr ha), preimage_image_eq _ hi]
  refine ⟨fun h ↦ ht.mp (h.mono (image_preimage_subset _ _)), fun h ↦ ?_⟩
  have ho : Converges x (D \ range r) := by
    apply (he _ sdiff_subset).mpr
    exact fun _ _ ↦ finite_empty.subset fun a ha ↦ (ha.1.2 (mem_range_self _)).elim
  apply ((ht.mpr h).union (ho.selectsOn k)).mono
  intro a ha
  refine or_iff_not_imp_left.mpr fun hn ↦ ⟨ha, fun hm ↦ ?_⟩
  obtain ⟨b, rfl⟩ := hm
  exact hn ⟨b, ha, rfl⟩

/-- In particular, one section may work for all supports. -/
theorem selectsOn_section (hi : Injective r)
    (he : ∀ A, Converges x A ↔ Converges y (r ⁻¹' A)) (D : Set X) :
    SelectsOn k x D ↔ SelectsOn k y (r ⁻¹' D) :=
  selectsOn_section_of_subset hi D fun A _ ↦ he A

/-- The corresponding transfer for the row-finite hypothesis. -/
theorem base_section (hi : Injective r)
    (he : ∀ A, Converges x A ↔ Converges y (r ⁻¹' A)) {V : ℕ → Set X}
    (hb : BaseOne y fun i ↦ r ⁻¹' V i) : BaseOne x V := by
  intro t ht hf
  obtain ⟨A, ha, _, hd⟩ := hb.upper (t := fun i ↦ r ⁻¹' t i)
    (fun i ↦ ⟨(ht i).1.preimage hi, (he _).mp (ht i).2.2⟩)
    (fun n i ↦ (hf n i).preimage hi.injOn)
  refine ⟨r '' A ∪ (range r)ᶜ, (he _).mpr (ha.subset ?_), fun n ↦ ((hd n).image r).subset ?_⟩
  · intro b h
    exact hi.mem_set_image.mp (h.resolve_right fun e ↦ e (mem_range_self _))
  rintro b ⟨hm, hn⟩
  have hr : b ∈ range r := by_contra fun e ↦ hn (.inr e)
  obtain ⟨a, rfl⟩ := hr
  exact ⟨a, ⟨hm, fun e ↦ hn (.inl (mem_image_of_mem _ e))⟩, rfl⟩

namespace SequenceGraph

variable [T2Space Y] {a : Y} (g : Y → ℕ)

/-- After the entire sequence has been collapsed, the original graph
section detects convergence. -/
theorem convergence (ho : ∀ b ≠ a, IsOpen ({b} : Set Y)) (A : Set (Source a g)) :
    @Converges (Source a g) (Along.induced (apex a g) (tip a g) univ) (apex a g) A ↔
      Converges a (node a g ⁻¹' A) := by
  rw [Along.converges (tends a g), ← fibre]
  exact Fibres.section_iff (continuous_project _ _) (proper g ho).isClosedMap (injective_away a g)
    (fun _ ↦ rfl) A

omit [TopologicalSpace Y] [T2Space Y] in
theorem node_slice (a : Y) (i : ℕ) : node a g ⁻¹' slice a g i = g ⁻¹' {i} := by
  ext b
  exact ⟨fun h ↦ OnePoint.coe_injective h, fun h ↦ congrArg ((↑) : ℕ → OnePoint ℕ) h⟩

end SequenceGraph

end TopologyByExample.Alpha
