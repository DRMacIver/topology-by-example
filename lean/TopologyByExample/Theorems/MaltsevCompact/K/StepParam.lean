/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Companion

/-!
# Forward solutions under companion linearization

Taking the first coordinate and adjoining a one-step shift are inverse
bijections on the spaces of bounded forward solutions. The coefficient
arrows for the lower degree therefore give the required parametrization
at the original degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (T : Poly χ E F)

theorem step_shift {x : X} {u : ℕ → E.V × E.V} (h : T.step.Solution x u) (n : ℕ) :
    (u n).2 = (u (n + 1)).1 := sub_eq_zero.mp (congrArg Prod.snd (h.equation n))

theorem step_fst {x : X} {u : ℕ → E.V × E.V} (h : T.step.Solution x u) :
    T.Solution x (fun n ↦ (u n).1) := by
  obtain ⟨R, hR⟩ := h.bounded
  refine ⟨fun i ↦ Bundle.left (h.fixed i), ⟨R, fun i ↦ (norm_fst_le _).trans (hR i)⟩,
    fun n ↦ ?_⟩
  have e : (fun i ↦ (u (n + i)).1) = unpack (fun i ↦ u (n + i)) := by
    funext i
    cases i with
    | zero => rfl
    | succ i => exact (T.step_shift h (n + i)).symm
  exact (congrArg (T.a x) e).trans (congrArg Prod.fst (h.equation n))

theorem step_lift {x : X} {u : ℕ → E.V} (h : T.Solution x u) :
    T.step.Solution x (fun n ↦ (u n, u (n + 1))) := by
  obtain ⟨R, hR⟩ := h.bounded
  refine ⟨fun i ↦ Prod.ext (h.fixed i) (h.fixed (i + 1)),
    ⟨R, fun i ↦ max_le (hR i) (hR (i+1))⟩, fun n ↦ ?_⟩
  have e : unpack (fun i ↦ (u (n + i), u (n + i + 1))) = fun i ↦ u (n + i) := by
    funext i
    cases i <;> rfl
  exact Prod.ext ((congrArg (T.a x) e).trans (h.equation n)) (sub_self _)

/-- A parametrization of the companion recurrence gives one for the
original recurrence. -/
def ofStep {P : Bundle X} (s : T.step.Param P) : T.Param P where
  value i := {
    a x := (ContinuousLinearMap.fst ℂ E.V E.V).comp ((s.value i).a x)
    cont := continuous_const.clm_comp (s.value i).cont
    maps x v h := (T.step_fst (s.valid x v h)).fixed i
    equiv g x v h := congrArg Prod.fst ((s.value i).equiv g x v h) }
  valid x v h := T.step_fst (s.valid x v h)
  onto x u h := by
    obtain ⟨v, hv, e⟩ := s.onto x _ (T.step_lift h)
    exact ⟨v, hv, fun i ↦ congrArg Prod.fst (e i)⟩
  inject x v h e := s.inject x v h fun i ↦
    Prod.ext (e i) ((T.step_shift (s.valid x v h) i).trans (e (i + 1)))

end Poly

end TopologyByExample.MaltsevCompact.K
