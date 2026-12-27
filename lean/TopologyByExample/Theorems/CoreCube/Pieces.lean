/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Construction
public import Mathlib.Topology.Maps.Basic

/-!
# The projection to the base and the two closed embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

@[fun_prop]
theorem continuous_base : Continuous (base : A.B → Space A S T) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).trace

@[fun_prop]
theorem continuous_left : Continuous (left : S → Space A S T) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).first

@[fun_prop]
theorem continuous_right : Continuous (right : T → Space A S T) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).second

@[fun_prop]
theorem continuous_foot : Continuous (foot : Space A S T → A.B) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr ⟨hu, ?_, ?_,
    fun _ h ↦ h, fun _ _ _ _ h ↦ h, fun _ h ↦
      ⟨U, hu, h, 0, fun _ _ hd _ _ _ _ ↦ hd⟩⟩
  · exact hu.preimage (continuous_const (y := A.p.val))
  · exact hu.preimage (continuous_const (y := A.q.val))

theorem embedding_base : IsEmbedding (base : A.B → Space A S T) :=
  LeftInverse.isEmbedding (f := foot) (fun _ ↦ rfl) continuous_foot continuous_base

theorem foot_specializes (x : Space A S T) : base (foot x) ⤳ x :=
  specializes_iff_forall_open.mpr fun _ h ↦ (open_iff.mp h).site x

theorem base_specializes {b : A.B} {x : Space A S T} :
    base b ⤳ x ↔ b ⤳ foot x :=
  ⟨fun h ↦ h.map continuous_foot,
    fun h ↦ (h.map continuous_base).trans (foot_specializes x)⟩

theorem dense_base : DenseRange (base : A.B → Space A S T) :=
  fun x ↦ closure_mono (singleton_subset_iff.mpr (mem_range_self (foot x)))
    (foot_specializes x).mem_closure

theorem open_of_all_rows {U : Set (Space A S T)}
    (hb : ∀ b, base b ∈ U) (hr : ∀ r i, row r i ∈ U)
    (hl : IsOpen (left ⁻¹' U)) (ht : IsOpen (right ⁻¹' U)) : IsOpen U := by
  refine open_iff.mpr ⟨?_, hl, ht, fun x _ ↦ hb (foot x), fun r i _ _ _ ↦ hr r i,
    fun _ _ ↦ ⟨univ, isOpen_univ, trivial, 0, fun _ _ _ _ _ _ i ↦ hr _ i⟩⟩
  rw [show base ⁻¹' U = univ from eq_univ_of_forall hb]
  exact isOpen_univ

theorem closed_left : IsClosedEmbedding (left : S → Space A S T) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_left, fun _ _ h ↦ left.inj h, fun U hu ↦ isOpen_compl_iff.mp ?_⟩
  apply open_of_all_rows
  · simp
  · simp
  all_goals simp only [preimage_compl, isOpen_compl_iff]
  · rwa [preimage_image_eq _ (fun _ _ h ↦ left.inj h)]
  · convert (isClosed_empty : IsClosed (∅ : Set T)) using 1
    ext
    simp

theorem closed_right : IsClosedEmbedding (right : T → Space A S T) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_right, fun _ _ h ↦ right.inj h, fun U hu ↦ isOpen_compl_iff.mp ?_⟩
  apply open_of_all_rows
  · simp
  · simp
  all_goals simp only [preimage_compl, isOpen_compl_iff]
  · convert (isClosed_empty : IsClosed (∅ : Set S)) using 1
    ext
    simp
  · rwa [preimage_image_eq _ (fun _ _ h ↦ right.inj h)]

end Space

end TopologyByExample.CoreCube
