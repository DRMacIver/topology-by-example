/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupActions
public import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Continuity of the compact-open group operations

Two fixed inputs suffice to recover the real slope and the
translation part continuously. The explicit evaluation formulas give
continuity of both group operations for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {X : Set V}

/-- For any nontrivial subspace on which all homeomorphisms are
scalar-affine, the compact-open group operations are continuous. -/
theorem compact_open_of_affine [Nontrivial X]
    (ha : ∀ h : X ≃ₜ X, ∃ q : ℝ, q ≠ 0 ∧ ∃ b : V, ∀ x : X, (h x).val = q • x.val + b) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  choose q hn b he using ha
  have ht : Continuous (_root_.Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  have hv (z : X) : Continuous (fun h : X ≃ₜ X ↦ (h z).val) :=
    continuous_subtypeVal.comp ((show Continuous (fun f : C(X, X) ↦ f z) from
      continuous_eval_const z).comp ht)
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  have hp : ‖x.val - y.val‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (sub_ne_zero.mpr fun e ↦ hne (Subtype.ext e))
  obtain ⟨L, -, hL⟩ := exists_dual_vector ℝ (x.val - y.val) hp
  change L (x.val - y.val) = ‖x.val - y.val‖ at hL
  have hq : Continuous q := by
    have eq (h : X ≃ₜ X) : L ((h x).val - (h y).val) / ‖x.val - y.val‖ = q h := by
      rw [he, he, add_sub_add_right_eq_sub, ← smul_sub, map_smul, hL, smul_eq_mul,
        mul_div_cancel_right₀ _ hp]
    exact (L.continuous.comp ((hv x).sub (hv y))).div_const _ |>.congr eq
  have hb : Continuous b := by
    apply ((hv x).sub (hq.smul (continuous_const (y := x.val)))).congr
    intro h
    change (h x).val - q h • x.val = b h
    rw [he, add_sub_cancel_left]
  have eval : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
    rw [IsInducing.subtypeVal.continuous_iff]
    apply (((hq.comp continuous_fst).smul
      (continuous_subtypeVal.comp continuous_snd)).add (hb.comp continuous_fst)).congr
    exact fun p ↦ (he p.1 p.2).symm
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun p : ((X ≃ₜ X) × (X ≃ₜ X)) × X ↦ p.1.2 (p.1.1 p.2))
    exact eval.comp (continuous_fst.snd.prodMk
      (eval.comp (continuous_fst.fst.prodMk continuous_snd)))
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [IsInducing.subtypeVal.continuous_iff]
  apply (((hq.inv₀ hn).comp continuous_fst).smul
    ((continuous_subtypeVal.comp continuous_snd).sub (hb.comp continuous_fst))).congr
  rintro ⟨h, z⟩
  change (q h)⁻¹ • (z.val - b h) = (h.symm z).val
  have hz := he h (h.symm z)
  rw [h.apply_symm_apply] at hz
  rw [hz, add_sub_cancel_right, inv_smul_smul₀ (hn h)]

/-- The compact-open operations are continuous for higher dimensional
splitting Bernstein sets. -/
theorem compact_open [CompleteSpace V] [Nontrivial V] [SeparableSpace V]
    (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V) :
    CompactOpenHomeoGroup X := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Uncountable X := hx.uncountable
  apply compact_open_of_affine
  intro h
  obtain ⟨q, hn, b, he⟩ := affine hx ho hr h
  exact ⟨q, Rat.cast_ne_zero.mpr hn, b, he⟩

end TopologyByExample.BernsteinGroup
