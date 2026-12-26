/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Name
public import TopologyByExample.Forcing.Boolean.Factorization.Reading

/-!
# The dense set of check labels

The comparison on check labels is exactly the original table. Every
name in the iteration can be decided by strengthening the first
coordinate, because its value is in a fixed ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace TwoStep

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcedPosetData M P}
  {p q σ τ : ZFSet.{u}}

theorem le_iff_eval (hs : ZFSet.pair p σ ∈ twoStepP M P D)
    (ht : ZFSet.pair q τ ∈ twoStepP M P D) :
    (twoStepPoset M P D).Le (ZFSet.pair p σ) (ZFSet.pair q τ) ↔
      P.Le p q ∧ ∀ G, ∀ h : IsGeneric P G, p ∈ G → (D.eval h).Le (val G σ) (val G τ) := by
  refine ⟨fun h => ⟨(twoStepPoset_le_iff.mp h).2.2.1, fun _ hg => eval_le hg h⟩, ?_⟩
  rintro ⟨hpq, h⟩
  have hσ := (mem_twoStepP.mp hs).2.1
  have hτ := (mem_twoStepP.mp ht).2.1
  refine twoStepPoset_le_iff.mpr ⟨hs, ht, hpq,
    (forcesMem_iff_forall_generic M P hpq.mem_left
      (opairName_mem P.one_mem (trans D.B_mem hσ) (trans D.B_mem hτ))
      D.Q_le_mem (isName_opairName P.one_mem_P (D.B_names _ hσ) (D.B_names _ hτ))
      D.Q_le_name).mpr ?_⟩
  intro G hg hp
  rw [val_opairName hg.one_mem, ← D.eval_le hg]
  exact h G hg hp

end TwoStep

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem check_le_iff (hp : p ∈ P.P) (hq : q ∈ P.P) (hx : x ∈ L.X) (hy : y ∈ L.X) :
    (twoStepPoset M P F.name).Le (ZFSet.pair p (check P.one x))
        (ZFSet.pair q (check P.one y)) ↔
      F.total.Le (ZFSet.pair p x) (ZFSet.pair q y) := by
  rw [TwoStep.le_iff_eval (F.pair_check hp hx) (F.pair_check hq hy),
    F.le_iff, and_iff_right hx, and_iff_right hy, F.entry_iff hp hx hy]
  exact and_congr_right fun _ => forall_congr' fun _ => forall_congr' fun h =>
    by rw [F.name_eval, val_check h.one_mem, val_check h.one_mem]

theorem exists_check_le {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P F.name).P) :
    ∃ r ∈ P.P, ∃ x ∈ L.X,
      (twoStepPoset M P F.name).Le (ZFSet.pair r (check P.one x)) s := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hs
  obtain ⟨hp, hσ, -⟩ := mem_twoStepP.mp hs
  obtain ⟨G, h, hg⟩ := exists_generic M P hp
  have hm := TwoStep.eval_mem h hs hg
  have hx : val G σ ∈ L.X := by rw [F.name_eval] at hm; exact hm
  have he := (TwoStep.eval_le_iff (D := F.name) h (P.check_mem_subCheckPool L.mem hx) hσ).mp
    (by rw [val_check h.one_mem]; exact (F.name.eval h).le_refl _ hm)
  obtain ⟨t, ht, he⟩ := he
  obtain ⟨r, hr, hrp, hrt⟩ := h.directed hg ht
  exact ⟨_, h.subset hr, _, hx, twoStepPoset_le_iff.mpr
    ⟨F.pair_check (h.subset hr) hx, hs, hrp, he.mono hrt⟩⟩

end BooleanStage

end TopologyByExample.Forcing
