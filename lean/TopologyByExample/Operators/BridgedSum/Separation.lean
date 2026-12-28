/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.ArbitraryWedge

/-!
# Separation axioms for arbitrary wedges

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.WedgeAt

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Points are determined by the two retractions. -/
theorem eq_of_retractions {a b : WedgeAt X Y x₀ y₀}
    (h : retractLeft a = retractLeft b) (k : retractRight a = retractRight b) : a = b := by
  have either (z : WedgeAt X Y x₀ y₀) : z ∈ range inl ∪ range inr :=
    range_inl_union_range_inr.ge (mem_univ z)
  rcases either a with ⟨x,rfl⟩ | ⟨y,rfl⟩ <;> rcases either b with ⟨u,rfl⟩ | ⟨v,rfl⟩ <;>
    simp only [retractLeft_inl, retractLeft_inr, retractRight_inl, retractRight_inr] at h k
  · exact congrArg inl h
  · exact inl_eq_inr_iff.mpr ⟨h,k.symm⟩
  · exact (inl_eq_inr_iff.mpr ⟨h.symm,k⟩).symm
  · exact congrArg inr k

theorem t0_iff : T0Space (WedgeAt X Y x₀ y₀) ↔ T0Space X ∧ T0Space Y := by
  refine ⟨fun _ ↦ ⟨(embedding_inl (x₀ := x₀) (y₀ := y₀)).t0Space,
    (embedding_inr (x₀ := x₀) (y₀ := y₀)).t0Space⟩, fun ⟨_,_⟩ ↦ ⟨fun _ _ h ↦ ?_⟩⟩
  exact eq_of_retractions (h.map continuous_retractLeft).eq (h.map continuous_retractRight).eq

theorem t1_iff : T1Space (WedgeAt X Y x₀ y₀) ↔ T1Space X ∧ T1Space Y :=
  ⟨fun _ ↦ ⟨(embedding_inl (x₀ := x₀) (y₀ := y₀)).t1Space,
    (embedding_inr (x₀ := x₀) (y₀ := y₀)).t1Space⟩,
    fun ⟨_,_⟩ ↦ (t1Space_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩⟩

theorem t2_iff : T2Space (WedgeAt X Y x₀ y₀) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(embedding_inl (x₀ := x₀) (y₀ := y₀)).t2Space,
    (embedding_inr (x₀ := x₀) (y₀ := y₀)).t2Space⟩,
    fun ⟨_,_⟩ ↦ (t2Space_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.WedgeAt
