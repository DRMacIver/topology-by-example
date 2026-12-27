/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionIndices

/-!
# A large closed discrete set of initial-segment indicators

A pointwise limit of initial-segment indicators can be tested on any
finite set by a single indicator. The last nonzero coordinate then
determines the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal _root_.OnePoint Order

variable {α : Ordinal.{0}} {G : Type} [TopologicalSpace G] [Zero G] {y : G}

/-- The indicator of the initial segment ending at i, with value y. -/
def initial (y : G) (i : Index α) : Space α G :=
  ⟨⟨_, (clopen_initial i).continuous_indicator (continuous_const (y := y))⟩⟩

theorem initial_apply (y : G) (i : Index α) (x : Domain α) :
    (initial y i).toFun x = (cut i).indicator (fun _ ↦ y) x := rfl

theorem initial_eq (hy : y ≠ 0) (i a : Index α) :
    (initial y i).toFun a = y ↔ a ≤ i := by
  rw [initial_apply]
  simp [Set.indicator, Ne.symm hy]

theorem initial_injective (hy : y ≠ 0) :
    Function.Injective (initial (α := α) y) := by
  intro i j he
  have h (a) : a ≤ i ↔ a ≤ j := by rw [← initial_eq hy, ← initial_eq hy, he]
  exact le_antisymm ((h _).mp le_rfl) ((h _).mpr le_rfl)

variable [T1Space G]

/-- A point in the closure can be matched exactly on finitely many coordinates. -/
theorem initial_agree {S : Set (Index α)} {f : Space α G}
    (hf : f ∈ closure (initial y '' S)) {D : Set (Domain α)} (hd : D.Finite) :
    ∃ i ∈ S, EqOn (initial y i).toFun f.toFun D := by
  let V (x : Domain α) := ({0, y} : Set G) \ {f.toFun x}
  let U (x : Domain α) := {g : Space α G | g.toFun x ∉ V x}
  have ho (x) : IsOpen (U x) :=
    (((finite_singleton y).insert (0 : G)).sdiff (t := {f.toFun x})).isClosed.isOpen_compl.preimage
      (PointwiseFunctionSpace.continuous_eval x)
  have hm : f ∈ ⋂ x ∈ D, U x := mem_iInter₂.mpr fun _ _ h ↦ h.2 rfl
  obtain ⟨_, hu, i, hi, rfl⟩ := mem_closure_iff.mp hf _ (hd.isOpen_biInter fun x _ ↦ ho x) hm
  refine ⟨i, hi, fun x hx ↦ ?_⟩
  by_contra hn
  refine mem_iInter₂.mp hu x hx ⟨?_, hn⟩
  rw [initial_apply]
  by_cases h : x ∈ cut i <;> simp [Set.indicator, h]

/-- Every subfamily of the initial-segment indicators is closed. -/
theorem initial_closed (hy : y ≠ 0) (S : Set (Index α)) : IsClosed (initial y '' S) := by
  apply closure_subset_iff_isClosed.mp
  intro f hf
  obtain ⟨k, -, hk⟩ := initial_agree hf ((finite_singleton (∞ : Domain α)).insert ↑(⊥ : Index α))
  have ht : ∞ ∉ f.toFun ⁻¹' {y} := by
    change f.toFun ∞ ≠ y
    rw [← hk (mem_insert_of_mem _ (mem_singleton _)), initial_apply,
      indicator_of_notMem (top_not_mem_cut k)]
    exact Ne.symm hy
  have hc := (OnePoint.isClosed_iff_of_notMem ht).mp
    (isClosed_singleton.preimage f.toContinuousMap.continuous)
  have hb : f.toFun ↑(⊥ : Index α) = y := by
    rw [← hk (mem_insert _ _)]
    exact (initial_eq hy _ _).mpr bot_le
  obtain ⟨a, ha, hm⟩ := hc.2.exists_isGreatest ⟨⊥, hb⟩
  have h (x : Domain α) : a ∈ S ∧ (initial y a).toFun x = f.toFun x := by
    obtain ⟨i, hi, he⟩ := initial_agree hf
      (((finite_singleton x).insert ↑(succ a)).insert ↑a)
    have h₁ : a ≤ i := (initial_eq hy _ _).mp ((he (mem_insert _ _)).trans ha)
    have h₂ : i ≤ a := le_of_not_gt fun hlt ↦ (lt_succ a).not_ge
      (hm ((he (mem_insert_of_mem _ (mem_insert _ _))).symm.trans
        ((initial_eq hy _ _).mpr (succ_le_iff.mpr hlt))))
    rw [le_antisymm h₁ h₂]
    exact ⟨hi, he (by simp)⟩
  exact ⟨a, (h ∞).1, PointwiseFunctionSpace.isEmbedding_toFun.injective (funext fun x ↦
    (h x).2)⟩

end TopologyByExample.OrdinalFunction
