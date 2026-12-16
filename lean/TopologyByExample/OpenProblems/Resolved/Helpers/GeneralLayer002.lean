/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.GeneralLayer018
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Theorems.LuzinSets

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer002`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1772/Images.lean
section _Consolidated_001

/-!
# Increasing open covers and the Hurewicz property

Initial finite unions turn every countable open family into an increasing sequence.
An eventual selection from these sequences bounds every continuous Baire-space image, which
gives the Hurewicz covering property through its continuous-image characterization.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function Topology
open TopologyByExample.CardinalCharacteristics
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Replace each entry by its union with the earlier entries in its row. -/
def normalize (V : LuzinGeneric.OpenSequences Z) : Array where
  U n m := ⋃ k ∈ Finset.range (m + 1), (V n k : Set Z)
  op n m := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (V n k).isOpen
  mono n _ _ h z hz := by
    obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr ((Finset.mem_range.mp hk).trans_le
      (Nat.succ_le_succ h)), hz⟩

/-- Eventual selections bound every continuous Baire-space image. -/
theorem bounded_images {X : Set Z} (h : ∀ V : LuzinGeneric.OpenSequences Z,
    (normalize V).Covers X → (normalize V).Captures X)
    (f : X → ℕ → ℕ) (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  have ho (n m : ℕ) : IsOpen {z : X | f z n ≤ m} :=
    (isOpen_discrete (Set.Iic m)).preimage ((continuous_apply n).comp hf)
  choose W hW heq using fun n m ↦ isOpen_induced_iff.mp (ho n m)
  let V : LuzinGeneric.OpenSequences Z := fun n m ↦ ⟨W n m, hW n m⟩
  have hv (z : X) (n m : ℕ) : z.val ∈ W n m ↔ f z n ≤ m := Set.ext_iff.mp (heq n m) z
  obtain ⟨g, hg⟩ := h V (fun z hz n ↦ by
    let m := f ⟨z, hz⟩ n
    exact ⟨m, mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_self m),
      (hv ⟨z, hz⟩ n m).mpr le_rfl⟩⟩)
  refine ⟨g, ?_⟩
  rintro _ ⟨z, rfl⟩
  filter_upwards [hg z z.property] with n hn
  obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hn
  exact ((hv z n k).mp hz).trans (Nat.le_of_lt_succ (Finset.mem_range.mp hk))

/-- A zero-dimensional real copy inherits the Hurewicz property from bounded images. -/
theorem image_hurewicz {X : Set Z} {S : Set ℝ} (e : X ≃ₜ S) [ZeroDimensionalSpace S]
    (h : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) :
    OpenProblems.IsHurewiczSpace S := by
  have hh : SelectionPrinciples.Hurewicz S :=
    SelectionPrinciples.hurewicz_of_continuous_images_bounded (fun f hf ↦ by
      have hbound := h (f ∘ e) (hf.comp e.continuous)
      rwa [e.surjective.range_comp] at hbound)
  intro U hU
  obtain ⟨F, hF, hG⟩ := hh U (fun n ↦ (hU n).1) (fun n ↦ (hU n).2)
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end

end _Consolidated_001
