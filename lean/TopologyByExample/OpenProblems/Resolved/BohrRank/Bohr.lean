/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Bounds

/-!
# Character tests for arbitrary bounded targets

In a bounded target, evaluation by any fixed character has finite
image. This gives local scalar tests for each Bohr continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

open BohrRetract (bohr finite_test)
open Additive

variable {G H : Type} [CommGroup G] [CommGroup H]

theorem scalar_tests {N : ℕ} [NeZero N] (hH : ∀ x : H, x ^ N = 1)
    {f : G → H} (hf : @Continuous _ _ (bohr _) (bohr _) f) :
    Matches (fun x : Additive G ↦ ofMul (f x.toMul)) := by
  let : TopologicalSpace G := bohr _
  let : TopologicalSpace H := bohr _
  intro b v
  let e := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 by norm_num)
  let χ : H →* Circle := {
    toFun := fun x ↦ e (b (ofMul x))
    map_one' := by simp [e, AddCircle.homeomorphCircle_apply]
    map_mul' := by
      intro x y
      simp [e, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_add] }
  have hχ : Continuous χ := continuous_iff_le_induced.mpr (iInf_le _ χ)
  let q (x : G) := b (ofMul (f x))
  have hq : Continuous q := by
    have he : q = e.symm ∘ χ ∘ f := funext fun _ ↦ (e.symm_apply_apply _).symm
    rw [he]
    exact e.symm.continuous.comp (hχ.comp hf)
  have hn (x) : N • q x = 0 := by
    unfold q
    rw [← map_nsmul, show N • ofMul (f x) = 0 from congrArg ofMul (hH _), map_zero]
  exact finite_test (a := v) (U := {x | q x = q v.toMul}) (isolated hq hn _)

theorem add_bound {N : ℕ} (hG : ∀ x : G, x ^ N = 1) (x : Additive G) : N • x = 0 :=
  congrArg ofMul (hG x.toMul)

end TopologyByExample.OpenProblems.Resolved.BohrRank
