/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.TypeStar

/-!
# Gδ sets under finite-to-one open maps

A countable family of open supersets of a Gδ set suffices
to describe its trace on each finite fibre. A different open
superset may be used on each fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace FiniteOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (ho : IsOpenMap f) (hf : ∀ y, (f ⁻¹' {y}).Finite)

include hf

omit [TopologicalSpace Y] in
theorem traces {A : Set X} (ha : IsGδ A) :
    ∃ V : Finset ℕ → Set X, (∀ s, IsOpen (V s)) ∧ (∀ s, A ⊆ V s) ∧
      ∀ y, ∃ s, ∀ x, f x = y → x ∈ V s → x ∈ A := by
  obtain ⟨U, hu, he⟩ := ha.eq_iInter_nat
  refine ⟨fun s ↦ ⋂ i ∈ s, U i, fun s ↦ isOpen_biInter_finset (fun i _ ↦ hu i),
    fun s x hx ↦ mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (he.subset hx) i, ?_⟩
  intro y
  have hs : (f ⁻¹' {y}) \ A ⊆ ⋃ i, (U i)ᶜ := by
    rw [← compl_iInter, ← he]
    exact fun _ h ↦ h.2
  obtain ⟨s, ht, hh⟩ := finite_subset_iUnion (hf y).sdiff hs
  refine ⟨ht.toFinset, fun x hx hm ↦ ?_⟩
  by_contra hn
  obtain ⟨i, hi, hg⟩ := mem_iUnion₂.mp (hh ⟨hx, hn⟩)
  exact hg (mem_iInter₂.mp hm i (ht.mem_toFinset.mpr hi))

include ho

theorem image_gdelta {A : Set X} (ha : IsGδ A) : IsGδ (f '' A) := by
  obtain ⟨V, hv, ht, hs⟩ := traces hf ha
  have he : f '' A = ⋂ s, f '' V s := by
    refine Subset.antisymm (subset_iInter fun s ↦ image_mono (ht s)) ?_
    intro y hy
    obtain ⟨s, hu⟩ := hs y
    obtain ⟨x, hx, he⟩ := mem_iInter.mp hy s
    exact ⟨x, hu x he hx, he⟩
  rw [he]
  exact IsGδ.iInter_of_isOpen fun s ↦ ho _ (hv s)

theorem gdelta_space [GDeltaSpace X] (hc : Continuous f) (hs : Surjective f) :
    GDeltaSpace Y := by
  constructor
  intro C he
  rw [← image_preimage_eq C hs]
  exact image_gdelta ho hf (GDeltaSpace.out (he.preimage hc))

end FiniteOpen

end TopologyByExample.BoundaryGerms
