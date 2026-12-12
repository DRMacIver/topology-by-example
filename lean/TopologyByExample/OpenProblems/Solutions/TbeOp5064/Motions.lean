/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable families of supported homeomorphisms

In a second-countable strongly locally homogeneous space, countably many supported motions
suffice to bring specified points into matching small source and target neighborhoods.
The family can be used to choose motions that preserve a subspace defined by saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem exists_countable_motions_for [SecondCountableTopology X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B) {U L M : Set X}
    (hmove : ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z)
    (hLU : L ⊆ U) (hMU : M ⊆ U) (hL : IsOpen L) (hM : IsOpen M) :
    ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  let A : Set ((X ≃ₜ X) × Set X) :=
    {p | p.2 ∈ B ∧ p.2 ⊆ M ∧ p.1 ⁻¹' p.2 ⊆ L ∧ ∀ z ∉ U, p.1 z = z}
  let W : (X ≃ₜ X) × Set X → Set (X × X) := fun p ↦ (p.1 ⁻¹' p.2) ×ˢ p.2
  have hWo : ∀ p ∈ A, IsOpen (W p) := fun p hp ↦
    ((hB.isOpen hp.1).preimage p.1.continuous).prod (hB.isOpen hp.1)
  have hcover : L ×ˢ M ⊆ ⋃ p ∈ A, W p := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain ⟨f, hf, hfix⟩ := hmove a (hLU ha) b (hMU hb)
    have hb' : b ∈ M ∩ f '' L := ⟨hb, ⟨a, ha, hf⟩⟩
    obtain ⟨V, hVB, hbV, hV⟩ :=
      hB.exists_subset_of_mem_open hb' (hM.inter (f.isOpenMap L hL))
    have hpre : f ⁻¹' V ⊆ L := fun z hz ↦ by
      obtain ⟨z', hz', he⟩ := (hV hz).2
      exact f.injective he ▸ hz'
    exact mem_iUnion₂.mpr ⟨(f, V), ⟨hVB, fun _ hz ↦ (hV hz).1, hpre, hfix⟩, hf ▸ hbV, hbV⟩
  obtain ⟨S, hSA, hSc, hS⟩ :=
    (HereditarilyLindelofSpace.isLindelof (L ×ˢ M)).elim_countable_subcover_image hWo hcover
  refine ⟨Prod.fst '' S, hSc.image _, fun a ha b hb ↦ ?_⟩
  obtain ⟨⟨f, V⟩, hp, hfa, hbV⟩ := mem_iUnion₂.mp (hS (show (a, b) ∈ L ×ˢ M from ⟨ha, hb⟩))
  obtain ⟨hVB, hVM, hfVL, hfix⟩ := hSA hp
  exact ⟨f, ⟨(f, V), hp, rfl⟩, V, hVB, hfa, hbV, hVM, hfVL, hfix⟩

/-- A second-countable strongly locally homogeneous space has a countable family of
homeomorphisms that can take points into compatible small neighborhoods within a prescribed
basis neighborhood, while fixing its complement. -/
theorem exists_countable_supported_motions [SecondCountableTopology X]
    [StronglyLocallyHomogeneousSpace X] :
    ∃ (B : Set (Set X)) (S : Set (X ≃ₜ X)), IsTopologicalBasis B ∧ S.Countable ∧
      ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
        ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
          V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  classical
  let T : Set (Set X) := {U | IsOpen U ∧
    ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z}
  have hT : IsTopologicalBasis T := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) ?_
    intro a W ha hW
    obtain ⟨U, hU, haU, hUW, hmove⟩ := StronglyLocallyHomogeneousSpace.out a W hW ha
    exact ⟨U, ⟨hU, hmove⟩, haU, hUW⟩
  obtain ⟨B, hBT, hBc, hB⟩ := hT.exists_countable
  let : Countable B := hBc.to_subtype
  let I := {p : B × B × B // (p.2.1 : Set X) ⊆ p.1 ∧ (p.2.2 : Set X) ⊆ p.1}
  have hCount : ∀ i : I, ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ (i.val.2.1 : Set X), ∀ b ∈ (i.val.2.2 : Set X),
        ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧ V ⊆ i.val.2.2 ∧
          f ⁻¹' V ⊆ i.val.2.1 ∧ ∀ z ∉ (i.val.1 : Set X), f z = z :=
    fun i ↦ exists_countable_motions_for hB (hBT i.val.1.property).2
      i.property.1 i.property.2 (hB.isOpen i.val.2.1.property) (hB.isOpen i.val.2.2.property)
  choose S hS hprop using hCount
  refine ⟨B, ⋃ i, S i, hB, countable_iUnion hS, fun U hU L hL M hM hLU hMU a ha b hb ↦ ?_⟩
  let i : I := ⟨(⟨U, hU⟩, ⟨L, hL⟩, ⟨M, hM⟩), hLU, hMU⟩
  obtain ⟨f, hf, V, hV, hfa, hbV, hVM, hpre, hfix⟩ := hprop i a ha b hb
  exact ⟨f, mem_iUnion.mpr ⟨i, hf⟩, V, hV, hfa, hbV, hVM, hpre, hfix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5064
