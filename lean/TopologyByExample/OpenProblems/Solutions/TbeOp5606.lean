/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.Spaces.ErdosNormExtension

/-!
# TBE-OP-5606: the Erdős norm-graph extension is not rigid

Swapping coordinates `0` and `1` of `(ℕ → ℝ) × ℝ` via `(f, r) ↦ (f ∘ Equiv.swap 0 1, r)` is an
involutive autohomeomorphism of `(ℕ → ℝ) × ℝ` that fixes `(0, 1)`, preserves dyadic coordinates, and
preserves the `ℓ²`-norm. It therefore restricts to a nontrivial autohomeomorphism of
`ErdosNormExtension` (moving the graph point above `lp.single 2 0 1` to `lp.single 2 1 1`), showing
that the space is not rigid. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5606

open TopologyByExample TopologyByExample.OpenProblems Set
open scoped lp

private def swapAmbientFun (p : (ℕ → ℝ) × ℝ) : (ℕ → ℝ) × ℝ :=
  (fun n ↦ p.1 (Equiv.swap (0 : ℕ) 1 n), p.2)

private theorem continuous_swapAmbientFun : Continuous swapAmbientFun :=
  (continuous_pi fun _ ↦ (continuous_apply _).comp continuous_fst).prodMk continuous_snd

private theorem swapAmbientFun_invol (p : (ℕ → ℝ) × ℝ) :
    swapAmbientFun (swapAmbientFun p) = p := by
  ext n
  · simp [swapAmbientFun]
  · rfl

private noncomputable def swapL2 (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (Equiv.swap (0 : ℕ) 1 n), by
    have hx := lp.memℓp x
    rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)] at hx
    change Memℓp (fun n ↦ x (Equiv.swap (0 : ℕ) 1 n)) 2
    rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
    exact (Equiv.swap (0 : ℕ) 1).summable_iff.2 hx⟩

private theorem norm_swapL2 (x : ℓ²(ℕ, ℝ)) : ‖swapL2 x‖ = ‖x‖ := by
  rw [lp.norm_eq_tsum_rpow (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal),
    lp.norm_eq_tsum_rpow (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
  congr 1
  exact (Equiv.swap (0 : ℕ) 1).tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ENNReal).toReal)

private noncomputable def swapCompleteErdos (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨swapL2 x.val, fun n ↦ x.property (Equiv.swap (0 : ℕ) 1 n)⟩

private theorem swapAmbientFun_mem_carrier {p : (ℕ → ℝ) × ℝ}
    (hp : p ∈ ErdosNormExtension.carrier) : swapAmbientFun p ∈ ErdosNormExtension.carrier := by
  rcases hp with ⟨x, rfl⟩ | rfl
  · left
    refine ⟨swapCompleteErdos x, ?_⟩
    apply Prod.ext
    · rfl
    · exact norm_swapL2 x.val
  · right
    apply Prod.ext
    · rfl
    · rfl

private noncomputable def swapHomeo : ErdosNormExtension ≃ₜ ErdosNormExtension where
  toEquiv :=
    { toFun := fun z ↦ ⟨swapAmbientFun z.val, swapAmbientFun_mem_carrier z.property⟩
      invFun := fun z ↦ ⟨swapAmbientFun z.val, swapAmbientFun_mem_carrier z.property⟩
      left_inv := fun z ↦ Subtype.ext (swapAmbientFun_invol z.val)
      right_inv := fun z ↦ Subtype.ext (swapAmbientFun_invol z.val) }
  continuous_toFun := (continuous_swapAmbientFun.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_swapAmbientFun.comp continuous_subtypeVal).subtype_mk _

/-- TBE-OP-5606: `ErdosNormExtension` is not rigid. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasRigid := by
  intro hrig
  let e0 : CompleteErdosSpace :=
    ⟨lp.single 2 (0 : ℕ) (1 : ℝ), fun n ↦ by
      by_cases hn : n = 0
      · subst hn
        right
        refine ⟨0, ?_⟩
        simp
      · left
        simp [lp.single_apply, hn]⟩
  let z0 : ErdosNormExtension := ErdosNormExtension.ofErdos e0
  have heq := congrArg (fun h : ErdosNormExtension ≃ₜ ErdosNormExtension ↦ (h z0).val.1 0)
    (hrig.out swapHomeo)
  change (swapAmbientFun (ErdosNormExtension.ofErdos e0).val).1 0 =
    (ErdosNormExtension.ofErdos e0).val.1 0 at heq
  change (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 1 =
    (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 at heq
  have h0 : (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 = 1 := by simp [lp.single_apply]
  have h1 : (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 1 = 0 := by simp [lp.single_apply]
  rw [h0, h1] at heq
  norm_num at heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5606
