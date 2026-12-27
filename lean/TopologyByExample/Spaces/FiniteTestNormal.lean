/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestCuts
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Ultranormality and pseudonormality

To separate two closed sets, choose the tip cut given by the first
set. Isolated rows may then be assigned to either side as necessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem insert_closed {F G : Set D.Space} (hf : IsClosed F) (hg : IsClosed G)
    (hd : Disjoint F G) (h : D.LocalCut (tip ⁻¹' F)) :
    ∃ H : Set D.Space, IsClopen H ∧ F ⊆ H ∧ G ⊆ Hᶜ := by
  obtain ⟨U, V, hu, hv, hs, ht, he⟩ := D.cut_iff.mp h
  let H := F ∪ (U \ G)
  have le : G ⊆ Hᶜ := by
    rintro x hx (h | h)
    · exact disjoint_left.mp hd h hx
    exact h.2 hx
  refine ⟨H, ⟨isOpen_compl_iff.mp ?_, ?_⟩, subset_union_left, le⟩
  · refine D.open_iff.mpr fun y hy ↦ ?_
    have hn : tip y ∉ F := fun he ↦ hy (Or.inl he)
    have hm : tip y ∈ V := ht ⟨y, hn, rfl⟩
    obtain ⟨J, k, h⟩ := D.open_iff.mp (hv.sdiff hf) y ⟨hm, hn⟩
    refine ⟨J, k, fun x hx ↦ ?_⟩
    rintro (h' | h')
    · exact (h hx).2 h'
    exact disjoint_left.mp he h'.1 (h hx).1
  refine D.open_iff.mpr fun y hy ↦ ?_
  have hm : tip y ∈ U \ G := by
    rcases hy with h | h
    · exact ⟨hs ⟨y, h, rfl⟩, disjoint_left.mp hd h⟩
    exact h
  obtain ⟨J, k, h⟩ := D.open_iff.mp (hu.sdiff hg) y hm
  exact ⟨J, k, h.trans subset_union_right⟩

theorem pseudo_iff : PseudonormalSpace D.Space ↔
    ∀ A : Set D.Y, A.Countable → D.LocalCut A := by
  constructor
  · intro h A ha
    exact D.cut_iff.mpr (h.out (ha.image _)
      (D.tips_closed A) (D.tips_closed Aᶜ)
      (disjoint_image_of_injective D.tip_injective disjoint_compl_right))
  intro h
  refine ⟨fun {_ _} hc hf hg hd ↦ ?_⟩
  obtain ⟨H, hh, hs, ht⟩ := D.insert_closed hf hg hd (h _ (hc.preimage D.tip_injective))
  exact ⟨H, Hᶜ, hh.2, hh.1.isOpen_compl, hs, ht, disjoint_compl_right⟩

theorem ultra_of_cuts (h : ∀ A, D.LocalCut A) : UltranormalSpace D.Space :=
  ⟨fun _ _ hf hg hd ↦ D.insert_closed hf hg hd (h _)⟩

theorem normal_iff : NormalSpace D.Space ↔ ∀ A, D.LocalCut A := by
  constructor
  · intro h A
    exact D.cut_iff.mpr (h.normal _ _ (D.tips_closed A) (D.tips_closed Aᶜ)
      (disjoint_image_of_injective D.tip_injective disjoint_compl_right))
  intro h
  refine ⟨fun F G hf hg hd ↦ ?_⟩
  obtain ⟨H, hh, hs, ht⟩ := D.insert_closed hf hg hd (h _)
  exact ⟨H, Hᶜ, hh.2, hh.1.isOpen_compl, hs, ht, disjoint_compl_right⟩

theorem normal_of_universal (h : D.Universal) : NormalSpace D.Space :=
  D.normal_iff.mpr fun A ↦ D.local_of_reads (h A).choose_spec

end TopologyByExample.FiniteTests.Data
