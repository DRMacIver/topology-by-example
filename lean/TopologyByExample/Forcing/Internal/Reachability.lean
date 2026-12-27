/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Separation

/-!
# Reachability inside a transitive model

Intersect the internal successor-closed sets containing the initial state.
Every member of the resulting set is either the initial state or a successor
of a member. This fixed point description is useful for well-founded arguments
with an internal set of states.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable relation on a set in the model admits an internal set
consisting exactly of the root and the successors of its members. -/
theorem exists_reachable_mem {A a : ZFSet.{u}} (hA : A ∈ M) (ha : a ∈ A)
    {E : ZFSet.{u} → ZFSet.{u} → Prop} (hE : Definable2 M E) :
    ∃ R ∈ M, R ⊆ A ∧ ∀ v ∈ A, v ∈ R ↔ v = a ∨ ∃ u ∈ R, E u v := by
  have ht := TransitiveModel.trans (M := M)
  have hm := ht hA ha
  have hn : M.Nonempty := ⟨a, hm⟩
  let closed (B : ZFSet.{u}) := a ∈ B ∧ ∀ u ∈ B, ∀ v ∈ A, E u v → v ∈ B
  have hc : Definable1 M closed := by
    refine ((DefinablePred.const_mem hm 0).and (DefinablePred.ball ht 0
      (DefinablePred.ball_const ht hA ((hE.reindex (fun | 0 => 1 | _ => 0)).imp
        (DefinablePred.mem hn 0 2))))).of_iff fun _ _ ↦ Iff.rfl
  let R := ZFSet.sep (fun v ↦ ∀ B ∈ TransitiveModel.powersetIn M A, closed B → v ∈ B) A
  have hR : R ∈ M := by
    exact TransitiveModel.sep_mem_of_definable
      ((DefinablePred.ball_const ht (TransitiveModel.powersetIn_mem hA)
        (hc.imp (DefinablePred.mem hn 1 0))).of_iff fun _ _ ↦ Iff.rfl) hA
  have hr : closed R := by
    refine ⟨ZFSet.mem_sep.mpr ⟨ha, fun _ _ h ↦ h.1⟩, fun u hu v hv huv ↦ ?_⟩
    exact ZFSet.mem_sep.mpr ⟨hv, fun B hb h ↦ h.2 u ((ZFSet.mem_sep.mp hu).2 B hb h) v hv huv⟩
  let S := ZFSet.sep (fun v ↦ v = a ∨ ∃ u ∈ R, E u v) A
  have hS : S ∈ M := TransitiveModel.sep_mem_of_definable
    (((DefinablePred.eq_const hm 0).or (DefinablePred.bex_const ht hR hE)).of_iff
      fun _ _ ↦ Iff.rfl) hA
  have hs : S ⊆ R := by
    intro v hv
    obtain ⟨hv, rfl | ⟨u, hu, he⟩⟩ := ZFSet.mem_sep.mp hv
    · exact hr.1
    exact hr.2 u hu _ hv he
  have hsc : closed S :=
    ⟨ZFSet.mem_sep.mpr ⟨ha, .inl rfl⟩, fun u hu v hv he ↦
      ZFSet.mem_sep.mpr ⟨hv, .inr ⟨u, hs hu, he⟩⟩⟩
  have hsr : R ⊆ S := fun _ hv ↦ (ZFSet.mem_sep.mp hv).2 S
    ((TransitiveModel.mem_powersetIn hA).mpr ⟨hS, ZFSet.sep_subset⟩) hsc
  exact ⟨R, hR, ZFSet.sep_subset, fun _ hv ↦
    ⟨fun h ↦ (ZFSet.mem_sep.mp (hsr h)).2, fun h ↦ hs (ZFSet.mem_sep.mpr ⟨hv, h⟩)⟩⟩

end TopologyByExample.Forcing
