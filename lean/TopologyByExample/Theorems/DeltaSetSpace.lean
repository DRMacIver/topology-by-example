/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Tactic.TypeStar

/-!
# Δ-spaces and countable refinements

In a Δ-space every decreasing sequence with empty intersection admits
open expansions with empty intersection. Taking complements gives a
criterion by closed refinements of arbitrary increasing covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
/-- Open expansions of decreasing sequences with empty intersection. -/
def DeltaSetSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ H : ℕ → Set X, Antitone H → (⋂ n, H n) = ∅ →
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ H n ⊆ V n) ∧ (⋂ n, V n) = ∅

namespace DeltaSetSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Taking complements yields the increasing cover formulation. -/
theorem iff_closed_covers :
    DeltaSetSpace X ↔ ∀ H : ℕ → Set X, Monotone H → (⋃ n, H n) = univ →
      ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ F n ⊆ H n) ∧ (⋃ n, F n) = univ := by
  constructor
  · intro h H hm he
    obtain ⟨V, hv, hi⟩ := h (fun n ↦ (H n)ᶜ) (fun _ _ h ↦ compl_subset_compl.mpr (hm h))
      (by rw [← compl_iUnion, he, compl_univ])
    exact ⟨fun n ↦ (V n)ᶜ, fun n ↦ ⟨(hv n).1.isClosed_compl,
      compl_subset_comm.mp (hv n).2⟩, by rw [← compl_iInter, hi, compl_empty]⟩
  intro h H hm he
  obtain ⟨F, hf, hi⟩ := h (fun n ↦ (H n)ᶜ) (fun _ _ h ↦ compl_subset_compl.mpr (hm h))
    (by rw [← compl_iInter, he, compl_empty])
  exact ⟨fun n ↦ (F n)ᶜ, fun n ↦ ⟨(hf n).1.isOpen_compl,
    subset_compl_comm.mp (hf n).2⟩, by rw [← compl_iUnion, hi, compl_univ]⟩

/-- Pull back an expansion of the sequence of images. -/
theorem of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : DeltaSetSpace Y) : DeltaSetSpace X := by
  intro H hm he
  have he' : (⋂ n, f '' H n) = ∅ := by
    rw [← (hi.injOn (s := ⋃ n, H n)).image_iInter_eq (s := H), he, image_empty]
  obtain ⟨V, hv, hV⟩ := h (fun n ↦ f '' H n) (fun _ _ h ↦ image_mono (hm h)) he'
  exact ⟨fun n ↦ f ⁻¹' V n, fun n ↦ ⟨(hv n).1.preimage hf,
    image_subset_iff.mp (hv n).2⟩, by rw [← preimage_iInter, hV, preimage_empty]⟩

/-- The Δ property is preserved by closed surjections. -/
theorem of_closed_surjection {f : X → Y} (hf : IsClosedMap f)
    (hi : Function.Surjective f) (h : DeltaSetSpace X) : DeltaSetSpace Y := by
  refine iff_closed_covers.mpr fun H hm he ↦ ?_
  obtain ⟨F, hF, hcov⟩ := iff_closed_covers.mp h (fun n ↦ f ⁻¹' H n)
    (fun _ _ hij ↦ preimage_mono (hm hij)) (by rw [← preimage_iUnion, he, preimage_univ])
  exact ⟨fun n ↦ f '' F n, fun n ↦ ⟨hf _ (hF n).1, image_subset_iff.mpr (hF n).2⟩,
    by rw [← image_iUnion, hcov, image_univ, hi.range_eq]⟩

/-- The Δ property is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : DeltaSetSpace X ↔ DeltaSetSpace Y :=
  ⟨of_injective e.symm.continuous e.symm.injective, of_injective e.continuous e.injective⟩

end DeltaSetSpace

end TopologyByExample
