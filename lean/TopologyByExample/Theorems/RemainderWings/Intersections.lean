/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.TinyBundle050

/-!
# Infinite compact subsets of nonempty Gδ sets in sequentially discrete compacta

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RemainderWings

open Set
open Topology TopologicalSpace Filter ClopenPatterns Cardinal

variable {X : Type} [TopologicalSpace X]

theorem infinite_compact [CompactSpace X] [T2Space X] [SequentiallyDiscreteSpace X]
    (hi : ∀ x : X, ∀ V ∈ 𝓝 x, V.Infinite) {S : Set X} (hs : IsGδ S) (hn : S.Nonempty) :
    ∃ K ⊆ S, K.Infinite ∧ IsCompact K := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
  choose F hm hc hsub using fun i ↦ exists_mem_nhds_isClosed_subset
    ((ho i).mem_nhds (mem_iInter.mp hx i))
  let C (n : ℕ) := ⋂ i ∈ Iic n, F i
  have hC (n : ℕ) : IsClosed (C n) := isClosed_biInter (fun i _ ↦ hc i)
  refine ⟨⋂ n, C n, fun y hy ↦ ?_, ?_, (isClosed_iInter hC).isCompact⟩
  · exact mem_iInter.mpr fun i ↦ hsub i (mem_iInter₂.mp (mem_iInter.mp hy i) i (mem_Iic.mpr le_rfl))
  exact SequentiallyDiscreteSpace.infinite_iInter_of_antitone
    (fun _ _ h ↦ biInter_subset_biInter_left (Iic_subset_Iic.mpr h)) hC (hC 0).isCompact
    (fun n ↦ hi x _ ((biInter_mem (finite_Iic n)).mpr (fun i _ ↦ hm i)))

theorem infinite_nhds (hX : InfiniteGdeltaInterior X) {U : Set X} (ho : IsOpen U)
    (x : closure U) (V : Set (closure U)) (hV : V ∈ 𝓝 x) : V.Infinite := by
  obtain ⟨W, hw, hO, hx⟩ := mem_nhds_iff.mp hV
  obtain ⟨A, hA, rfl⟩ := isOpen_induced_iff.mp hO
  have hne := mem_closure_iff.mp x.property A hA hx
  have hh := hX (A ∩ U) (hA.inter ho).isGδ hne
  apply Infinite.of_image (f := Subtype.val)
  apply (hh.mono interior_subset).mono
  intro y hy
  exact ⟨⟨y, subset_closure hy.2⟩, hw hy.1, rfl⟩

end TopologyByExample.RemainderWings
