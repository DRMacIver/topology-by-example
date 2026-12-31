/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Shifts
import all TopologyByExample.Theorems.FanGuessing.Run

/-!
# The run determined by predictions

Each new stage is chosen from all the choices allowed by the estimates on earlier
stages. The prediction at the current height fixes its fans and, at a valid height,
its levels. The requirements are unchanged when the run above the stage is changed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)

variable {H : OmegaOne → ℕ} {T : OmegaOne → Prediction} {R S : Run}
  {a : OmegaOne}

theorem Follows.congr (h : Follows H T R a) (he : ∀ d ≤ a, R d = S d) :
    Follows H T S a := by
  refine ⟨h.step.congr he, ?_, fun hv ↦ ?_, fun b i hb hi ↦ ?_⟩
  · rw [← he _ le_rfl, h.fans_eq]
  · rw [← he _ le_rfl, h.level_eq hv, hv.level_eq fun d hd ↦ he d hd.le]
  · rw [← he _ le_rfl, ← he b ((le_shift b i).trans_eq hi), h.base_eq b i hb hi]

private def addStage (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) (R : Run)
    (a : OmegaOne) : Stage :=
  open Classical in if h : ∃ s, Follows H T (Function.update R a s) a then h.choose else default

private def run (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) : Run :=
  wellFounded_lt.fix fun a r ↦
    addStage H T (open Classical in fun d ↦ if h : d < a then r d h else default) a

private theorem run_eq (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) (a : OmegaOne) :
    run H T a = addStage H T (below (run H T) a) a := by
  refine (wellFounded_lt.fix_eq _ a).trans ?_
  simp only [dite_eq_ite]
  rfl

/-- Every system of predictions supplies a run with all the prescribed bases. -/
theorem exists_run (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) :
    ∃ R, ∀ a, Follows H T R a := by
  refine ⟨run H T, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    have h (d) (hd : d < a) : Follows H T (below (run H T) a) d :=
      (ih d hd).congr fun _ hx ↦ (below_eq (hx.trans_lt hd)).symm
    have he := exists_follows h
    have hn : Follows H T (Function.update (below (run H T) a) a
        (addStage H T (below (run H T) a) a)) a := by
      simpa only [addStage, dite_eq_left he] using he.choose_spec
    refine hn.congr fun d hd ↦ ?_
    rcases hd.lt_or_eq with hd | rfl
    · rw [Function.update_of_ne hd.ne, below_eq hd]
    · rw [Function.update_self, ← run_eq]

end TopologyByExample.Capturing.Guided
